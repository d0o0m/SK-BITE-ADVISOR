# CLAUDE.md — SK Bite Advisor

Read this whole file before every task. These rules come from months of hard
lessons on this app. When a rule here conflicts with your usual habits, this
file wins.

---

## 1. What this project is

**SK Bite Advisor** is a personal fishing companion web app for Saskatchewan
freshwater angling. It is built and used by one person (Kirk), who fishes in
Saskatchewan year-round, both open water and ice.

- **Single file:** the whole app lives in `index.html`: HTML, CSS (one or more
  `<style>` blocks) and JavaScript (`<script>` blocks). There is no build step,
  no framework, no bundler and no package.json. Keep it that way.
- **Hosting:** GitHub Pages builds from the `main` branch. Merging to `main`
  deploys the app live. Never push straight to `main`; always work on a branch
  and open a pull request.
- **Main platform:** iPhone Safari, used as an "Add to Home Screen" web app.
  Every change must work on a narrow mobile screen first. Desktop is
  secondary.
- **Users (current):** Kirk plus a few family and friends he adds by name.
  Anglers sign in with name + 4-digit PIN (Supabase, since phase 2). Since
  phase 3, new catches and photos are saved to Supabase. Catches logged
  before sign-in (`sk_catch_log_v1`) can be moved to the cloud from the
  "Older catches on this phone" box (phase 4).
- **Planned direction:** a shared cloud database so friends can join
  leaderboards and a running competition with catches, photos and details,
  replacing on-device storage for trophies, personal bests and catch logs.
  Backend work is allowed when Kirk asks for it, but every backend decision
  (which service, how friends sign in, data structure, photo storage, privacy
  and visibility of catch locations, security rules, migration of existing
  localStorage data) must be proposed in **Plan mode** and approved by Kirk
  before any code is written. Keep the app a single `index.html` with no build
  step unless Kirk approves otherwise. Loading a client library from a CDN
  `<script>` tag is acceptable once the plan is approved.
