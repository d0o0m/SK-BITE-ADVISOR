# Tackle rulebook: owner notes and review

Kirk's answers to the questions at the end of `tackle-rulebook-batch1.md`, plus Claude's review of that report. When the coach is built, rules taken from here carry the tag **"AI Assist"** (the label Kirk chose; the rules come from his experience), with the links he gave as supporting sources. Where those links are Facebook posts, YouTube videos or general fishing sites, they count as **Low** confidence.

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
6. **Regulations:** not checked line by line (Kirk's decision). The coach shows what the report found and tells the angler to refer to the Anglers' Guide if unsure (rule in section 10).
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
**Whenever the coach quotes a regulation** (limits, closures, openers, slot sizes, barbless waters, bait rules), it adds a reminder to refer to the current Saskatchewan Anglers' Guide if unsure.

## 11. Claude's review of batch 2 (to fix when building)
1. **Lake trout midwinter is rated High** on a single 2026 study (PNAS). Use Medium until another source agrees.
2. **Burbot timing:** "moving to the shoals from February" sits in the `midwinter` (January) row; move it to `lateice`.
3. **Source conflicts:** burbot preferred temperature 7–18 °C vs avoids >14 °C; sauger spawning 6–12 °C vs 3.9–6.1 °C; sauger target 20–24 °C vs 18.6–19.2 °C (Tennessee). With sauger coached as walleye, only the burbot conflict still matters.
4. **Sources:** several S-IDs have no link (the report says so), and many sources are Ontario or US. Saskatchewan-specific sauger and splake sources are thin.
5. **Adjustment names differ between batches** (batch 1: `dawn_dusk`, `windward_shore`, `clarity_murky`; batch 2: 23 separate keys). Line them up when building.
6. **Bait:** where sources use minnows (sauger, whitefish minnow heads, splake tip-ups), they must be dead, commercially frozen or preserved bait in Saskatchewan.
7. **Regulations:** not checked line by line (Kirk's decision). The coach shows what the report found and tells the angler to refer to the Anglers' Guide if unsure (rule in section 10).

---

# Batch 3 (Rainbow, Brown, Brook, Tiger, Cutthroat Trout, Arctic Grayling)

Report: `tackle-rulebook-batch3.md` (normal chat with web search, so thinner than batches 1–2). Its JSON is complete: six species, six seasons each.

## 12. Kirk's answers (batch 3)
1. **Cutthroat: no Saskatchewan water holds them now.** The project rule is to always cover all 18 species, so keep Cutthroat in the coach's species list. Instead of tactics it shows a note: "No known Saskatchewan water holds cutthroat now (historic stocking only; the provincial record is from Little Raspberry Lake, 1996)." Kirk can still decide to hide it later.
2. **Stocked trout ponds in summer are unpredictable.** People fish them all summer, success unknown; some stocked waters are said to produce all year. The coach keeps summer pond advice Low and doesn't promise a bite.
3. **Rainbow trolling speeds** (owner knowledge; replaces the report's US 1.5–2.5 mph spring figure; the Diefenbaker fall 2–2.5 mph from Hooked Magazine still fits):
   - **Early spring and late fall** (cold water, roughly under 50–60 °F): start around **1.2–1.8 mph**. Drop to 1.0–1.5 mph when fish are sluggish, or run 1.8–2.5 mph with clean-running spoons or flies when there's chop and fish are active. Rainbows sit near the surface or in the top 5–20 ft.
   - **Summer** (warm water, thermocline):
     - Search trolling: **2.5–3.0+ mph** with spoons, crankbaits or trolling flies to cover water and trigger reaction bites, especially in low light or wind chop.
     - Deep or fussy fish: **1.0–2.0 mph** when rainbows are deep (often 15–60+ ft depending on surface temperature) or on small presentations such as a dodger and worm.
4. **Brook, tiger and cutthroat rods:** Kirk has no gear for these; use the app's current values (Low, unsourced), as the report did.
5. **Grayling:** Kirk has never fished them and would rely on the app on a first trip. Grayling advice must be clear and beginner-friendly, and say it's summer-focused with no ice or fall pattern.

## 13. Claude's review of batch 3 (to fix when building)
1. **Ignore the report's record figures.** It quotes records from a 2022 news list (T9) that disagree with the app's SCPO table (brook trout 6 lb 2 oz Lake Amyot 1973 vs the app's 7 lb 5 oz Loch Leven 2004; brown trout 17 lb 12 oz Piprell 1987 vs the app's 38" Diefenbaker 2018). The coach doesn't need record figures; the Trophies records table stays as it is.
2. **Summer rows assume a deep lake.** Many trout ponds are shallow; label summer depth advice "in deeper lakes" and keep pond advice Low.
3. **Grayling spawning (mid-May to mid-June) overlaps the May 25 northern opener.** In spring, the coach says to leave spawning fish in the rapids alone.
4. **Brook trout "go deeper above 20 °C" is rated High** on a single source (COSEWIC). Use Medium.
5. **Tiger trout and cutthroat** mostly borrow "same as Brook / Rainbow", so they're nearly all Low.
6. **Weak sources:** the 2022 Stacker record list (T9), a 1998 government page copied to a personal GitHub site (T7, T25), lodge blogs (T46, T48), and heavy use of SaskLakes (privately run).
7. **Bait:** sources using live minnows or prawns (T28, T31) become dead or preserved bait, worms, Saskatchewan leeches or artificials.
8. **Regulations:** shown as the report found them, with "refer to the Anglers' Guide if unsure" (section 10).

---

# Batch 4 (Lake Sturgeon, Channel Catfish, Largemouth Bass, Common Carp)

Report: `tackle-rulebook-batch4.md` (normal chat with web search). Its JSON is complete: four species, six seasons each, the same 23 adjustment keys, plus a `status` line per species (show it first) and `handling` rules for sturgeon. All 18 species now have a rulebook.

## 14. Kirk's answers (batch 4)
1. **Sturgeon spawning sites: steer anglers away.** Lake sturgeon are borderline endangered. In spring (11–18 °C, May–June) the coach says to stay away from spawning sites below dams, falls and rapids, not just mention them. Always show the handling rules and "catch-and-release only".
2. **Sturgeon through the ice:** Kirk knows of no one doing it, but it's possible (they live in Lake Diefenbaker, and some river sections freeze enough to fish). Ice seasons stay skipped ("no winter coaching; no source"). If ever added, the handling rule needs an ice version (don't haul the fish out onto the ice).
3. **Cut bait for catfish:** cut-up frozen minnows or shiners are fine (commercially frozen or preserved dead bait, batch 1). Replace the report's "non-edible parts of a kept fish only" wording with that.
4. **Boundary Dam Reservoir bass in winter** (owner knowledge):
   - About 1,412–1,484 acres; power-station discharge keeps a large part ice-free. No published depth chart (max/average depth unknown).
   - Winter bite centres on the open, warm water around the power station's return, not classic ice fishing.
   - Where: transitions where warm discharge meets deeper holding water, rock and riprap edges, remaining weed lines and drop-offs. Summer bass sit shallower in weeds and bays; in cold water they hold tighter to warm edges, rock and deeper basins.
   - Bite: slower, more deliberate takes than summer; fish can stack on current seams and edges, so work the water methodically.
   - Presentations: Texas-rigged craws or creature baits (natural brown/orange, or black/blue) dragged with long pauses; Ned rigs or small jig-and-plastic combos hopped slowly on the bottom; now and then a swimbait, blade or suspending jerkbait to check for fish staging off the main plume.
   - Safety: the warm plume makes ice edges deceptive, slushy and shifting. Treat any nearby ice as unsafe.
   - Regulation: limit 0, catch-and-release (refer to the Anglers' Guide if unsure).

## 15. Claude's review of batch 4 (to fix when building)
1. **No winter coaching** for sturgeon, catfish and carp (skipped, no source); bass winter now comes from Kirk's notes above.
2. **Carp temperature conflict:** 27–32 °C (U28) vs about 20 °C (U29).
3. **No High-confidence rules.** Spawning timing is from Ontario; many tactics are US (one carp source is UK); Boundary Dam details come from Wikipedia and a news story.
4. **Bait:** sources using live minnows or frogs become nightcrawlers, legal dead bait, stink bait or artificials.
5. **Records:** the report's catfish record (14 lb 2 oz, Qu'Appelle River, 1998) matches the app's SCPO table; the coach doesn't need record figures anyway.
6. **Regulations:** shown as the report found them, with "refer to the Anglers' Guide if unsure" (section 10).

---

# Batch 5A (Walleye and Sauger, Northern Pike, Yellow Perch: gaps, top 3 lures with cadence, depth by time of day)

Report: `tackle-rulebook-batch5a.md` (prompt: `tackle-rulebook-batch5-prompt.md`). Its sources are numbered S1–S60, which clash with batch 3's S-numbers, so in the app they become `5A-S1` … `5A-S60`.

## 16. Kirk's answers (batch 5A)
1. **Colour is about light and depth, not season.** Don't use season-specific colours or the report's per-lure colour lists. The coach's Colour card stays driven by clarity, light and depth; the report's clarity and light colour scheme for each species (not season-based) can be shown under it.
2. **Perch rod lengths:**
   - Ice: 23–28 in for tight shelters, shallow sight fishing and tiny tungsten micro-jigs (least tip bounce); 28–36 in is the best all-round range (hole-hopping, deeper basins, light spoons and glide baits; more sweep on the hookset and more cushion for big jumbos); 36 in+ outdoors to keep the tip above the snow or handle heavier lures and fish.
   - Open water: 6–7 ft ultralight or light spinning rod with a fast tip (light jigs, slip bobbers, light leaders and small hooks); 7 ft+ for longer casts on open flats, more line pickup on slack or deep presentations, or more leverage from a boat or the bank.
3. **Walleye spring depths:**
   - Right after the spawn / at the opener: 3–10 ft. The warmest water you can find: creek and river mouths, flooded bays, dark-bottom flats, and wind-blown sand or gravel shorelines a degree or two warmer than the main basin.
   - Recovery and staging, once the water climbs past the low 50s °F (about 10–11 °C): 4–15 ft, on nearby points, submerged humps, early weed lines and the first sharp drop-off off the spawning flats.
   - Big river systems and reservoirs (such as Tobin Lake): 15–28+ ft along steep edges, ridges and slack water near dams, especially when bright sun pushes light-sensitive fish off the flats.
4. **Pike depths and bottom:** late ice, 3–12 ft near shallow spawning bays, on dark, soft bottom (mud, silt and decaying vegetation). Fall, 8–20 ft along main-lake drop-offs and the last green weed edges. This settles the report's fall conflict.
5. **Trolling rods:**
   - Walleye: 7 ft–8 ft 6 in (shorter is easier for one angler running boards; longer separates lines); medium to medium-heavy, moderate or moderate-fast. Line-counter reels with about 10–14 lb mono for crankbaits, snap weights and boards, or braid (FireLine) on dedicated diver setups.
   - Northern pike: 7–8 ft+; medium-heavy to heavy, moderate-fast to fast for solid hooksets on big baits; heavy-duty guides and reel seats; 30 lb+ braid is common for larger baits and leaders, with deep divers or in-line divers where needed.
   - Lake trout: 7 ft 6 in–9 ft, often downrigger- or dipsey-specific; medium to medium-heavy, moderate to moderate-fast to cushion runs without tearing hooks; light-to-moderate mono (about 10 lb) on downrigger stacks, or heavier setups for big spoons and hardware in deep basins.
   - Every other species: show the average, 7–9 ft, medium to medium-heavy.
6. **Open-water perch:**
   - Depth: spring (post-spawn) 4–10 ft in warming bays, flooded timber and new pencil reeds; summer 10–18 ft along weedlines and mid-lake humps (on big windswept prairie lakes such as Last Mountain and Diefenbaker, active schools roam open mud basins chasing insect hatches); fall 15–25+ ft, following baitfish toward main-lake basins, steep shoreline breaks and the bases of sunken islands as weeds die.
   - Structure: the outside deep edge or open pockets of healthy cabbage, coontail or milfoil; bottom transitions where hard bottom (gravel, sand, scattered rock) meets soft basin mud (mud holds bloodworms and larvae; the hard edge is the ambush spot); broad, gently sloping points, sunken flats and soft-bottomed saddles between humps (unlike walleye on sharp drop-offs).

## 17. Claude's review of batch 5A (to fix when building)
1. **Kirk's answers above win** wherever they differ from the report (spring walleye depth, pike late-ice and fall depth and bottom, perch rods and open-water depths, trolling rods). They carry the AI Assist tag.
2. **Cadence is the main new content:** every lure has a standard cadence; most have slow and fast versions, and ice lures have a sonar tip. The coach picks slow for a finesse or deadstick bite and fast for an aggressive one.
3. **Midwinter walleye 25–35 ft by day, about 20 ft at twilight** (In-Fisherman, Medium) becomes the time-of-day depth. Anything past 30 ft keeps the catch-and-release warning (the report's question 6: the warning stays).
4. **Fall walleye 15–10 °C pattern** replaces the old "no sourced feeding pattern yet" rule.
5. **Bait:** the report already turned live-minnow advice into frozen or preserved minnows, salted minnows or fish parts (a perch eye or belly strip from a fish in your limit). Waxworms and spikes for perch: the report couldn't confirm insect larvae in the guide, so the coach says to check the Anglers' Guide.
6. **Weak sources:** 5A-S49, S50, S52, S58 and S59 are secondary sites; rules resting on them are Low. Colour-research findings (no proven colour effect for walleye or pike) are kept as a note.
7. **Sauger:** the walleye plan, one depth band deeper, with the daytime bite lasting longer in murky water. Walleye–sauger hybrids (saugeye) are documented in Lake Diefenbaker and Tobin Lake (Graham et al. 2021).
8. **Lac la Ronge barbless** (report question 7): left as the regulations line has it, with "refer to the Anglers' Guide if unsure" (section 10).
