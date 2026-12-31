# Plan: Hot Tip alerts

> **Status: approved by Kirk on Dec 29, 2026, NOT built yet.** Build it only
> when Kirk says so, on its own branch and pull request. Kirk runs the SQL
> before merging.

## Context
Kirk's idea (Dec 24, 2026): when something is working, an angler sends the
crew a **Hot Tip**: a spot, a trolling / bottom-bouncing track, or a lure
photo, with notes. It pops up for the rest of the crew the next time they
open the app. Kirk's choices:
- Tips stay in a list for **14 days**, then they're deleted.
- Spots use the **exact pin** (there's no "lake only" option).
- A tip can be:
  - a **location with depth**
  - a **lure with a photo and notes**
  - a **track**: a line between two points with depth, for trolling or bottom bouncing
- The pop-up shows for **48 hours** (the bite moves on). Kirk didn't change this suggested default.

This is a backend change: one new table. It reuses the existing photo
bucket, its security rules and the app's upload patterns.

## 1. Database (`supabase/schema.sql`, new section after `tallies`)
**Table `hot_tips`**

| Column | Type and limits | Notes |
|---|---|---|
| `id` | uuid | |
| `member_id` | uuid | references `members` |
| `group_id` | uuid | |
| `client_id` | text ≤100 | unique with `member_id` |
| `kind` | `'spot'` \| `'track'` \| `'lure'` | |
| `species` | text | one of the 18, or null |
| `lake` | text ≤100 | |
| `depth` | text ≤50 | e.g. "22 ft" or "18–24 ft" |
| `speed` | text ≤30 | trolling speed, track only |
| `lure` | text ≤100 | name and colour |
| `note` | text ≤500 | |
| `lat`, `lon` | numeric | the spot, or the track start |
| `lat2`, `lon2` | numeric | the track end |
| `photo_path` | text | |
| `conditions` | text ≤500 | |
| `created_at` | timestamptz | default `now()` |

**Checks:**
- spot needs `lat` / `lon`
- track needs all four coordinates
- lure needs a `photo_path` or a `lure` name
- coordinates must be in range

**Security rules**, the same pattern as `tallies`:
- **select:** same group, and either `created_at` within 14 days or the tip is your own. Your own older tips stay visible to you so your app can clean them up.
- **insert:** only as yourself (`my_member_id()` / `my_group_id()`).
- **delete:** your own, or any tip if you're the organizer (`i_am_organizer()`).
- **No update:** a tip can't be edited, only deleted and re-sent.
- Column-level grants. Nothing for `anon`. It's never readable by session alone (section 4.4).

**Photos:** the existing private `catch-photos` bucket, path
`<group>/<member>/tip-<client_id>.jpg`. The current storage rules already
allow group read and own write or delete. No storage change.

**14-day clean-up, with no scheduled job:**
- When the sender opens the app, it deletes their own tips older than 14 days, and their photos.
- The security rules hide anyone else's tips after 14 days even if the sender never opens the app again.
- `SETUP.md` gets a "clear old hot tips" SQL snippet for the dashboard.

**Tests:** add security tests to `supabase/tests/security-tests.sql`:
- stranger and anon can't read or insert
- Dave can't delete Kirk's tip, but the organizer can
- the checks refuse a spot without a pin, a track without an end, and a bad species
- tips older than 14 days are hidden from others

`SETUP.md` gets a "Hot Tips (Dec 2026)" section with the SQL to run before merging.

## 2. Send a tip (Log tab, `index.html`)
- New red outline **🔥 Send a Hot Tip** button under + Log a Tally. The
  form is collapsed behind it, like the tally form, and needs sign-in.
- **Kind toggle**, like the Ice / Open water buttons: **Spot · Track · Lure**.
  - **Spot:** "📍 Use my location" button. It takes a fresh GPS fix
    (`navigator.geolocation`) and shows the coordinates. Depth.
  - **Track:** "📍 Mark start" and "📍 Mark end" buttons (mark start when
    you begin a pass, end when you finish). Shows the distance (km / mi)
    and heading. Depth range, speed (mph).
  - **Lure:** photo from the camera or library (reuses the
    `handlePhotoSelect` pattern and `shrinkPhoto()`, ≤1600 px JPEG), and a
    lure name / colour.
  - **Every kind:** optional lure photo + name on spot and track tips too,
    plus species (all 18, optional), lake (suggestions as in the tally
    form), and note.
- Save shows a confirm summary, then the tip goes through its own phone
  queue **`sk_tip_queue_v1`** (new key, like `sk_tally_queue_v1`: removed
  only after the row is confirmed saved). Photo first, then the row,
  upserted on `member_id,client_id`. With no signal it waits "⏳".

## 3. Receive (pop-up, all tabs)
- After sign-in, on app open, and when the app comes back to the
  foreground (`visibilitychange`), load the group's tips. The **newest
  tip under 48 hours old, from someone else, that this phone hasn't seen**
  pops up in a new bottom sheet `#hotTipModal`, styled like the catch
  details pop-up.
- **Pop-up contents:**
  - "🔥 Hot Tip from Dave · 2 h ago", species, lake, depth / speed, note,
    and the lure photo (1-hour signed URL)
  - **Spot:** "Open in Maps" with the pin
  - **Track:** "Open in Maps" as Google Maps directions from start to end,
    which draws the line, plus the distance and heading
  - **Got it** (marked seen), and **Next tip (2 of 3)** when there's more
- **Seen list:** kept on the phone in **`sk_tip_seen_v1`** (new key). It's
  never stored in the cloud, so nothing about who read what is saved.

## 4. Hot Tips list (Crew tab)
- New collapsed teal section **"Hot Tips"** right after the hero, before
  This Week. It shows the last 14 days, newest first: "🔥 Dave · Track ·
  Walleye · 2 days ago". Tap a row to open the same pop-up.
- The sender, and the organizer, see **Delete** in the pop-up, with a
  confirm. It deletes the row and the photo (the organizer can't remove
  someone else's photo file; that cleanup is in `SETUP.md`).
- This Week feed: "🔥 Dave sent a Hot Tip" items that open the tip.
- No signal: the list shows the last loaded copy from **`sk_tip_cache_v1`**
  (new key, no photos, cleared on sign-out), like the crew cache.

## Files
- `supabase/schema.sql`, `supabase/SETUP.md`, `supabase/tests/security-tests.sql`
- `index.html`:
  - markup: send form on Log, `#hotTipModal`, Hot Tips card on Crew
  - CSS: new `.tip-*` classes
  - JS: a new "HOT TIPS" section after the badges code
  - hooks: `onAnglerChanged()`, `switchTab()` (collapse the form), `renderCrewFeed()`, sign-out (clear the cache, never the queue)
- `CLAUDE.md`:
  - section 2: tab table, Log / Crew order, the Hot Tips checklist entry
  - section 4.4: the tips table rules, and the tip queue never cleared
  - section 8: code map and the new storage keys
  - section 11: phone push notifications parked

## Out of scope (later)
- **Lock-screen push notifications:** they need a web app manifest, a
  service worker and permission prompts.
- **Drawing a track on a map:** the app has no map library; Google Maps
  draws it from the link.

## Verification
- **Security tests:** run the local tests and check every result.
- **Static checks:** `node --check`; div balance, whole file and per panel; diff review; no secrets.
- **Headless browser at 390 px**, simulated Supabase, test anglers only:
  - send a spot, a track and a lure tip; the offline queue, then upload
  - the pop-up shows once per phone, only for others' tips under 48 h, with "Next tip"
  - Open in Maps links for a spot and a track
  - the Crew list and feed items
  - delete (own and organizer), and the 14-day self clean-up
  - no-signal cache, and sign-out keeps the queue
- **Regressions:** six-tab isolation online and offline, tally, catch, crew and badges.
- **After merge:** Kirk runs the SQL. On two phones (or a buddy's), send a
  test tip, check that the pop-up and Open in Maps work, then delete it.
