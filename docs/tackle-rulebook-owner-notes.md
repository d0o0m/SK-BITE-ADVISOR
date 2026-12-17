# Tackle rulebook: owner notes and review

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
2. **The thermocline two-reading rule is flawed.** Its threshold (0.15 °C per ft of reading depth) grows with depth, so a deep reading can miss a real thermocline (e.g. surface 22 °C, 17 °C at 40 ft: a 5 °C drop against a 6 °C threshold says "no thermocline"). Use a fixed drop instead (about 1.5–2 °C between surface and depth means you're at or below the top of the thermocline). **Replaced in batch 2:** batch 2 section 2 gives a fixed-difference rule (3 °C) for all species; use that.
3. **Gaps and overlaps between rules:** walleye has no summer rule for a 22–23 °C surface reading, and its "surface ≤ 22 °C" rule also catches cold readings. Perch's target is 21–24 °C but its rules use 20–24 °C.
4. **Depth gaps:** walleye ice depths are now filled (section 4) and so is open-water perch (section 3). Still thin: pike ice depths and walleye fall depths.
5. **Weak citations to check when building:** the Shaw 2021 walleye study is linked through fishing.info in one place (the PLOS ONE link is also given); Kuparinen 2010 points to an author page, not the paper; part of the perch range leans on JungleDragon and TackleShare (the DFO synopsis also supports it); "Lakehead thesis" and "In-Fisherman SK ice story" have no link.
6. **Regulations to check against the printed 2026-27 Anglers' Guide:** openers May 5 / 15 / 25, the April closures, the barbless-waters list, and the bait wording ("No live fish. Dead or preserved bait, artificial lures, Saskatchewan leeches and worms").
7. **App text the report flags:** walleye "13–21 °C" and the "29.90–30.05 inHg peak" appear only in Library card summaries of outside articles. "No live bait" appears only in code comments. None of them drives the current coach. The Bite tab's pressure scoring (>1020 hPa = best) also has no support in this research; that's a Bite-tab decision for later.

---

# Batch 2 (Sauger, Lake Trout, Lake Whitefish, Burbot, Splake)

Report: `tackle-rulebook-batch2.md`. Its JSON is complete (all six seasons per species, 23 condition adjustments each) and its fixed-difference thermocline rule replaces batch 1's.

## 9. Kirk's answers (batch 2)
1. **Sauger = walleye.** Kirk has caught sauger in Lake Diefenbaker and the North and South Saskatchewan rivers, usually with walleye tactics. Coach sauger with the walleye rules, adding the report's sauger notes where they apply (a little deeper and more light-shy than walleye, likes turbid water and river current).
2. **Lake depths.** Most Saskatchewan lakes have a basin of about 30 ft; some reach 40–60 ft; Lake Diefenbaker and Tobin are deeper. The report's deep-water depths (summer whitefish 59–121 ft, lake trout 118+ ft, Lake Simcoe 70–80 ft) only apply to deep lakes. The coach must say "in deep lakes", or point to the deepest basin when the lake is shallower. Drop the Lake Simcoe (Ontario) figure.
3. **Lake trout trolling speed** (owner knowledge; replaces the report's 3–4 mph US figure). Start around 1.5–2.2 mph:
   - Ice-out / cold water (low 30s to ~40 °F): **1.0–1.5 mph**. Fish are sluggish and won't chase far; let spoons or tubes keep a tight wobble without blowing out.
   - Mid-spring / warming (upper 40s to low 50s °F): **about 1.8–2.2 mph**. A good all-round pace for flatlined crankbaits (e.g. Shad Raps), leadcore, or downriggers near shorelines, points and current seams.
   - Late spring / active fish chasing fast baitfish: **2.5–3+ mph**, though the middle range is usually more consistent.
4. **Burbot spawning shoals:** mention them (legal, no closure found), but don't send anglers there as the main advice.
5. **Whitefish rods:** separate ice and open-water setups.
6. **Thermocline on sonar:** sometimes fuzzy, sometimes distinct. Keep the 3 °C rule at Low confidence for the exact value.

## 10. Coach-wide rule from Kirk
**Whenever the coach quotes a regulation** (limits, closures, openers, slot sizes, barbless waters, bait rules), it adds a reminder to check the current Saskatchewan Anglers' Guide.

## 11. Claude's review of batch 2 (to fix when building)
1. **Lake trout midwinter is rated High** on a single 2026 study (PNAS). Use Medium until another source agrees.
2. **Burbot timing:** "moving to the shoals from February" sits in the `midwinter` (January) row; move it to `lateice`.
3. **Source conflicts:** burbot preferred temperature 7–18 °C vs avoids >14 °C; sauger spawning 6–12 °C vs 3.9–6.1 °C; sauger target 20–24 °C vs 18.6–19.2 °C (Tennessee). With sauger coached as walleye, only the burbot conflict still matters.
4. **Sources:** several S-IDs have no link (the report says so), and many sources are Ontario or US. Saskatchewan-specific sauger and splake sources are thin.
5. **Adjustment names differ between batches** (batch 1: `dawn_dusk`, `windward_shore`, `clarity_murky`; batch 2: 23 separate keys). Line them up when building.
6. **Bait:** where sources use minnows (sauger, whitefish minnow heads, splake tip-ups), they must be dead, commercially frozen or preserved bait in Saskatchewan.
7. **Regulations to check against the printed 2026-27 guide:** lake trout fall closures (East Trout and Little Bear limit 0 and Whelan Bay closed Sept 10–Nov 10; Cold Lake limit 0 Sept 15–Nov 15); Cold Lake lake trout 1 fish, 25.6–27.6 in; Lake of the Prairies opening May 9; splake waters open all year (Diamond, Jade, Sapphire, Beatty, Mullock); proposed provincial burbot limit of 4 for 2027-28.
