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
- **Users (current):** Kirk alone. Data is stored on the device
  (localStorage). There are no accounts and no backend yet.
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

---

## 2. App structure: six tabs

The bottom tab bar has exactly six tabs, in this order. Do not add, remove,
rename or reorder tabs unless Kirk asks for it explicitly.

| # | Tab | Purpose |
|---|-----|---------|
| 1 | **Bite** | Live conditions from GPS + weather API, overall bite rating, Conditions Breakdown "stoplight" (red/yellow/green per factor) with science popups |
| 2 | **Tackle** | Targeting Coach hero card (conditions-driven), Lure Selector (all 18 species, fishing location parameter, ice vs open water), Rod & Setup Guide |
| 3 | **Refs** | Official Saskatchewan resources and links, social media resources, knot & rig resources |
| 4 | **Maps** | Embedded Google My Maps (SK Anglers Map), bathymetry resources (C-Map Genesis, GPS Nautical) |
| 5 | **Library** | Reference science: solunar theory, barometric pressure, lure colour / light spectrum by depth, walleye biology, SK resources, ice safety |
| 6 | **Trophies** | Trophy Room: catch logging with photo, Personal Bests podium, SCPO provincial records table + live fetch, provincial record alerts, Master Angler program, CSV export |

### Key features to keep working (regression checklist)

After ANY change, confirm none of these broke:

**Bite tab**
- Bite rating fills in from live GPS + weather data
- Pressure uses **mean sea-level pressure** (MSL), not surface pressure, so
  readings match consumer weather apps
- Pressure trend compares the **current hour against 3 hours earlier**, never
  a fixed clock window such as midnight vs 3am
- Stoplight rows show red / yellow / green per factor (pressure, solunar, moon
  phase, time of day, cloud cover, wind, season)
- Pressure trend icons stay on the stoplight rows; time-of-day icons were
  removed on purpose, so do not bring them back
- Science popup modal opens from each stoplight row and closes properly
  (CSS: `.science-overlay` and related classes; these were lost once before,
  so don't delete them)

**Tackle tab**
- Targeting Coach hero card: target depth, structure type, bathymetric
  feature, bottom composition, colour rationale, all driven by live conditions
- Lure Selector covers all 18 SCPO species
- Retrieve advice is species-specific and adjusted by Bite tab activity level
  (aggressive / standard / finesse / deadstick)
- Ice lures never appear in open-water results and the reverse; species and
  lure matching is exact, never partial string matching
- Colour advice follows depth-based light loss (red fades by ~15 ft, orange by
  ~25 ft, etc.)
- Rod recommendation shows inside the lure selector results

**Trophies tab**
- Catch log with photo upload; Personal Best is decided by **length in
  inches only**; weight is optional
- Personal Bests podium: top 3 per species with 🥇🥈🥉
- Bite conditions are auto-captured on save
- Provincial record comparison checks **both** length and weight
  independently; the alert text is exactly **"POTENTIAL PROVINCIAL RECORD!"**
  and links to the SWF record submission page
- Master Angler qualifying species table and tier display
- CSV export works
- SCPO records table covers all 18 species; the live-fetch button highlights
  differences against the hardcoded values
- Personal Podium Entry Form starts **collapsed**

**Global**
- iOS home screen icon is a real PNG embedded as a **base64 data URI** in the
  HTML. Never replace it with an external file path.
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
- The Trophies catch log sections are wrapped in `catchLogWrapper` and
  `pbWrapper` divs with `style="display:none"` **written directly into the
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
  Club Facebook group, C-Map Genesis, GPS Nautical.
- **Knots:** the app uses the Dropper Loop Knot (it replaced the Surgeon's
  Knot) and the Uni Knot (it replaced the Loop/Rapala Knot). Don't revert
  these.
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
- **Hero cards:** each tab opens with a `tab-hero` gradient hero card. New
  tabs or major sections follow the same pattern.
- **Card layouts:** compact, consistent spacing, readable outdoors in
  sunlight.
- **Defaults:** new collapsible sections start collapsed unless Kirk says
  otherwise.
- Emoji used as icons (🎣 📏 ⚖️ 🥇 🏆 📚 📍) are part of the style. Keep using
  them the same way.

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

- Tab bar element / tab switching function:
- Tab panel container IDs (all six):
- Scroll-area container:
- Weather / GPS fetch functions:
- Bite rating calculation function:
- Stoplight rendering function:
- Science popup open/close functions:
- Lure database object(s):
- Lure Selector / Targeting Coach functions:
- Rod & Setup Guide data:
- Catch log save / render functions:
- Personal Bests / medal functions:
- SCPO records data + live fetch function:
- Master Angler data:
- CSV export function:
- localStorage keys in use:
- Collapsible section shared CSS classes / toggle function:
- `tab-hero` CSS:
- Base64 icon location (`<link rel="apple-touch-icon">`):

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