- **Approved backend plan (in progress):** Supabase (free plan). Kirk adds
  each angler's name; anglers sign in by tapping their name and entering a
  4-digit PIN (no email, no phone number). Every catch, podium and contest
  lives in Supabase; GPS and all logged details are shared with the group;
  length (inches) is the ranking metric. Built in phases, one branch and pull
  request each: 1 database (`supabase/`), 2 sign-in & anglers, 3 catches to
  the cloud, 4 migration of `sk_catch_log_v1`, 5 contests & leaderboard,
  6 keep-awake ping + contest CSV export. All six phases have shipped
  (phase 6 in PR #14).

---

## 2. App structure: six tabs

The bottom tab bar has exactly six tabs, in this order. Do not add, remove,
rename or reorder tabs unless Kirk asks for it explicitly.

| # | Tab | Purpose |
|---|-----|---------|
| 1 | **Bite** | Live conditions from GPS + weather API, overall bite rating, Conditions Breakdown "stoplight" (red/yellow/green per factor) with science popups |
| 2 | **Tackle** | Species Targeting Coach: pick one of the 18 species, ice / open water, season, clarity and an optional water temperature; sourced advice from the rulebook (`coachRules`) adjusted by today's Bite tab conditions |
| 3 | **Refs** | Grouped references (Dec 2026): Regulations & Licences; Records & Programs (SCPO provincial records table, hardcoded values; Master Angler program); Lakes & Ice Safety (SaskLakes.ca, Lifesaving Society ice chart, collapsed Saskatchewan Fishing Guides); Social Media & Community; Knot & Rig Resources (three outside links: Fishing Knots by Grog, Rigs by Dr. Fish, Outdoor Canada: Walleye Bottom Bouncing 101); Fishing Science (from the old Library tab: solunar, barometric pressure, lure colour & light, walleye biology, each collapsed) |
| 4 | **Maps** | Embedded Google My Maps (SK Anglers Map), bathymetry resources (C-Map Genesis, GPS Nautical) |
| 5 | **Crew** | Reporting (Dec 2026, replaced Library): This Week feed, Season Standings, Badges, Contests, Personal Bests podium, My Season |
| 6 | **Log** | Input (was Trophies; hero "Log Book"): sign-in, + Log a Catch (photo, provincial record alerts), + Log a Tally, older-catches box with CSV export, organizer boxes |

**Panel IDs** (the names don't match the tab labels): Bite = `panel-dashboard`,
Tackle = `panel-tackle`, Refs = `panel-reference`, Maps = `panel-maps`,
Crew = `panel-crew`, Log = `panel-log`. The HTML panels are in tab bar
order. (The old Library panel `panel-regs` and its `'regs'` tab name are
gone; its content is in Refs.)

### Key features to keep working (regression checklist)

After ANY change, confirm none of these broke:

**Bite tab**
- Bite rating fills in from live GPS + weather data
- Pressure uses **mean sea-level pressure** (MSL), not surface pressure, so
  readings match consumer weather apps
- Pressure trend compares the **current hour against 3 hours earlier**, never
  a fixed clock window such as midnight vs 3am
- Solunar windows (`getSolunarPeriods()`) come from the moon's position:
  majors centred on moon overhead and underfoot (2 h), minors on moonrise
  and moonset (1 h). The same day always gives the same windows (an
  earlier formula drifted about 50 min every hour). Checked against the
  suncalc library: within about 5 min
- Stoplight rows show red / yellow / green per factor. There are 8 rows:
  barometric pressure, pressure trend, moon phase, solunar, time of day, cloud
  cover, wind, season
- Pressure trend icons stay on the stoplight rows; time-of-day icons were
  removed on purpose, so do not bring them back
- Science popup modal opens from each stoplight row and closes properly
  (CSS: `.science-overlay` and related classes; these were lost once before,
  so don't delete them)

**Tackle tab** (the species Targeting Coach, Dec 2026; Kirk: "get my hook
in the water with the highest probability of success as fast as I can")
- Order: hero (`today-tackle`, "Species · Season") → inputs card →
  **Game plan** card → collapsed "more" sections. Keep the game plan short
  and digestible; detail goes in the collapsed sections, never on top
- Inputs: species (all 18 SCPO species, no emoji), Ice / Open water
  (preset from the month, Nov–Mar = ice, two-button override), water
  clarity, Water surface (open water only: Auto from the Bite tab's
  wind / Calm / Chop; the angler's pick wins), then a collapsed "More
  options" with Season ("Auto (…)" plus
  that water type's three seasons) and, on open water only, water
  temperature (°C or °F; surface, at depth, depth in ft). Nothing is saved
  between visits (Kirk's choice)
- The Bite tab's conditions (pressure trend, light, sky, wind, activity
  from `currentBiteScore`) are **not shown as their own strip**: they shape
  the plan. One line at the top of the game plan says which Bite tab
  conditions it used. Wind / waves only count on open water
- The game plan is a teal panel of white tiles (`.coach-plan`,
  `.coach-tile`), like the old coach's cards. Top to bottom: "Using
  today's Bite tab conditions" line → status tile (e.g. catch-and-release
  only, with "Refer to the Anglers' Guide if unsure") → **Bite windows**
  (the Bite tab's dawn, dusk and solunar windows: "● Now" ones and the
  next two with time until; a dawn or dusk window adds the rulebook's
  low-light depth when it has one; keep its offsets in step with
  `renderBiteWindows()`) → **Target depth**
  (big; uses the species' `depthByLight` figure for today's light
  first (batch 5A: walleye, pike, perch), then the rulebook's
  time-of-day figure when there is one, matched
  by `coachLightMatch()` so a "sunset" rule is never used at dawn or night, e.g.
  walleye early ice at dusk 10–16 ft, midwinter midday 25–35+ ft; else the
  shallow or deep half of the season range from today's conditions; a
  reading at depth makes it "At X °C at Y ft: fish …", with the fixed
  3 °C layering rule and the surface rule underneath; summer with no
  reading adds the 10–40 ft thermocline note; over 30 ft shows the
  catch-and-release warning, over 40 ft the deep-lakes note) → Where →
  **Top 3 lures** when the species has `lures` for the season (batch 5A:
  numbered, method chip, 🔍, Cadence such as "lift 6–12 in, pause 2–3 s",
  On sonar (ice), Where, Why; aggressive bite shows the `fast` cadence,
  finesse / deadstick the `slow` one, with a note saying which), else
  How to fish (cast / troll with lures on rig, mph + km/h and running
  depth / jig with the jig weight for the target depth, 🔍 photo links,
  and a Pace line from the bite activity) → **Rod and line** (ice setup on
  ice; open water: the cast / jig rod, plus the trolling rod whenever
  trolling is suggested) → Colour (top 3 from `getColourAdvice()`,
  depth-based light loss; plus the species' `colourScheme` line for the
  chosen clarity and low light, never by season (Kirk, Dec 2026)) → Today (up to 3 condition tips, species rules
  first)
- No confidence levels on screen (Kirk, Dec 2026): `coachText()` strips
  "(High)", "(angler consensus, Low)", "(inferred)" and the like. Advice
  from Kirk's owner notes carries the **AI Assist** tag (Kirk's wording)
- **Ice safety pop-up** (ice only; Kirk, Dec 2026): a yellow ⚠ ICE button
  at the right of the "Game plan" header opens `#coachIceModal`, a bottom
  sheet with the Lifesaving Society thickness chart (in and cm, red to
  green, 4 in marked "TO FISH"), "No ice is ever 100% safe", the Boundary
  Dam warm-discharge warning and the Lifesaving Society / SaskLakes links.
  Closes with ✕ or a tap outside. It replaced the collapsed Ice safety
  section. Only sourced figures (owner notes section 6) go in it
- Collapsed sections: species, regulations and biology (with the Anglers'
  Guide reminder) → sources
- A skipped season shows its reason instead of a plan. With no signal a
  line says it's the season's base plan

**Refs tab** (grouped Dec 2026; Kirk: "clearly groups - records, socials,
regulatory etc.")
- Group headings (`.section-divider`), in order: Regulations & Licences →
  Records & Programs → Lakes & Ice Safety → Social Media & Community →
  Knot & Rig Resources → Fishing Science
- Records & Programs holds the SK Provincial Records card and the SK
  Master Angler Program card (both collapsed, moved from Trophies with
  their IDs and toggles)
- Saskatchewan Fishing Guides and each Fishing Science topic are collapsed
  teal "Click to view" cards (`toggleRefSection(key)`); every card from the
  old Library tab is there (20 `.lib-card`s), plus the disclaimer at the
  bottom

**Crew and Log tabs** (Trophies was split in Dec 2026: Crew = reporting,
Log = input; the items below still apply, wherever they now sit)
- Catch log with photo upload; Personal Best is decided by **length in
  inches only**; a **length and a photo are required** to save, weight is
  optional. The photo can come from the camera or the photo library (no
  tape or bump board needed); the button reads "Tap to add photo
  (required)". This is an app-only check (Kirk, Dec 2026): older catches
  with no photo stay and still count, and "Move my catches to the cloud"
  still moves older phone catches without one
- Logging a catch needs sign-in. Each catch is saved to the phone's upload
  queue first, then uploaded to Supabase (photo shrunk to ≤1600 px JPEG).
  With no signal it waits ("⏳ Waiting for signal to upload") and uploads
  when signal returns. Every catch is kept in the cloud, not just the top 3
- **Log tab order** (top to bottom): "Log Book" hero (with the sign-in
  button top right) → gold **+ Log a Catch** button → teal outline
  **+ Log a Tally** button → older-catches box (when shown) → Anglers
  (Organizer) → Contests (Organizer); keep the organizer boxes at the
  very bottom
- **Catch vs tally** (Dec 2026; Kirk's son found it confusing): a grey
  line under each button (`.log-cta-note`) says what it counts for:
  Catch "One trophy fish with photo + length. Counts for contests and
  your podium. Not your season total."; Tally "Your day's fish count.
  Counts for season totals, standings and hook badges." After a catch is
  saved, a gold-outlined box (`#tallyNudge`, between the catch form and
  + Log a Tally) says "🏆 Saved! Trophy catches don't count toward your
  season total." with **+ Add to today's tally** / Not now. Add opens
  today's tally (or a new one for today) with that species +1 (a skunked
  day switches to Caught fish); the angler still taps Save, so nothing
  is ever counted automatically
- **Crew tab order**: "The Crew" hero → This Week → Season Standings →
  Badges → Contests → Personal Bests podium → My Season. The podium is shown only on Crew (`switchTab()`
  expands `pbWrapper` there and collapses it on every other tab). My
  Season's Edit switches to the Log tab and opens the tally form there
- **This Week** (Crew, always open): a slow news ticker (Kirk, Dec 2026;
  ticker only, no list) of the whole group's tallies, visible catches and
  badges from the last 14 days (Saskatchewan dates), newest first, each
  with a gold Today / Yesterday / date tag, on a solid teal strip (no
  fade at the edges; Kirk didn't like it). It's a normal thumb-scrollable
  strip (two copies of the items for a seamless loop) that the app nudges
  left at about 40 px a second (`crewTickerTick()`). It waits 4 s
  (`CREW_TICKER_WAIT`) when it comes into view and after every thumb
  scroll, so there's time to read; the thumb can scroll back to read
  something that passed. With "reduce motion" on it never moves by itself. Tally: "Name · 12 fish: " + the species counts, or "Name ·
  Skunked 🦨" for a day with no fish. Catch:
  "📸 Name · 24" Walleye" with 🥇 when it's that angler's longest of the
  species; tap opens the catch card (`openContestCatch()`); a badge item
  opens the badge pop-up. **No lake
  names** (Kirk's choice). Hidden catches never show
- **Season Standings** (Crew, collapsed "Crew Standings"): year dropdown
  (Jan 1 – Dec 31), every angler with tallies that year ranked by **total
  tally fish** (totals only), with days fished; equal totals share a rank
  (🥇🥈🥉 then numbers); "(you)" on your row; tap a row for that angler's
  fish by species ("Skunked 🦨 days only" for an angler with 0, who shows "–" instead
  of a rank). Skunked
  days count as days fished. Counts come from tallies only, like My Season
- **Badges** (Crew, collapsed "Crew Badges"; Kirk's set, Dec 2026),
  worked out in the app from the crew data, never stored (`computeBadges()`):
  - **Bronze / Silver / Gold Hook**: 50 / 100 / 150 fish from tallies in a
    season; one per angler per year showing only the best tier: a bronze /
    silver / gold medal on a ribbon with the fish count (50 / 100 / 150)
    over a dark hook and the year on a banner. Dated the day the total
    crossed that tier
  - **Contest Champion**: #1 of each species in an **ended** contest, by the
    same rule as `contest_leaderboard()` (longest, ties to the earlier
    catch, hidden catches and removed anglers don't count). Gold trophy
    in a laurel wreath with the contest's end year on the cup and a
    CHAMPION plate, species below. Worked out from
    the crew's catches, so it also shows with no signal
  - **Master Angler**: an angler's first catch of a species at or over
    `masterAnglerSizes`; a simplified Saskatchewan flag (green over gold,
    western red lily, **no provincial coat of arms**) on a pole with a
    big gold MA on the flag and the species on the banner below
  - **Big 3 Day**: Walleye, Northern Pike and Yellow Perch on one
    Saskatchewan day, from tallies and catches together; one badge "×N":
    a big gold 3 on a teal crest with a BIG 3 DAY banner
  - **Skunk Leader** (Dec 2026): the most skunked days in a season
    (Jan 1 – Dec 31), at least `SKUNK_MIN` (3); ties share it. Live: it
    can move to whoever passes them and locks in when the year ends. A
    skunked day = a skunked tally on a day that angler logged no fish in
    any tally or catch. A striped skunk, tail up, on a meadow medal with
    the year on the banner
  - Shelf per angler (you first), tap a badge for a pop-up with how it was
    earned (reuses `#contestCatchModal`). Season Standings rows show that
    year's hook beside the name. The feed adds "🏅 Name earned …" items
    on the day earned. Badge pictures are inline SVG in `badgeSvg()`
  - **How to earn badges** (Dec 2026): a collapsed teal section at the
    bottom of Crew Badges (shown even when nobody has a badge yet), one
    row per badge with its picture and rule (`crewBadgeLegend()`).
    Keep it in step when a badge or its rule changes
- Crew data loads after sign-in, after your own catches or tallies
  reload (uploads, deletes) and when you open Crew more than 2 minutes
  after the last load. With no signal it shows the last copy with "📵 No
  signal: last updated …"; signed out, a sign-in prompt
- Personal Bests podium: teal "My All-Time Podium" header, **always open**
  (no toggle; Kirk's choice, Dec 2026). Inside: "SK Big 3" (Walleye,
  Northern Pike, Yellow Perch): the all-time 🥇 of each one logged, as the
  big photo cards (no placeholder for one not logged yet); then a species
  dropdown (species the angler has caught) with that species' 🥇🥈🥉 as
  leaderboard-style rows. Data is the signed-in angler's cloud catches +
  ones waiting to upload (⏳ on the row). Tapping a card or row opens the
  catch details pop-up, which has the Remove button. Signed out, it shows a
  sign-in prompt. With no signal it shows the last cloud copy (no photos)
- Deleting a catch (Remove in the details pop-up) asks to confirm for a
  cloud catch, then removes the row and its photo
- The "Older catches on this phone" box shows only when `sk_catch_log_v1`
  has catches. Signed in, **Move my catches to the cloud** uploads every
  older catch that has a length (with photo, original date, GPS and
  conditions) to the signed-in angler, and never touches the phone copy.
  Weight-only catches are skipped (Kirk's decision). If any fail, the
  message gives the real error.
  Each moved catch gets client_id `legacy-<id>`, so moving twice never
  duplicates, and "moved" is checked against the cloud, not remembered.
  **Remove the phone copy** appears only once every movable catch is
  confirmed in the cloud, asks to confirm, downloads the CSV backup of all
  older catches (weight-only ones included), and only then deletes
  `sk_catch_log_v1`; the box then disappears. The export button stays in
  the box while it's shown
- **Contests** section (under the podium, starts collapsed): contest
  dropdown grouped Running / Upcoming / Past, species dropdown, label
  "Ranked by LENGTH (inches)", leaderboard from `contest_leaderboard()`
  (each angler's longest fish, ties to the earlier catch, hidden catches
  never count). Tap a row for the full catch card (photo, all details, GPS
  with an "Open in Maps" link, record / Master Angler badges). Ended
  contests keep their final standings with a 🏆 champion per species.
  After a catch uploads, "🏆 New contest leader!" shows if it took first
  place in a running contest. The organizer sees Hide on each row and a
  "Hidden entries" list with Un-hide. Signed out it shows a sign-in prompt.
  **Export results (CSV, all species)** downloads the selected contest's
  standings for every species (rank, angler, length, weight, date, lure,
  depth, water, GPS, notes). Text starting with = + - @ gets a leading '
  so it can't run as a spreadsheet formula. It refuses to run while
  catches are uploading (section 4.3)
- **Contests (Organizer)** box (under the Anglers box, organizer only):
  one-tap "Start <year> Season" (Jan 1 – Dec 31, all 18 species; hidden
  once that season exists), a custom contest form (name, dates, species
  chips), **End today** on running contests (sets the last day to today,
  Saskatchewan time) and Delete per contest (catches are never deleted).
  Clearing all test catches is a dashboard job, in `supabase/SETUP.md`
  ("Starting fresh")
- Bite conditions are auto-captured on save
- **Log a Tally** (Dec 2026, a buddy's idea; Kirk's choices): a quick
  day count with no photo or length, e.g. "Blackstrap, 1 pike, 8
  perch". Teal outline **+ Log a Tally** button under + Log a Catch;
  open, it reads "Close the tally form". Form: date (today by default,
  Saskatchewan time, no future dates), lake (suggestions from
  lakes used before), Ice / Open water (preset from the month), then
  rows of species dropdown (all 18) + number (1–999) + ✕, "+ Add another
  species" (a species picked in one row drops out of the others), notes.
  **No depth** (Kirk, Jan 2027: one day can span several depths): the
  notes placeholder suggests writing depths there. New tallies save
  `depth` null; editing an older tally keeps its day depth, and My
  Season still shows it. No schema change (the column stays).
  One number per species (caught; no kept count). A "Caught fish /
  Skunked 🦨" toggle above the rows (Dec 2026): Skunked hides the rows
  and saves `counts` = `{}`, a day fished with no fish; with Caught fish
  and no species, save is refused. Save shows a confirm
  summary first. Needs sign-in. Today's tally saves GPS and the Bite tab
  conditions; a past date saves neither. It goes through its own phone
  queue (`sk_tally_queue_v1`) like catches, "⏳" while waiting for
  signal. Tallies are visible to the whole group (for crew totals and
  badges later) and are **separate from trophy catches**: they never
  count in the podium, contests or season totals of catches
- **My Season** (between the podium and Contests, teal "Click to view",
  starts collapsed): year dropdown (season = Jan 1 – Dec 31), days
  fished, fish caught, top lake (lake names grouped ignoring case), best
  day (never a skunked day; hidden if every day was), fish by species
  (largest first), then each day newest first (a skunked day reads
  "Skunked 🦨" and counts in days fished); tap
  a day for its details with **Edit** (reopens the tally form, "Save
  changes") and **Delete** (asks to confirm). Totals come from tallies
  only. Signed out: sign-in prompt; no signal: last loaded copy plus
  queued ones
- Provincial record comparison checks **both** length and weight
  independently; the alert text is exactly **"POTENTIAL PROVINCIAL RECORD!"**
  and links to the SWF record submission page
- The save pop-up and the SK RECORD / NEAR RECORD badges on catch cards use
  the same checks as the live alert: length and weight independently, and
  "close" means within 1" of the length record or 2 lb of the weight record.
  10 of the 18 records are weight-only, so weight checks matter
- Master Angler qualifying species table and tier display
- CSV export works
- SCPO records table covers all 18 species, using hardcoded values that
  match scpo.ca (checked Dec 19, 2026). When the length record is a
  different fish from the weight record (brown trout, channel catfish,
  yellow perch), the Water and Year cells show both. The app has no
  live-fetch button or function (scpo.ca doesn't allow other websites to
  read it): `renderRecordsTable(liveData, diffs)` can highlight
  differences, but it is only ever called with `(null, null)`. The weekly
  SCPO records check (below) catches changes instead
- The catch form starts **collapsed** behind the full-width gold
  **+ Log a Catch** button (`.log-cta-btn`); open, the button reads
  "Close the catch form"
- **Sign-in:** a small button at the top right of the Log tab hero
  (`#anglerChip`) shows "Sign in", or the angler's name once signed in. It
  opens the **Angler Sign-In** pop-up (`#anglerModal`): tap your name →
  choose or enter a 4-digit PIN; signed in it shows "Signed in as …" and
  Sign out. The pop-up closes after signing in or out. The signed-out podium
  message has its own Sign in button. The **Anglers (Organizer)** box is visible only when signed in as
  the organizer (add / Invite / Reset PIN / Remove, as an even row of
  buttons under each name, `.angler-row-stack`; the organizer can't remove
  themself). Names are always HTML-escaped.
- **Invite** (organizer, each angler but yourself): opens the phone's share
  sheet (Mail, Messages, …; a new email on a computer without one) with a
  ready-made message: the live app link `APP_URL` +
  `?invite=<angler id>`, Add to Home Screen steps (iPhone and Android) and
  PIN steps. The app sends and stores nothing. Opening an invite link with
  nobody signed in goes to the Log tab with that angler's PIN screen; signed
  in, or an unknown id, it does nothing
- With no signal, or if the Supabase library can't load, every tab keeps
  working; the sign-in pop-up just says it can't connect and offers Try again.
  A phone that was signed in stays signed in (from the podium cache) and can
  still log catches into the upload queue. Only a 401/403 answer from
  Supabase signs the phone out; a network error never does.

**Global**
- iOS home screen icon is a real PNG embedded as a **base64 data URI** in the
  HTML. Never replace it with an external file path.
- `sklogo.png` is in the repo but nothing in `index.html` uses it.
- **Supabase keep-awake** (`.github/workflows/supabase-keepalive.yml`): every
  3 days (and on demand from the Actions tab) it calls `list_anglers` with
  the public URL and publishable key, so the free project never pauses. It
  must only ever use the publishable key, never the secret key. If GitHub
  disables it after 60 days without commits, re-enable it on the Actions tab.
  A second, daily pinger runs on Kirk's cron-job.org account (outside the
  repo; setup steps in `supabase/SETUP.md`, Free plan notes)
- **SCPO records check** (`.github/workflows/scpo-records-check.yml`, script
  `.github/scripts/check-scpo-records.mjs`): every Monday (and on demand
  from the Actions tab) it reads https://scpo.ca/tip/angling-records/ and
  compares each species' weight and length records and their years with
  `skRecords`. It never changes the app. A difference, or a page it can't
  read, fails the job, so GitHub emails Kirk; the job summary lists each
  difference. SCPO's table puts a second record (usually the length one) on
  a row with a blank species, and the bass length in the weight column; the
  script handles both. Re-enable it on the Actions tab if GitHub disables
  it after 60 days without commits
- Every tab shows ONLY its own content (see section 4)

---

## 3. How Kirk wants changes made (MOST IMPORTANT)

1. **Surgical changes only.** Change exactly what was asked, nothing more.
   No unrequested refactoring, renaming, reformatting, "cleanup", reordering,
   restyling or "while I was in there" fixes.
2. **If you notice a separate problem, report it, don't fix it.** Put it under
   "Other things I noticed" in your summary and let Kirk decide.
3. **Keep diffs small and easy to read.** Edit specific blocks in place. Never
   rewrite or regenerate the whole `index.html` file, and never rewrite large
   sections to make a small change.
4. **One logical change per commit.** Write clear commit messages, e.g.
   `Tackle: add burbot to ice lure list`.
5. **Kirk prefers going back over patching forward.** If a change breaks
   something and the fix isn't obvious, revert to the last known-good commit
   and say so, instead of stacking fixes on fixes.
6. **Ask first when a request is ambiguous** or would touch more than one tab.
   A short question beats a wrong guess on this codebase.
7. **When done, summarize in plain language:** what changed, where (tab and
   section), what you checked, and anything Kirk should test on his iPhone.
   Kirk is technical but not a full-time developer; skip jargon where you can.

---

## 4. Hard-won technical lessons (READ BEFORE EDITING)

### 4.1 Tab isolation is fragile: the #1 bug class in this app
Content bleeding onto every tab has happened repeatedly. Known causes and
fixes:
- **A missing closing `</div>`** (one time it was the scroll-area container)
  made all panels render as one long page. After any HTML edit, check that
  `<div>` open/close tags balance, especially around tab panels.
- **CSS class toggling alone is NOT enough.** Tab switching must set
  `element.style.display` explicitly (`'block'` / `'none'`) on the panels.
- The catch log sections are wrapped in `catchLogWrapper` (Log tab) and
  `pbWrapper` (Crew tab) divs with `style="display:none"` **written directly into the
  HTML**, as one of several independent hiding layers. Do not remove these
  wrappers or their inline styles.
- Any NEW section added to a tab goes **inside that tab's panel container**,
  never between panels or after the last panel.

### 4.2 The single-file risk
Everything shares one file, one CSS scope and one global JS scope.
- Before deleting or renaming any CSS class, function, variable or element
  ID, search the whole file for every use of it.
- Removing a feature once deleted CSS used by OTHER features (stoplight rows,
  lure reference cards) and once deleted the entire Trophies tab by mistake.
  When removing something, delete only the exact blocks belonging to it and
  list each deleted block in your summary.
- New CSS should use specific class names so it can't restyle other sections.

### 4.3 iOS Safari quirks
- External image files hit CORS and caching problems on the home screen app.
  Embed small images (icons) as base64 data URIs.
- iOS caches hard. When Kirk says "I don't see the change", the first
  suspect is cache, not code. Suggest a hard refresh or removing and re-adding
  the home screen icon before changing code.
- **A file download pauses the app's network on the home screen app.**
  The CSV download opens a sheet over the app, and uploads started at the
  same time fail with a network error even with full signal (phase 4 Move
  failed this way). Never download a file in the middle of uploads.
- **The home screen app has its own storage, separate from Safari**, and
  with no web-app manifest its icon keeps the full address it was added
  from (query included). That's why the `?invite=` part is never removed
  from the address: the home screen copy needs it to open the right PIN
  screen.
- **Tall pop-ups froze on the home screen app** (Dec 2026): the catch
  details pop-up was taller than the screen, wouldn't scroll with a finger
  and its Close button was out of reach. `.modal-sheet` now has
  `-webkit-overflow-scrolling: touch`, `overscroll-behavior: contain` and
  `80dvh`, and `#contestCatchModal` has a ✕ (`.modal-x`, sticky at the top).
  Any new bottom-sheet pop-up needs both: a scroll that works on iPhone and
  a close button you can always reach
- Test layouts at about 375–430 px wide. Tap targets should be big enough for
  a thumb with cold or wet hands.

### 4.4 Data and APIs
- Weather: use mean sea-level pressure (`pressure_msl` or equivalent), not
  surface pressure.
- Time-based trends must anchor to the current time, not a fixed clock time.
- localStorage keys and the catch data format are Kirk's real catch history.
  **Never change a storage key or the saved data structure** without a
  migration that keeps existing data, and without asking first.
- **Never commit secret or admin keys** (e.g. a Supabase service-role key, a
  Claude/Anthropic API key, database passwords). This repo is published
  publicly by GitHub Pages, so anything committed is public.
- A **public browser key designed for client-side use** (e.g. a Supabase anon
  key or a Firebase web config) may be committed only after the database
  security rules (e.g. row-level security) are in place and Kirk has approved
  it. When unsure whether a key is safe to make public, stop and ask.
- Once a shared database exists, all data written by the app must be
  protected so a user can only change their own catches, and nobody can
  delete or edit other people's entries.
- **Targeting Coach advice comes only from `coachRules`** (data in
  `index.html`, built from `docs/tackle-rulebook-batch1.md` to `batch4.md` and
  `batch5a.md`).
  Where `docs/tackle-rulebook-owner-notes.md` differs from a report, the
  owner notes win. Don't add fishing advice that isn't in the rulebook;
  new advice goes into the docs first, then into `coachRules`.
- Supabase anonymous sign-ins get the `authenticated` role. A security rule
  must **never** grant access just for being `authenticated`: always require
  the session to be linked to an active angler (`my_member_id()` /
  `my_group_id()` in `supabase/schema.sql`).
- `members.pin_hash`, `failed_attempts` and `locked_until` must never be
  readable from the app (4-digit PINs are easy to crack from a hash). Grant
  `select` on `members` by column only, and keep it that way.
- After any change to `supabase/schema.sql`, run the local security tests in
  `supabase/tests/` (see `supabase/SETUP.md`) and check every result.
- The Supabase **Project URL and publishable key** are committed in
  `index.html` (approved by Kirk after the security rules were verified on
  the real project). They are public by design. The secret / service_role
  key must never appear anywhere in the repo.
- The Supabase library loads from jsDelivr with a pinned version and an
  `integrity` hash, `async`, so the app never waits on it. When upgrading,
  update both the version and the hash together.
- Never test sign-in by setting a PIN on a real angler's name in Kirk's
  project. Use a throwaway test name, or a simulated Supabase in the browser
  test.
- `sk_upload_queue_v1` can hold catches that exist nowhere else yet. Remove
  an item only after its row is confirmed saved in Supabase (or the angler
  deletes it); never clear the whole queue on sign-out or on an error.
  The same goes for `sk_tally_queue_v1` (Log a Tally).
- The `tallies` table follows the same security rules as `catches`:
  the group can read, each angler can add, change and delete only their
  own (`my_member_id()`), column-level grants, nothing for `anon`.
  `counts` is checked in the database by `valid_tally_counts()` (only
  the 18 species, whole numbers 1–999; `{}` is allowed, a skunked day).
  Edits use `update` (an upsert
  would need wider update grants); new tallies use an upsert that
  ignores duplicates on `member_id,client_id`

---

## 5. Saskatchewan-specific defaults

- **Units:** inches are the main length unit; pounds for weight; feet for
  depth; °C for air/water temperature unless the existing UI shows otherwise.
  Don't switch any unit to metric without asking.
- **Species:** always all **18 SCPO-recognized species**. Never quietly reduce
  a species list to a "common few".
- **Official sources:** Government of Saskatchewan pages (Anglers Guide,
  licences via HAL, season dates), SCPO provincial records, and the
  Saskatchewan Wildlife Federation (SWF) record submission page. For the HAL
  licensing link use the base URL, never a link containing an expiring queue
  token.
- **Community resources already in the app:** Ice Shanty SK, Sask Fishing
  Club Facebook group, C-Map Genesis, GPS Nautical, and SaskLakes.ca (lake
  guide, privately run; first link in Refs → Lakes & Ice Safety since the
  Dec 2026 regrouping; before that it was the last Official Resources link
  at Kirk's request).
- **Knots:** the app has no knot instructions of its own. The Refs tab's
  "Knot & Rig Resources" section is three outside links: Fishing Knots by
  Grog (animatedknots.com), Rigs by Dr. Fish, and Outdoor Canada: Walleye
  Bottom Bouncing 101. The Dropper Loop Knot and Uni Knot don't appear
  anywhere in `index.html`. The `.knot-*` CSS is still there but unused.
- Kirk values **verified, sourced information**. For any fishing-science
  claim, regulation or record value, don't invent numbers. If you can't
  verify it, say so in your summary.

---

## 6. UI / style conventions

Match the existing look. Copy the nearest existing example; don't invent new
patterns.

- **Collapsible sections:** dark teal button header with inline
  "Click to view" / "Click to hide" text. Not pill buttons, not chevron
  icons. Reuse the existing collapsible markup and CSS classes.
- **Hero cards:** each tab opens with a gradient hero card. Refs, Maps,
  Crew and Log use `tab-hero`. Bite uses `bite-hero`, and Tackle uses
  `today-tackle` (with `tab-hero-label` / `tab-hero-title` / `tab-hero-sub`
  inside it). New tabs or major sections follow the `tab-hero` pattern.
- **Card layouts:** compact, consistent spacing, readable outdoors in
  sunlight.
- **Defaults:** new collapsible sections start collapsed unless Kirk says
  otherwise.
- **No emoji in section titles** (hero titles, section headers, card titles,
  sub-headings) and **no emoji next to species names** (Kirk, Dec 2026: they
  looked childish). Emoji are still fine on buttons, medals (🥇🥈🥉),
  badges, toasts and status lines.
- **Bottom tab bar** uses thin single-colour line icons drawn as inline SVG
  in the file (`.tab-icon svg`, grey; teal on the active tab). Never swap
  them for emoji or external image files.

---

## 7. Checks before you finish ANY task

Run these and report the results in your summary:

1. **JS syntax check:** pull the contents of every `<script>` block into a
   temporary file and run `node --check` on it. It must pass cleanly.
2. **Div balance:** count `<div` openings against `</div>` closings across the
   file and per tab panel. Report the counts.
3. **Diff review:** read your own full diff. Every changed line must belong
   to the requested change. Undo anything that doesn't.
4. **Regression check:** walk the section 2 checklist for every tab your
   change could reach. If you can, open the page in a headless browser at
   mobile width and switch through all six tabs to confirm each shows only
   its own content.
5. **No secrets** in the diff.
6. Commit on a feature branch, push, and tell Kirk it's ready for review.
   Kirk merges to `main` himself after testing.

---

## 8. Code map (to be filled in from the real code)

> First-session task: read `index.html` and fill in this section with the
> real names. Afterwards, update this section whenever the structure changes.
> Keep it short: names and one-line purposes, plus rough line ranges.

_Line numbers are approximate, taken from `index.html` at commit `a40d635`
(4,869 lines). CSS is lines 14–1261, HTML body 1262–2114, one `<script>`
block 2115–4867._

- Tab bar element / tab switching function: `<nav class="tab-bar">` with six
  `.tab-btn` buttons (~2063–2088), each with an inline-SVG `.tab-icon` and a
  `.tab-label`; `switchTab(name, btn)` (~3866–3888) sets
  `style.display` on every `.panel` and toggles `.active`. On load, the
  `DOMContentLoaded` handler (~2124–2135) hides every panel except Bite.
- Tab panel container IDs (all six), all `.panel`:
  - Bite: `panel-dashboard` (~1280–1345)
  - Tackle: `panel-tackle` (~1333–1405)
  - Refs: `panel-reference` (~1493–1594)
  - Maps: `panel-maps`
  - Crew: `panel-crew` (Dec 2026; podium `pbWrapper`, My Season
    `#tallySeasonCard`, Contests `#contestCard`)
  - Log: `panel-log` (was Trophies)
  - The HTML panels are in tab bar order. Refs (`panel-reference`) also
    holds `#recordsCard` and `#maCard` since Dec 2026, and the old Library
    cards inside `.ref-sec-card` sections (`#refSec-<key>` /
    `#refSecLabel-<key>`, keys `skguides`, `solunar`, `pressure`,
    `colour`, `walleye`; CSS `.ref-sec-*`).
- Scroll-area container: `<div class="scroll-area">` (~1277–2061), wraps all
  six panels; CSS `.scroll-area` ~line 82.
- Weather / GPS fetch functions: `initLocation()` (~2144, GPS, falls back to
  Saskatoon 52.13, -106.67); `loadWeather(lat, lon)` (~2166, Open-Meteo
  `current=…pressure_msl…&hourly=pressure_msl&timezone=auto&forecast_days=1`,
  offline fallback on error); `updateConditions(data)` (~2190, condition
  tiles, sun times); `getWindDir()` (~2238).
- Bite rating calculation function: `updateBiteRating(data)` (~2441–2614);
  `updateBiteRatingOffline(sun, moon)` (~2645–2721). Sets globals
  `currentBiteScore` / `currentBiteLabel` (~2120). Helpers:
  `getSolunarPeriods()` (~2424, low-precision moon position; scans the
  day ±12 h for transit, underfoot, rise and set), `isWithinWindow()`
  (handles windows past midnight), `minutesUntil()`,
  `renderBiteWindows()` (~2616), `updateMoonDisplay()` (~2723),
  `getMoonPhase()` (~3941), `getSunTimes()` (~3965), `formatTime()` (~4008).
- Stoplight rendering function: `setStoplight(id, color, val, reason)`
  (~2379). Markup `#stoplightRows` (~1302–1311), 8 rows with IDs
  `sl-*` (dot), `slv-*` (value), `slr-*` (reason) for `pressure`, `trend`,
  `moon`, `solunar`, `time`, `cloud`, `wind`, `season`. CSS `.sl-row` etc.
  ~643.
- Science popup open/close functions: `showSciencePopup(key)` (~2346),
  `closeScienceModal()` (~2370), `closeScienceOnOverlay(e)` (~2374); content
  in `scienceData` (~2244–2344, same 8 keys). Markup `#scienceModal`
  (~2091–2101). CSS `.science-overlay`, `.science-sheet` … `.science-close`
  (~1171–1260).
- Species Targeting Coach (Tackle, Dec 2026; lines as of the rebuild,
  5,310-line file): markup in `panel-tackle` (~1333–1405): hero
  `#todayTackle` (`#coachHeroSub`), inputs `#coachSpecies`,
  `#coachWaterToggle`, `#coachSeason`, `#coachClarity`, `#coachWaveBox`
  (`#coachWaveToggle`), `#coachTempBox`
  (`#coachUnitToggle`, `#coachSurf`, `#coachDeepT`, `#coachDeepFt`),
  `#coachIceNote` (season and temperature inside the collapsed
  `#coachMore-options`); output `#coachOutput`; ice safety pop-up
  `#coachIceModal` (next to `#scienceModal`; `openCoachIce()` /
  `closeCoachIce(e)`, button `.coach-icebtn`, CSS `.coach-icepop*`). JS
  (~2750–3150): state `coachCond`, `coachWater`, `coachUnit`,
  `coachOpen` (which collapsed sections are open), `coachWave` (Auto /
  calm / chop), `coachLastData`; `updateTodayTackle(data)` (called
  by `loadWeather()`, with `null` from its offline fallback, and by
  `switchTab('tackle')`) → `readBiteConditions(data)` (pressure trend,
  light, sky, wind, activity) → `renderCoach()` (builds every card; also
  run from `DOMContentLoaded` and on every input change). Helpers:
  `COACH_SEASON_NAMES`, `COACH_LABELS`, `coachShared` (the rulebook's
  "gen" condition rules), `coachData(species)` (Sauger → Walleye seasons
  via `baseOn`), `coachAutoWater()`, `coachAutoSeason()`,
  `setCoachWater()`, `setCoachUnit()`, `setCoachWave()`, `toggleCoachMore(key)` /
  `coachMore(key, title, html)` (collapsed sections), `coachAdjFor()`
  (species rule for a condition, else shared), `coachHasInfo()`,
  `coachText()` / `coachEsc()` (all data text goes through `escHtml`),
  `coachConfTag(src)` (AI Assist tag only), `coachLightMatch(clause, light)`, `coachRodPower()` (UL / ML /
  M-MH … in words), `coachMph()`, `coachRow()`. CSS
  `.coach-*` at the end of the `<style>` block (game plan:
  `.coach-plan`, `.coach-from`, `.coach-tile`, `.coach-win`, `.coach-depth`,
  `.coach-how`, `.coach-lure*`, `.coach-colour`, `.coach-tip`).
- Coach rulebook data (~3145–3343): `coachRules` (one line per species:
  `status`, `regs`, `target`, `spawn`, `where`, `forage`, `iceNote`,
  optional `intro` / `winterNote` / `handling` / `baseOn` + `baseNote`,
  `rod {power, action, length, line, setup, ice, trolling}`, `rules`
  (temperature rules `{s: seasons, r: surface | depth | pair, min, max,
  t}`), `seasons` (earlyice, midwinter, lateice, spring, summer, fall:
  `stage`, `water`, `depth`, `structure`, `bathy`, `bottom`, `behaviour`,
  `casting`, `trolling` (text or `{speed, lures, depth, rig}`), `jig`,
  `colour`, or `skipped`), `adj` (condition key → [text, sources]);
  batch 5A adds `lures` (season → up to 3 `{lure, method: ice | jig |
  cast | troll, where, cadence, slow, fast, sonar, why}`),
  `depthByLight` (season or `all` → `{dawn, day, midday, dusk, night}`)
  and `colourScheme` (`{stained, clear, murky, low, note}`);
  every part has `conf` and `src`) and `coachSources` (id → [title,
  url]). Source `OWNER` = Kirk's owner notes; batch 5A source ids start
  with `5A-` (batch 3 already uses S-numbers).
- `getColourAdvice(clarity, light, waterTemp, species, depth)` (~3348):
  the depth light-loss colour rule, used by the coach's Colour card.
- Catch log save / render functions: `initCatchLog()` (~4017, fills
  `#logSpecies` from `skRecords`), `toggleLogForm()` (~4031),
  `collapseLogForm()` / `expandLogForm()` (~3890 / ~3900), `setLogCta(open)`
  (button `#logCtaBtn`, label `#logFormChevron`),
  `handlePhotoSelect()` (~4042, sets `selectedPhotoBase64`),
  `refreshConditionsDisplay()` (~4060), `getCurrentConditionsString()`
  (~4086), `toggleConditionsImport()` (~4106), `updateRecordAlert()`
  (~4114), `loadCatches()` / `saveCatches()` (~4185 / ~4191), `saveCatch()`
  (~4208), `resetLogForm()` (~4289), `deleteCatch()` (~4309),
  `renderCatchCards()` (~4321, into `#catchCardsContainer`), `showToast()`
  (~4405; stays 3.2–8 s by message length, `toastTimer` restarts it).
- Personal Bests / medal functions: `assignMedals()` (~4200, sorts by length,
  🥇🥈🥉); `collapsePersonalBests()` (~3920, on every tab but Crew),
  `expandPersonalBests()` (~3930; shows `pbWrapper` and the podium, always
  open). Since phase 3 nothing is
  trimmed on save; `renderCatchCards()` uses `assignMedals(...).slice(0, 3)`.
  Podium redesign: `PB_BIG3`, `pbSpecies` (dropdown `#pbSpeciesPick`),
  `podiumCardHtml(c, species)` (one big card, tap opens details),
  `openMyCatch(id)` and `removeFromCatchModal()`; markup `#pbCard` with
  `#catchCardsContainer` inside `pbWrapper`; CSS `.pb-sub-header`; rows
  reuse the `.contest-row` styles. The catch details pop-up
  (`#contestCatchModal`, filled by `fillCatchModal(c, photoUrl, who)` from
  a catch in app shape, with `#contestCatchActions` for Remove) serves both
  contests and the podium.
- SCPO records data + live fetch function: `skRecords` (~3751–3770, 18
  species: weight, weightStr, length, lengthStr, water, year; plus
  `lengthWater` / `lengthYear` when the length record is a different fish);
  `renderRecordsTable(liveData, diffs)` (~3782,
  into `#recordsTableWrap`, `#recordsDiffBanner`); `toggleRecords()`
  (~3841). **No live-fetch function exists yet**: `renderRecordsTable` is
  only ever called with `(null, null)`.
- Master Angler data: `masterAnglerSizes` (~4470, minimum length in inches
  per species), `isMasterAngler(species, lengthIn)` (~4496), `toggleMA()`
  (~4502). Markup `#maCard` / `#maBody` (~1823–1919).
- CSV export function: `exportCatchesCSV()` (~4414).
- localStorage keys in use: `sk_catch_log_v1` (`CATCH_STORAGE_KEY`,
  ~4013; legacy catches from before sign-in, read-only since phase 3;
  deleted only by "Remove the phone copy" after the phase 4 move), and `sk_angler_session_v1` (Supabase sign-in session, written by
  the Supabase library; only exists after someone signs in). Format: an object keyed by species name, each an array (max 3) of
  `{ id, species, length, weight, lure, depth, waterType, notes,
  conditions, lat, lon, date, photo }`, where `photo` is a base64 data URL.
  Phase 3 adds `sk_upload_queue_v1` (`UPLOAD_QUEUE_KEY`: array of catches
  waiting to upload, `{ client_id, member_id, group_id, species, length,
  weight, lure, depth, waterType, notes, conditions, lat, lon, date, photo }`,
  emptied as they upload) and `sk_podium_cache_v1` (`PODIUM_CACHE_KEY`:
  `{ angler, catches }` display copy for no-signal viewing, no photos,
  cleared on sign-out). The real record is always the `catches` table.
  Log a Tally adds `sk_tally_queue_v1` (`TALLY_QUEUE_KEY`: array of
  `{ client_id, member_id, group_id, fished_on, lake, water_type, depth,
  notes, conditions, lat, lon, counts, edit }`, `edit` = the tally is
  already in the cloud; emptied as they upload) and `sk_tally_cache_v1`
  (`TALLY_CACHE_KEY`: `{ member_id, rows }`, own tallies for no-signal
  viewing, cleared on sign-out). The real record is the `tallies` table.
  The Crew tab adds `sk_crew_cache_v1` (`CREW_CACHE_KEY`: `{ group_id,
  at, names, active, contests, tallies, catches }`, the group's last loaded tallies and
  visible catches for no-signal viewing, cleared on sign-out).
- Collapsible section shared CSS classes / toggle function: there is **no
  shared class or shared toggle function**. Each section copies the same
  inline-styled `<button onclick="toggleX()" style="…background:var(--water-deep)…">`
  with a `Click to view` / `Click to hide` label span, and a body div with
  `style="display:none"`. Toggles: `toggleCoachMore`, `toggleMA`,
  `toggleRecords`, `toggleLogForm`, `toggleRefSection(key)` (Refs). Section
  titles above the cards use `.catches-section-header` (CSS ~1077).
- `tab-hero` CSS: `.tab-hero`, `.tab-hero-label`, `.tab-hero-title`,
  `.tab-hero-sub` (~831–870), plus legacy `.lib-hero*` aliases (~871–874).
  Used by Refs, Maps, Crew and Log. Bite uses `.bite-hero`; Tackle
  uses `.today-tackle` with `tab-hero-*` children.
- Base64 icon location (`<link rel="apple-touch-icon">`): line 11 (180×180
  PNG data URI); line 12 is `<link rel="icon">` (192×192, data URI).
- Unused code (found during mapping, left in place): `regData`,
  `renderRegs()`, `renderRegCards()`, `toggleReg()`, `filterRegs()`
  (~3645–3749) are never called; `.knot-*` CSS (~566–581) has no matching
  markup; `.lib-section-header` CSS has had no markup since the Library
  cards moved to Refs (Dec 2026).
- Supabase backend (not used by `index.html` yet): `supabase/schema.sql`
  (tables `groups`, `members`, `member_devices`, `catches`, `contests`,
  `tallies` (Log a Tally; `counts` jsonb checked by
  `valid_tally_counts(jsonb)`);
  row-level security; functions `list_anglers`, `angler_set_pin`,
  `angler_sign_in`, `my_angler`, `angler_sign_out`, `admin_add_angler`,
  `admin_remove_angler`, `admin_reset_pin`, `admin_set_catch_hidden`,
  `contest_leaderboard`; private photo bucket `catch-photos` with paths
  `<group_id>/<member_id>/<file>.jpg`). `supabase/SETUP.md` is Kirk's setup
  guide; `supabase/tests/` holds local-only security tests.
- Angler sign-in (phase 2), Log tab (was Trophies): Supabase library `<script async>`
  tag just before the main `<script>`; markup: hero button `#anglerChip`
  (`#anglerHeaderName`), pop-up `#anglerModal` (`#anglerPanel`) next to
  `#contestCatchModal`, and `#anglerAdminSection` (`#anglerAdminBody`,
  `#newAnglerName`, `#anglerAdminList`) near the bottom of the Log tab; CSS `.angler-*` at the
  end of the `<style>` block. JS after `toggleMA()`: constants
  `SUPABASE_URL`, `SUPABASE_PUBLISHABLE_KEY`; state `sbClient`,
  `currentAngler`, `anglerList`, `anglerPick`, `anglerMessage`,
  `anglerUnreachable`; functions `escHtml()`, `openAnglerModal()` /
  `closeAnglerModal()`,
  `toggleAnglerAdmin()`, `anglerOffline()`, `initAngler()` (called from the
  library's `onload` and from `DOMContentLoaded`, safe to call twice),
  `refreshAngler()`, `renderAnglerPanel()`, `pickAngler()`,
  `ensureAnonSession()`, `submitAnglerPin()`, `anglerSignOut()`,
  `renderAnglerAdmin()`, `adminCall()`, `addAngler()`, `anglerName()`,
  `resetAnglerPin()`, `removeAngler()`; invites: constant `APP_URL`
  (`https://d0o0m.github.io/SK-BITE-ADVISOR/`), `inviteAngler(id)`,
  `applyInviteLink()` (called at the end of `refreshAngler()`, once per
  page load via `inviteLinkUsed`).
- Cloud catches (phase 3), right after `saveCatches()`: state
  `cloudCatches`, `uploadInProgress`, `photoProcessing`; functions
  `loadUploadQueue()` / `saveUploadQueue()`, `queueCatch()`,
  `readPodiumCache()` / `writePodiumCache()` / `clearPodiumCache()`,
  `restoreCachedAngler()`, `rowToCatch()`, `loadCloudCatches()` (own catches
  + 1-hour signed photo URLs), `getPodiumCatches()`, `dataUrlToBlob()`,
  `flushUploadQueue(savedMsg)` (photo to `catch-photos`, then upsert on
  `member_id,client_id`, so retries never duplicate), `shrinkPhoto()`,
  `uploadCatchItem(item)` (one catch: photo then row; used by the queue and
  by the phase 4 move), `onAnglerChanged()` (called at the end of
  `refreshAngler()`); `online` / `visibilitychange` listeners retry the
  upload. Markup `#logSignInNote` (top of the log form).
  `loadCloudCatches()` also reads `client_id`, kept on each catch.
- Contests & leaderboard (phase 5), after `removeLegacyCopy()`: constant
  `CONTEST_TZ` (America/Regina); state `contestList`, `contestSel`
  (`{ id, species }`), `contestRows`, `contestHidden`, `contestLoadError`,
  `newContestSpecies`; functions `reginaDate()`, `contestState()`
  (upcoming / running / ended), `fmtContestDate()`, `fmtLen()`,
  `toggleContests()`, `toggleContestAdmin()`, `loadContests()` (called from
  `onAnglerChanged()`), `selectedContest()`, `loadLeaderboard()`,
  `loadHiddenForContest()`, `loadChampions()`, `renderContests()`,
  `pickContest()`, `pickContestSpecies()`, `setCatchHidden()`,
  `openContestCatch()` / `closeContestCatch()`, `checkContestLeads(items)`
  (called by `flushUploadQueue()` with the catches it just uploaded),
  `renderContestAdmin()`, `renderNewContestSpecies()`,
  `toggleNewContestSpecies()`, `setNewContestSpecies()`, `insertContest()`,
  `startSeasonContest()`, `createContest()`, `endContestToday()`,
  `deleteContest()`, `exportContestCSV()` (after `pickContestSpecies()`;
  button at the end of `renderContests()`). Markup
  `#contestAdminSection` (`#contestAdminBody`, `#seasonContestBtn`,
  `#newContestName`, `#newContestStart`, `#newContestEnd`,
  `#newContestSpecies`, `#contestAdminList`) after `#anglerAdminSection`;
  `#contestCard` (`#contestBody`, `#contestPanel`) after `pbWrapper`;
  modal `#contestCatchModal` after `#anglerModal`. CSS `.contest-*` after
  the `.angler-*` block. Contest species chips use `.contest-chip`, never
  `.chip` (a removed Tackle function once grabbed every `.chip`). No schema
  change: phase 1 already had `contests`, `contest_leaderboard` and
  `admin_set_catch_hidden`.
- Move older phone catches (phase 4), after `shrinkPhoto()`: state
  `legacyMoveBusy`; functions `legacyClientId(c)` (`legacy-<id>`),
  `legacyStatus()` (total / movable / skipped / moved / notMoved, checked
  against `cloudCatches`), `renderLegacyCatchesBox()`, `moveLegacyCatches()`,
  `removeLegacyCopy()`. Markup `#legacyCatchesBox` (replaced the old
  "stored locally" warning) with `#legacyCatchesText`, `#legacyMoveBtn`,
  the export button and `#legacyRemoveBtn`. `saveCatch()` and `deleteCatch()` (async) now use the
  queue and Supabase; `loadCatches()` / `saveCatches()` only touch the legacy
  key.
- Log a Tally (Dec 2026), section "LOG A TALLY" after the `online` /
  `visibilitychange` listeners (~5036–5400): constants `TALLY_QUEUE_KEY`,
  `TALLY_CACHE_KEY`; state `tallyRows` (own cloud tallies), `tallyFormOpen`,
  `tallyWater`, `tallySkunk`, `tallyEditing`, `tallyUploading`, `tallyYear`,
  `tallyOpenId`; functions `loadTallyQueue()` / `saveTallyQueue()`,
  `readTallyCache()` / `clearTallyCache()`, `setTallyCta()`,
  `showTallyForm()`, `toggleTallyForm()`, `collapseTallyForm()` (called
  by `switchTab()`), `setTallyWater()`, `setTallySkunk(on)`, `tallySpeciesList()`,
  `addTallyRow()`, `removeTallyRow()`, `refreshTallySpeciesLists()`,
  `resetTallyForm()`, `refreshTallyLakeList()`, `fmtTallyDate()`,
  `tallyFishText()`, `saveTally()`, `tallyRowFor()`,
  `flushTallyQueue(savedMsg)`, `loadTallies()`, `getSeasonTallies()`,
  `toggleTallySeason()`, `pickTallyYear()`, `toggleTallyDay()`,
  `renderTallySeason()`, `editTally(clientId)`, `deleteTally(clientId)`;
  after a catch save: `tallyNudgeSpecies`, `showTallyNudge(species)`
  (called by `saveCatch()`), `hideTallyNudge()`, `addCatchToTally()`
  (markup `#tallyNudge`, CSS `.tally-nudge*`, `.log-cta-note`).
  `onAnglerChanged()` flushes and loads tallies; `anglerSignOut()` clears
  the tally cache (never the queue). Markup: `#tallyCtaBtn`
  (`#tallyCtaLabel`) and `#tallyWrapper` (inline `display:none`) after
  `catchLogWrapper`, with `#tallyFormBody` (`#tallySignInNote`,
  `#tallyDate`, `#tallyLake` + `#tallyLakeList`,
  `#tallyWaterToggle`, `#tallySkunkToggle`, `#tallyFishBox` (wraps `#tallyRows` and `#tallyAddBtn`), `#tallyNotes`,
  `#tallySaveBtn`, `#tallyCancelBtn`); "My Season" header and
  `#tallySeasonCard` (`#tallySeasonToggleLabel`, `#tallySeasonBody`,
  `#tallySeasonPanel`) after `pbWrapper`. CSS `.tally-*` before the
  Personal Bests podium block.
- Crew feed + standings (Dec 2026), section "CREW" after `deleteTally()`:
  constants `CREW_CACHE_KEY`, `CREW_FEED_DAYS` (14); state `crewData`,
  `crewLoadedAt`, `crewOffline`, `crewLoadTimer`, `crewLoading`,
  `crewLoadFailed`, `crewYear`, `crewOpenMember`; functions
  `readCrewCache()` / `clearCrewCache()`, `queueCrewLoad()` (debounced;
  called by `loadCloudCatches()`, `loadTallies()` and `switchTab('crew')`),
  `loadCrewData()` (group tallies, catches and member names, filtered by
  `group_id`; hidden catches dropped), `useCrewCache()`, `crewName(id)`,
  `crewFishTotal()`, `crewDayLabel()`, `renderCrew()`, `crewNoData()`,
  `crewUpdatedLine()`, `renderCrewFeed()`, `toggleCrewStandings()`,
  `pickCrewYear()`, `toggleCrewMember()`, `crewStandingsFor(year)`,
  `renderCrewStandings()`. The feed is a ticker (`#crewTicker`,
  `.crew-ticker`, `.crew-ticker-track`, `.crew-ticker-copy`, `.crew-tick*`;
  constants `CREW_TICKER_SPEED`, `CREW_TICKER_WAIT`; `startCrewTicker()`
  (called by `renderCrewFeed()`) and the `requestAnimationFrame` loop
  `crewTickerTick()`, state `crewTickerRunning`). Badges (after the standings code): constants
  `HOOK_TIERS`, `BIG3`, `SKUNK_MIN`; state `crewBadgeCache` (reset by `renderCrew()`);
  functions `computeBadges()` (member id → badges `{type: hook | champ |
  ma | big3 | skunk, …}`), `badgeTitle()`, `badgeCaption()`, `badgeSvg(bd)`,
  `crewHookMini(mid, year)`, `toggleCrewBadges()`, `renderCrewBadges()`,
  `crewBadgeLegend()` / `toggleCrewLegend()` (state `crewLegendOpen`; CSS
  `.badge-legend*`),
  `openBadge(mid, i)`. `loadCrewData()` also reads `contests` and each
  member's `active` flag. Markup in `panel-crew` before Contests:
  `#crewFeedCard` (`#crewFeedPanel`), `#crewStandCard`
  (`#crewStandLabel`, `#crewStandBody`, `#crewStandPanel`) and
  `#crewBadgeCard` (`#crewBadgeLabel`, `#crewBadgeBody`,
  `#crewBadgePanel`); CSS `.badge-*`. CSS `.crew-*`
  before the Personal Bests podium block; standings rows reuse
  `.contest-row`. No schema change: the group could already read tallies,
  catches and member names.

---

## 9. Keeping this file current

- Whenever a change alters the app's structure, features, data storage,
  regression checklist (section 2), technical lessons (section 4) or
  conventions (sections 5–6), update the matching sections of this file **in
  the same pull request** as the code change.
- Update section 8 (Code map) whenever functions, IDs, storage keys or tab
  structure change.
- When a new hard-won lesson comes up (a bug that took several attempts to
  fix), add it to section 4.
- List every CLAUDE.md edit in your summary so Kirk can review it.
- Never delete or weaken a rule in sections 3–4 without Kirk's explicit
  approval.

---

## 10. Known bugs (not yet fixed)

Found while mapping `index.html` at commit `a40d635`. Fix them only when Kirk
asks, one per commit. Fixed bugs stay listed (marked FIXED) so the numbers
don't change.

1. **FIXED: Lake Whitefish gets no lure results.** The lure database key and
   the jig-weight / retrieve checks used "Whitefish" while the dropdown sends
   "Lake Whitefish". All four now use "Lake Whitefish".
2. **Pressure trend reads wrong from midnight to 3 AM.** The trend is
   anchored to the current hour, as the rule says. But the weather request
   only gets today's hours, so before 3 AM there's no reading from 3 hours
   earlier. The row then shows "→ Steady" in green, which is the best rating.
3. **FIXED: Some lure matching was partial.** The old per-lure colour and
   tip lookup (`lureDetails`) was removed with the Lure Selector in the
   Tackle rebuild; the coach has no lure matching.
4. **FIXED: The record message is different when you save.** The pop-up
   after saving now says "🌎 POTENTIAL PROVINCIAL RECORD! Catch saved!" and
   checks length and weight independently, like the live alert.
5. **FIXED: You can save a catch with weight only.** Since phase 3 a length
   is required to save. Older weight-only catches in `sk_catch_log_v1` are
   not moved to the cloud in phase 4 (Kirk's decision); they stay in the CSV
   backup.
6. **FIXED: The Personal Bests Podium doesn't follow the collapsible style.**
   It now has the teal "Click to view" header and stays collapsed when you go
   to Trophies.

**Needs checking:** the Master Angler list (`masterAnglerSizes`) has 23
species, including some outside the 18, such as Goldeye, Cisco and Smallmouth
Bass. That may be correct for the program, but it hasn't been checked against
SWF's Master Angler list.

---

## 11. Ideas parked for later (not approved to build yet)

Kirk's ideas to come back to. Don't build any of these until Kirk asks;
each needs a plan first (backend ones in Plan mode, per section 1).

1. **Persistent angler badges (gamification).** Anglers earn badges that
   stay on their profile for good, e.g. "2026 Walleye Champion", "2027
   Perch Champion". Execution not decided yet: likely tied to phase 5
   contests and leaderboards (e.g. a season or yearly winner per species),
   stored in Supabase. Raised by Kirk on 2026-12-16. Phase 5 groundwork:
   "<year> Season" contests (Jan 1 – Dec 31, all 18 species) and ended
   contests keep their #1 per species, so champions can be worked out from
   finished contests without a schema change. Log a Tally (Dec 2026)
   adds a second source: yearly tally totals could feed badges such as
   "Century Club" (100 fish in a season) or "Big 3 Day". Crew season
   standings, the This Week feed and the first badges (hooks, Contest
   Champion, Master Angler, Big 3 Day) were built in Dec 2026 (Crew tab),
   computed in the app. Still parked: storing badges permanently in
   Supabase, more badge types, and a crew podium (longest of each species
   across the group).
2. **"What worked for you" (personal patterns).** A Tackle game plan tile
   built from the angler's own logged catches, which already save the
   species, conditions, depth, lure, water type, GPS and date, e.g. "Your
   walleye: 9 of 14 came at dusk on falling pressure, 12–18 ft, Jigging
   Rap." Gets better the more you fish. Showing the whole group's catches
   ("the crew's walleye this winter") is possible too, but is a privacy
   decision for Kirk first. Raised 2026-12-19.
3. **Weekend bite forecast (Bite tab).** "Should I go Saturday or Sunday,
   morning or evening?" Open-Meteo already gives several days of hourly
   pressure (MSL), wind and cloud; each day would get a bite rating and its
   best windows (dawn, dusk and solunar from `getSolunarPeriods()`).
   Fetching the earlier hours too would also fix known bug #2. Raised
   2026-12-19.
4. **Hot Tip alerts (APPROVED, NOT BUILT YET).** An angler sends the
   crew a spot (exact pin and depth), a trolling / bottom-bouncing track
   (start and end pins, depth, speed) or a lure (photo and notes). It pops
   up for everyone else on app open for 48 hours and stays in a Crew
   "Hot Tips" list for 14 days, then it's deleted. Kirk approved the full
   plan on 2026-12-29 but said "not build yet": it's in
   `docs/hot-tips-plan.md` (new `hot_tips` table, so Kirk runs the SQL
   before merging). **Kirk asked to be reminded:** until he builds it or
   drops it, end every task summary with a one-line reminder, e.g. "🔥
   Reminder: Hot Tip alerts are approved and ready to build
   (docs/hot-tips-plan.md)."
