# Tackle rulebook: owner notes and review (batch 1)

Kirk's answers to the questions at the end of `tackle-rulebook-batch1.md`, plus Claude's review of that report. When the coach is built, rules taken from here carry the tag **"Owner knowledge"** (Kirk's experience), with the links he gave as supporting sources. Where those links are Facebook posts, YouTube videos or general fishing sites, they count as **Low** confidence.

---

## 1. Summer thermocline (default when there is no temperature reading)
- Typically **10–40 ft (about 3–12 m)**. Often shallower in stained or smaller prairie and boreal basins.
- Many Saskatchewan lakes are fairly shallow or wind-swept, so stratification is seasonal and lake-specific, not uniform.
- Coach use: in summer, with no reading, say "just above the thermocline, typically 10–40 ft; shallower in stained or small lakes". A surface + depth reading overrides this.

## 2. Ice-on and ice-off dates
- There is no single province-wide date. In 2026 most small and mid-sized lakes froze between early November and mid-December, while big reservoirs and northern lakes froze later. This is a note about 2026, not a rule.
- Coach use: point the angler to the SaskLakes ice-date tracker, https://sasklakes.ca/lake-ice-dates/ (Claude couldn't open it from its session; Kirk to confirm the link works).

## 3. Yellow perch: open water
| Season | Depth | Where | Tactics |
|---|---|---|---|
| Spring (ice-out into June) | stage on deeper breaks, then 4–12 ft bays as water warms into the 40s–50s °F | gravel and sand flats, early cabbage and reed edges | slip float with a piece of crawler or a leech, light jigs, 2–3 in swimbaits or grubs; cover water slowly |
| Summer (Jul–Aug) | 15–30+ ft, near or above the thermocline | deep weed edges, mid-lake saddles, isolated rock piles | find loose schools on sonar instead of working bare shorelines; jig leeches, drop-shot small plastics, drag or hop rigs in the bottom 6 in |
| Fall (Sep–Oct) | 8–15 ft | sand-to-rock transitions, points, baitfish flats | windblown edges trigger aggressive bites; bigger fish often sit a little apart from the small ones |

Sources Kirk gave: tforods.com (early-season perch), Wired2Fish (spring perch), Outdoor Canada (perch pointers), truenorthangler.ca, rigme.com, fishingreminder.com, YouTube videos.
Bait: crawlers and leeches are legal; leeches must be from Saskatchewan (batch 1 regulations).

## 4. Walleye: ice depths
- **Default:** start in **12–25 ft**.
- **Early ice and low light** (about an hour before and after sunset): **10–16 ft**, on weed edges, shallow bays, and flats next to deeper water.
- **Reservoirs and drop-offs:** **12–24 ft**, on muddy flats, points and rock shelves. Examples: Lake Diefenbaker often 12–22 ft; Blackstrap often 18–24+ ft edges.
- **Midday, or deep and clear basins:** **25–35+ ft**, on humps, stair-steps and main-lake breaks on larger, clearer northern or deep lakes.
- **Clarity:** murky or stained water pulls the bite shallower; clear water pushes fish deeper in bright hours. This agrees with Lester et al. 2004 in batch 1.
- **Time of day:** slide from deep edges onto the next flats and points as light drops, then back out if the bite stalls.
- **Catch-and-release:** whenever a depth past 30 ft is shown, add the Anglers' Guide warning not to catch and release deeper than 30 ft.
- Coach links: SaskLakes ice-fishing reports https://sasklakes.ca/fishing/ice-fishing/ and walleye limits https://sasklakes.ca/fishing/walleye/ (Kirk to confirm both work).

Sources Kirk gave: Rapala.ca (early-ice walleye), Hooked Magazine (early ice on Lake Diefenbaker), a Saskatchewan Facebook group post, YouTube videos.

## 5. Walleye: ice jig weights
- Most anglers start with **1/8–1/4 oz** (or the tungsten equivalent), then go up or down for depth, current and how well the bait shows on sonar.
- **Under about 15 ft (shallow, first ice):** 1/16–1/8 oz. Good for shallow bays, calm water and finicky fish.
- **15–30 ft (everyday):** 1/8–1/4 oz. Covers most main-lake breaks, humps and vertical jigging.
- **30+ ft or river current:** 1/4–3/8 oz. Cuts line bow and keeps bottom contact.
- Bait: the source mentions minnow heads. In Saskatchewan these must come from dead bait fish that were commercially frozen or preserved (batch 1 regulations), never live minnows.

Sources Kirk gave: FishUSA and Fish Guide Pro jig-weight charts, Northland Tackle, Jay Siemens, YouTube.

## 6. Ice thickness (safety)
**Source: Lifesaving Society** (Kirk's choice). Primary link: Lifesaving Society Saskatchewan, "Check the ice", https://www.lifesavingsociety.sk.ca/education/watersmart/check-the-ice
These are minimums for new, clear, hard ice. No ice is ever 100% safe.

| Ice | Load |
|---|---|
| 7 cm (3 in) or less | stay off |
| 10 cm (4 in) | one person walking, skating, ice fishing or cross-country skiing |
| 12–18 cm (5–7 in) | one snowmobile or ATV |
| 20–30 cm (8–12 in) | one car or a group of people |
| 30–38 cm (12–15 in) | one medium truck (pickup or van) |

The app should use these same figures everywhere (Library Ice Safety card and the coach).

## 7. Still unknown
- Whether big, shallow prairie lakes (for example Last Mountain) run below 2 °C under the ice. Kirk doesn't know. Keep the 0 °C / 4 °C note with the report's "large, shallow, wind-exposed lakes may be colder" exception, marked UNVERIFIED.

---

## 8. Claude's review of batch 1 (to fix when building)
1. **The JSON is condensed:** one season per species and only some rules. The Markdown tables are complete; build the data from them. The batch 2–4 follow-up messages ask for the full JSON.
2. **The thermocline two-reading rule is flawed.** Its threshold (0.15 °C per ft of reading depth) grows with depth, so a deep reading can miss a real thermocline (e.g. surface 22 °C, 17 °C at 40 ft: a 5 °C drop against a 6 °C threshold says "no thermocline"). Use a fixed drop instead (about 1.5–2 °C between surface and depth means you're at or below the top of the thermocline).
3. **Gaps and overlaps between rules:** walleye has no summer rule for a 22–23 °C surface reading, and its "surface ≤ 22 °C" rule also catches cold readings. Perch's target is 21–24 °C but its rules use 20–24 °C.
4. **Depth gaps:** walleye ice depths are now filled (section 4) and so is open-water perch (section 3). Still thin: pike ice depths and walleye fall depths.
5. **Weak citations to check when building:** the Shaw 2021 walleye study is linked through fishing.info in one place (the PLOS ONE link is also given); Kuparinen 2010 points to an author page, not the paper; part of the perch range leans on JungleDragon and TackleShare (the DFO synopsis also supports it); "Lakehead thesis" and "In-Fisherman SK ice story" have no link.
6. **Regulations to check against the printed 2026-27 Anglers' Guide:** openers May 5 / 15 / 25, the April closures, the barbless-waters list, and the bait wording ("No live fish. Dead or preserved bait, artificial lures, Saskatchewan leeches and worms").
7. **App text the report flags:** walleye "13–21 °C" and the "29.90–30.05 inHg peak" appear only in Library card summaries of outside articles. "No live bait" appears only in code comments. None of them drives the current coach. The Bite tab's pressure scoring (>1020 hPa = best) also has no support in this research; that's a Bite-tab decision for later.
