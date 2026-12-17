# SK Bite Advisor — Species Coaching Rulebook, Batch 2 (Sauger, Lake Trout, Lake Whitefish, Burbot, Splake)

> Research output for Claude Code. Source IDs like [S1] are explained in the **Source key** in section 1. Bracketed numbers like [1] point to the numbered **Reference links** list at the end of this file. This batch reuses the shared sections from batch 1 (`SK_Bite_Advisor_Rulebook_Batch1.md`) and only adds to them where these species differ. **The new fixed-difference thermocline rule in section 2 replaces batch 1's scaled 0.15 °C/ft rule for all species.**

Lake trout is the best-sourced species in this batch. Whitefish and burbot have reliable ice tactics but thin open-water data. Sauger and splake depend mostly on non-Saskatchewan sources. Three of the app's rod/line values need correcting: whitefish (ice), burbot (ice) and lake trout (trolling).

## TL;DR
- **Temperature targets and spawning:**
  - Lake trout: target 8–12 °C (46–54 °F); spawn at 8.9–13.9 °C.
  - Whitefish: target 8–14 °C; spawn below 8 °C.
  - Burbot: prefer 7–18 °C; spawn under ice at 0.6–4 °C.
  - Sauger: target 20–24 °C; spawn at 3.9–12 °C.
  - Splake: prefer ~12–16 °C ("between those of lake trout and brook trout (about 54°F and 61°F)", Maine IF&W 2002). The same plan finds "no credible documentation of splake reproduction in the wild."
- **Deep catch-and-release:** the 2026-27 Anglers' Guide says catch-and-release "in depths greater than nine metres (30 feet) should be avoided." Burbot have a closed swim bladder; in Green Bay, "many burbot caught from depths greater than 10 m floated at the surface" after release (Bruesewitz, Coble & Copes 1993). Lake trout and whitefish can burp gas but still get barotrauma. Coach deep fish of all three species as harvest fish, and never suggest fizzing.
- **New thermocline rule:** if the surface reading minus the depth reading is ≥3 °C (5.4 °F), the thermocline is at or above the reading depth. This fixed difference replaces batch 1's scaled rule.
- **Fall closures** fall in the `fall` and `earlyice` rows:
  - East Trout and Little Bear: limit 0, Sept 10–Nov 10.
  - Whelan Bay: closed Sept 10–Nov 10.
  - Cold Lake: limit 0, Sept 15–Nov 15.

## 1. Summary
**Coverage:** five species × six seasons. Seasons with no source are marked `skipped`.

**Main gaps:** Saskatchewan Shield-lake thermocline depths, Saskatchewan sauger tactics, open-water burbot and splake, open-water rod lengths, and lake trout trolling speed at depth.

**Confidence (54 rules):** High 6, Medium 30, Low 18.

| Species | High / Medium / Low |
|---|---|
| Sauger | 0 / 5 / 6 |
| Lake trout | 4 / 8 / 0 |
| Whitefish | 1 / 7 / 3 |
| Burbot | 0 / 5 / 4 |
| Splake | 0 / 4 / 5 |
| Shared rules | 1 / 1 / 0 |

| Species | Target °C (°F) | Spawning °C (°F) | Timing |
|---|---|---|---|
| Sauger | 20–24 (68–75) [S2] | 6–12 (43–54) [S2]; 3.9–6.1 (39–43) [S31,S33] | May–Jun, night |
| Lake trout | 8–12 (46–54) [S8]; ~10 (50), DFO: "about 10 degrees Celsius" [S3] | 8.9–13.9 (48–57) [S3]; surface ≤12 (54) [S15] | Aug–Nov |
| Lake whitefish | 8–14 (46–57) [S2,S49] | <8 (46) [S4]; 1–8 (34–46) [S2] | Sep–Dec |
| Burbot | 7–18 (45–64) [S2] | 1–4 (34–39) [S2]; 0.6–1.7 (33–35) [S26] | Jan–Mar, under ice |
| Splake | ~12–16 (54–61) [S54] | n/a (no documented reproduction) [S54] | stocked |

### Source key (IDs used in the tables and JSON)

*Government sources:*
- S1 2026-27 Anglers Guide, Gov. of Saskatchewan 2026: https://pubsaskdev.blob.core.windows.net/pubsask-prod/153858/2026-27_Anglers_Guide.pdf
- S3 Lake Trout profile, DFO: https://www.dfo-mpo.gc.ca/species-especes/profiles-profils/lake-trout-touladi-eng.html
- S4 Lake Whitefish profile, DFO: https://www.dfo-mpo.gc.ca/species-especes/profiles-profils/lake-whitefish-grand-coregone-eng.html
- S10 PNAS 2026, sub-ice lake trout: https://www.pnas.org/doi/10.1073/pnas.2600502123
- S12 DFO Tech. Rep. 2778: https://publications.gc.ca/collections/collection_2012/mpo-dfo/Fs97-6-2778-eng.pdf
- S48 DFO CSAS 2022/044: https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/41063600.pdf
- S54 Maine IF&W Splake Plan: https://www1.maine.gov/ifw/docs/strategic-management-plans/splake.pdf

*Science and agency sources:* S2 Ontario Freshwater Fishes Life History Database (Eakins); S5 Plumb & Blanchfield 2009, ELA telemetry; S6 Sellers et al. 1998, CJFAS; S7 Littlefair et al. 2021, Mol. Ecol.; S8 Lakehead University thesis; S9 University of Toronto thesis (Christie & Regier 1988); S11 Rawson 1961, Lac la Ronge, via ADF&G; S15 FECPL/Carleton thesis 2013; S16 CJFAS 2023, ice-angling impairment; S17 Wisconsin DNR; S19 Freshwater Fisheries Society of BC; S20 NAJFM 1993, burbot deflation; S21 PNNL-24720; S22 Minnesota DNR; S23 FishBase glossary and Oxford Dictionary of Ecology; S24 Wilson et al. 2020, mixed depth; S25 Hofmann & Fischer 2002, TAFS; S26 BC burbot summary (Scott & Crossman); S27 Animals 2021, burbot; S31 Michigan NFI; S34 USFWS sauger summary 2025; S35 Wyoming G&F; S49 COSEWIC 2008; S56 University of Alaska Fairbanks ice review; S57 AFS Fisheries winter ice primer.

*Angling and media sources:* S13 Tourism Saskatchewan 2017; S14 Outdoor Canada, climate; S18 Hooked Magazine; S28 Pyzer/Matity, Outdoor Canada 2013; S29 In-Fisherman, burbot (Matity); S30 Pyzer, burbot drumming; S32 In-Fisherman, saugers; S33 Ontario Out of Doors, sauger; S36 Bass Pro 1Source, sauger; S37–S39 In-Fisherman, ice lakers; S40 Pyzer, bottom lakers; S41 Destination Ontario; S42 Outdoor Canada, trolling; S43 MidWest Outdoors (US); S44 In-Fisherman, Wegman whitefish; S45 In-Fisherman, "Dance the white fantastic"; S46 In-Fisherman, Eberts whitefish; S47 In-Fisherman, "Where and how to catch whitefish"; S50 Pyzer, Ontario trophy splake; S51–S52 Pyzer, splake; S53 SaskLakes splake; S55 SaskToday; S58 Northern Wilds.

> Note: the research report gave URLs for the government S-sources above and for the numbered reference links at the end of this file. Many of the other S-sources correspond to those numbered links (for example S2 → [14]/[28]/[33], S29 → [36], S47 → [29], S50 → [43], S53 → [41]), but the report did not give a complete S-ID-to-URL table.

---

## 2. Shared adjustments (batch 1 reused, plus additions)

- **Pressure trend:** same as batch 1 (low weight). No species-specific studies were found for these five.
- **Solunar:** same as batch 1. No evidence was found for these five.
- **Light (species-specific):**
  - Sauger are more light-sensitive than walleye: deeper when bright, shallower on dark, windy or snowy days [S32].
  - Burbot feed at night [S2] and bite after walleye quit for the night [S28].
  - Lake trout use surface water "as warm as 19-20 °C, predominantly at night" (Sellers et al. 1998, CJFAS, as summarised by Plumb & Blanchfield 2009) [S6].
- **Lure colour by depth and live-bait rules:** same as batch 1. Where a source used live minnows (S36, S45, S50), substitute dead, commercially frozen bait or plastics [S1].
- **JSON shorthand:** `"gen"` means "same as general (batch 1 shared rule)". `"same_as"` points to the season row whose fields it repeats.

### Deep catch-and-release (High) [S1, S16–S22]
- **Guide advice:** the 2026-27 Anglers' Guide states that catch-and-release "in depths greater than nine metres (30 feet) should be avoided," because most Saskatchewan species cannot adjust quickly to the pressure change. It also says "Venting of distended swim bladders, or fizzing, is discouraged" [S1].
- **Burbot:** closed swim bladder (physoclistous) [S19,S21]. In Green Bay, Lake Michigan, "many burbot caught from depths greater than 10 m floated at the surface when tagged and released because of expanded swim bladders" (Bruesewitz, Coble & Copes 1993, NAJFM). The same study found deflating the swim bladder did not affect survival [S20]. BC advises releasing only burbot caught shallower than 30 ft, or using a descender [S19].[1]
- **Lake trout:** open swim bladder (physostomous). They can burp gas if reeled slowly [S17],[2] but this is unreliable [S18],[3] and lake trout caught through the ice showed barotrauma [S16].[4]
- **Whitefish:** coregonids are listed as having open swim bladders [S18].[3] No whitefish release study was found (UNVERIFIED).
- **Coach logic:** if the suggested depth is over 30 ft, show: "Fish this deep usually don't survive release. Keep legal fish; if releasing, reel slowly, keep it in the water, don't fizz."

### Ice exceptions (additions)
- **Rivers:** under-ice water is at or very near 0 °C throughout because turbulence keeps it mixed. Supercooling is typically below 0.1 °C [S56,S57].[5] This is now sourced. There is no 4 °C refuge in rivers, so coach river sauger to deep, slow pools [S35].
- **Lake trout:** prefer 0–2 °C under ice, and their depth tracks the 2 °C isotherm [S10].[6] That puts them in the upper water column, not on the 4 °C bottom.
- **Burbot and whitefish:** use the deep ~4 °C zone at first ice [S28,S45].

### Shield-lake thermocline (partial; still UNVERIFIED lake by lake)
- **Lac la Ronge:** lake trout were compressed below the 10 °C isotherm once the lake stratified [S11].[7]
- **Experimental Lakes Area (ELA) boreal trout lakes:** thermocline at 4.6–6.6 m (15–22 ft) [S7].[8]
- **Cold Lake:** 6–10 m (20–33 ft), from an unconfirmed EIA snippet only.[9]
- **La Ronge, Wollaston and Athabasca:** reportedly reach 18–19 °C with "not much of a thermocline" [S14, Low].[10] On these lakes, use temperature-at-depth readings.

### NEW fixed-difference surface + depth rule (replaces batch 1's 0.15 °C/ft rule for all species)
- Let **D = surface temperature − temperature at the reading depth**, in °C (3 °C = 5.4 °F).
  - **D ≥ 3 °C (≥ 5.4 °F):** layered. The thermocline is at or above the reading depth.
  - **1 ≤ D < 3 °C (1.8–5.4 °F):** weak layering or afternoon surface warming. Any thermocline is probably below the reading; suggest a deeper reading.
  - **D < 1 °C (< 1.8 °F):** mixed to at least the reading depth. The thermocline is below the reading or absent (turnover, or a polymictic or windswept lake).
  - **D < 0:** inverse layering (surface below 4 °C), near ice-out or freeze-up.
- **Basis:**
  - A thermocline is a gradient of at least 1 °C per metre [S23].[11]
  - Mixed-layer depth is commonly set at a fixed 1 °C drop from the surface [S24].[12]
  - The 3 °C trigger is the researcher's chosen margin, not a published value. It requires about 10 ft of thermocline-strength gradient, so sensor error or afternoon heating won't trip it.
- **Why fixed works for deep probes:** the threshold doesn't scale with depth, so a 40–80 ft probe below a 15–33 ft thermocline [S7] still gives a large D.
- **Confidence:** Medium for the direction; Low for the exact 3 °C value.

### Regulations (additions, from S1)
- The walleye limit includes sauger. Stocked trout include splake.[13]
- Lake trout catch-and-release limits:
  - CR1: 2, one over 25.6 in.
  - CR2: 2, none over 25.6 in.
  - CR3: one fish, 25.6 in or under.
- Lac la Ronge is CR1 with barbless hooks. Reindeer and Wollaston are CR1.[13]
- A province-wide burbot limit of 4 is proposed for 2027-28.[13]

---

## 3. Sauger

### A. Overview
- **Target temperature:** 20–24 °C (68–75 °F) [S2].[14] One Tennessee reservoir study found 18.6–19.2 °C [S34; southern source].[15]
- **Tolerated range and feeding thresholds:** UNVERIFIED.
- **Habitat:** prefers waters where the whole water column is within its preferred temperature [S31],[16] usually shallower than 20 ft [S2]. Turbid water; "rarely see sauger in clear water" [S33].
- **Spawning:** May–Jun at 6–12 °C [S2] or 3.9–6.1 °C [S31,S33].[17] At night over sand to boulder in 2–12 ft, just after walleye [S33].[18]
- **Forage:** fish and invertebrates [S31]. Saskatchewan diet UNVERIFIED.
- **Regulations [S1]:**
  - Counts toward the walleye limit of 4 (one over 21.7 in).
  - Tobin: 3, one over 33.9 in, none 21.7–33.9 in, barbless, closed Apr 1–May 14.
  - Lake of the Prairies: 4, none over 17.7 in, barbless, opens May 9.
  - Athapapuskow: 4, none over 21.7 in, barbless.
- **Prairie vs Shield:** a turbid prairie species; clear Shield water is marginal [S33].
- **Ice:** rivers are ~0 °C [S56]; fish slow pools deeper than 6 ft [S35].

### D. Rod and line
The app value (ML–M, F–XF, 6–10 lb fluoro, spinning) has no source and is kept as UNVERIFIED. Length, ice and trolling setups are UNVERIFIED. Low.

### B. Season profiles

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | First ice; lakes 0/~4 °C, rivers ~0 °C | Deeper than walleye on the same structure; river pools >6 ft | Deep holes, channel bends | Light-sensitive; feeds in low light | n/a | n/a | Bare jig + dead minnow near bottom; size UNVERIFIED | Orange, chartreuse | S32,S35,S36,S56 | Low |
| midwinter | Same as earlyice | Same | Same | Same | n/a | n/a | Same | Same | S32,S35 | Low |
| lateice | Pre-spawn UNVERIFIED; check Mar 1 spawning closures | UNVERIFIED | UNVERIFIED | UNVERIFIED | n/a | n/a | Same | Same | S1 | Low |
| spring | Spawn at 3.9–12 °C, then post-spawn. Closed before the May 5/15/25 openers (Tobin until May 14) | Spawn 2–12 ft at night; post-spawn deeper than walleye | Gravel/rubble shoals, tailwaters | Spawns after walleye | Small jig on bottom | UNVERIFIED | Jig + dead minnow or plastic | Orange, chartreuse | S1,S2,S31,S32,S33,S36 | Medium |
| summer | Target 20–24 °C; often mixed water | Rarely <8 ft; on humps at dawn/dusk in clear, bright water; shallower on dark days | Structure near deep water, current seams | Deeper, darker, swifter water than walleye | Jig | UNVERIFIED | Jig | Orange, chartreuse | S2,S32,S36 | Medium |
| fall | Skipped: no Saskatchewan or prairie source (only South Dakota river migrations) | — | — | — | — | — | — | — | S33 | Low |

### Water-temperature rules (open water)
- **Spring surface 3.9–6.1 °C (39–43 °F):** spawn window: night, gravel/rubble 2–12 ft, only if the season is open [S31,S33]. Medium.
- **Spring surface 6–12 °C (43–54 °F):** spawn/post-spawn; fish deeper than walleye [S2,S32]. Medium.
- **Summer surface 20–24 °C (68–75 °F):** in target; structure deeper than walleye; shallower on dark days [S2,S32]. Medium.
- **At-depth reading 20–24 °C (68–75 °F):** fish that depth; warmer → deeper; colder → shallower [S2]. Low.
- **Surface + depth pair:** shared fixed rule; sauger favour mixed (D < 1) water [S23,S24,S31]. Medium.

### C. Condition adjustments
- Bright or clear: go deeper [S32].
- Overcast, wind or snow: go shallower [S32].
- Dawn/dusk: shallow structure in clear water [S32].
- Midday: deeper; in turbid water they feed all day [S31].
- Murky: longer active period [S31,S34].
- All other conditions: gen.

---

## 4. Lake Trout

### A. Overview
- **Target temperature:** 8–12 °C (46–54 °F) [S8];[19] final preferendum 10.8–12.7 °C [S9]. DFO: "They tend to prefer cold water (about 10 degrees Celsius)" [S3].
- **Range actually used:** 2–18 °C in ELA telemetry, which showed the 8–12 °C rule understates habitat use [S5].[20] Lake trout have been documented in surface water "as warm as 19-20 °C, predominantly at night, but also to some extent during the day" (Sellers et al. 1998, CJFAS 55:170–179) [S6].
- **Thresholds:** they leave the shallows once surface water is warmer than 15 °C [S7].[21] Dissolved-oxygen floor is 4–6 mg/L [S8].
- **Spawning:** Aug–Nov at 8.9–13.9 °C over boulder/rubble in 3–39 ft [S3].[22][23] Often at dusk or night once the surface is at or below 12 °C, on wind-swept reefs in 0–33 ft [S15].[24]
- **Under ice:** prefer 0–2 °C [S10].
- **Forage:** cisco, whitefish, smelt, suckers [S41]. Saskatchewan diet UNVERIFIED.
- **Where:** 70 Shield lakes and 10 non-Shield lakes, about 2% of Shield lakes [S12].[25] Examples include La Ronge, Reindeer, Wollaston, Athabasca, Whiteswan, East Trout, Little Bear and Cold Lake [S1,S14].
- **Regulations [S1]:**
  - General: 3 (one over 25.6 in).
  - Athapapuskow: 1, none over 25.6 in, barbless.
  - Cold Lake: 1, must be 25.6–27.6 in; limit 0 Sep 15–Nov 15.[13]
  - East Trout and Little Bear: 2 (one over 25.6 in); limit 0 Sep 10–Nov 10.[13]
  - Whiteswan: 1; Whelan Bay closed Sep 10–Nov 10.[13]
- **Prairie vs Shield:** a Shield species. Big windswept lakes have weak thermoclines [S14, Low].

### D. Rod and line
- **Casting/jigging:** the app's M–MH, Fast, 10–15 lb matches the sourced 10–14 lb ice line [S41]. Length UNVERIFIED.
- **Trolling (added):** fibreglass downrigger rod with 10 lb mono [S42].[26]
- **Confidence:** Medium.

### B. Season profiles

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | First ice. Limit 0 or closed until Nov 10 (East Trout, Little Bear, Whelan Bay) and Nov 15 (Cold Lake) | 20–60 ft of water (to ~100); fish 15–25 ft below the ice | Rocky points, deep reefs, saddles; basin flats; mud flats | Cruising, suspended; most hits come on the fall | n/a | n/a | 3–4 in tube on a 1/4–3/8 oz head, lift 3 ft; 3/4–1 oz head pounded on bottom; tip-up with dead cisco | White/silver | S1,S37,S38,S40,S41 | Medium |
| midwinter | Prefers 0–2 °C; follows the 2 °C isotherm | Upper water column | Same | First-light bite | n/a | n/a | Same | Same | S10,S39,S41 | High |
| lateice | Late-winter shift UNVERIFIED; north zone closes Apr 15 | Same 2 °C-isotherm logic | Same | Same | n/a | n/a | Same | Same | S1,S10 | Medium |
| spring | Post ice-out, unstratified. Opens May 15 (central) / May 25 (north) | All depths; flatline 0–15 ft, leadcore 15–30 ft | Shorelines, shoals | Feeds high in the water column | Spoons | 3–4 mph (4.8–6.4 km/h) at ~10 °C surface (US source) | Tube | Len Thompson Yellow & Red | S1,S11,S42,S43 | Medium |
| summer | Below the 10 °C isotherm; 8–12 °C | Below a 15–33 ft thermocline, to 118 ft or deeper; shallow at night | Basin edges | Compressed into cold water; catch-and-release below 30 ft discouraged | n/a | Downrigger, 10 lb mono, stacker releases 20 ft apart across the depth band where fish show on sonar; speed UNVERIFIED | Vertical tube or spoon on fish seen on sonar | Same | S1,S6,S7,S11,S13,S42 | Medium |
| fall | Cooling, then spawning at surface ≤12 °C. **Do not target** where the limit is 0 or the water is closed | Shallow from mid-Sep; reefs 0–33 ft at dusk/night | Wind-swept boulder reefs | Spawning aggregations | Spoons over reefs where legal | Shallow flatline | — | — | S1,S3,S11,S15 | Medium |

### Water-temperature rules (open water)
- **Spring surface < 10 °C (< 50 °F):** unstratified; shallow 0–30 ft; flatline or cast [S11,S43]. Medium.
- **Spring/summer surface 10–15 °C (50–59 °F):** transition; leadcore 15–30 ft; probe deeper [S7,S43]. Medium.
- **Summer surface > 15 °C (> 59 °F):** below the thermocline in 8–12 °C water; downrigger [S7,S8,S11]. High.
- **Fall surface falling to ≤ 12 °C (≤ 54 °F):** spawning; reefs 0–33 ft at dusk/night; check closures [S1,S3,S15]. High.
- **At-depth reading 8–12 °C (46–54 °F):** fish that depth; > 12 °C → deeper; < 8 °C → slightly shallower (usable to 2 °C) [S5,S8,S9]. High.
- **Surface + depth pair:** shared fixed rule; D ≥ 3 °C and depth reading ≤ 12 °C = trout water [S23,S24]. Medium.

### C. Condition adjustments
- Night: shallow [S6].
- Dawn (ice): first-light bite [S39].
- Windward: spawning reefs are wind-swept [S15].
- Aggressive: big lifts, fast troll [S37,S43].
- Finesse: pause [S37].
- Deadstick: dead cisco on a tip-up [S1,S41].
- All other conditions: gen.

---

## 5. Lake Whitefish

### A. Overview
- **Target temperature:** 8–14 °C (46–57 °F) [S2,S49].[27][28] Tolerated range UNVERIFIED.
- **Depth:** they go deep once the surface reaches the mid-60s °F (~18 °C) [S47].[29] In summer they hold at 59–121 ft, below the thermocline [S2,S48].[30][28]
- **Spawning:** Sep–Dec when water drops below 8 °C, in less than 30 ft over hard bottom [S4].[31] S2 gives Oct–Dec at 1–8 °C.[28]
- **Forage:** insect larvae, clams, leeches, small fish [S47].[29]
- **Regulations [S1]:**
  - General: 8.
  - Blackstrap, Iroquois, Little Fishing and Peck: 4.
  - Cold Lake: 10.[13]
  - Peck's Southwest Bay: closed Dec 15–Jan 15.[13]
- **Prairie vs Shield:** both. La Ronge whitefish have been studied (Qadri 1968, via S4).[31]
- **Barotrauma:** ice fishing for whitefish is at 40–80 ft, so treat them as harvest [S1,S44,S45].

### D. Rod and line
The app's UL–L, slow, 2–4 lb mono is not supported for ice fishing. Use a 32–34 in MH ice rod, 10 lb braid and a 6–8 lb fluoro leader [S46].[32] Open water UNVERIFIED. Medium.

### B. Season profiles

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | Post-spawn, deep, ~4 °C | 40–60 ft (70–80 on Simcoe; add 10 if clear); within 2–3 ft of bottom | Flats; where the bottom changes type | Will rise 10 ft to a jigged lure | n/a | n/a | Williams Ice spoon + dead minnow head; jig + white grub; stir up the mud | Silver, Half & Half | S1,S44,S45 | Medium |
| midwinter | Same | Same | Same | Same | n/a | n/a | Same | Same | S44,S45 | Medium |
| lateice | Late-winter shift UNVERIFIED | Same | Same | Same | n/a | n/a | Same | Same | S45 | Low |
| spring | Early summer | Shallow offshore reefs | Rocky points | Feeds on insects; sips at the surface at dusk | Kastmaster/Little Cleo; small jig under a float | n/a | — | — | S47 | Medium |
| summer | Below the thermocline once surface is ≥18 °C | 59–121 | Deep basin | Suspends later in summer; catch-and-release below 30 ft discouraged | n/a | Trolling spoons; speed UNVERIFIED | Small spoon | — | S1,S2,S47 | Low |
| fall | Spawning at <8 °C | <30 | Hard, stony shallows | Returns to rocky shallows | Small spoons | n/a | — | — | S4,S47 | Medium |

### Water-temperature rules (open water)
- **Spring/summer surface < 18 °C (< 64 °F):** may be on shallow reefs and points [S47]. Low.
- **Summer surface ≥ 18 °C (≥ 64 °F):** below the thermocline, 59–121 ft [S2,S47]. Medium.
- **Fall surface < 8 °C (< 46 °F):** spawning shallows < 30 ft, hard bottom [S4]. High.
- **At-depth reading 8–14 °C (46–57 °F):** fish that depth; warmer → deeper [S2]. Medium.
- **Surface + depth pair:** shared fixed rule; summer fish below the thermocline [S23,S24,S48]. Medium.

### C. Condition adjustments
- Dusk: surface feeding [S47].
- Clear: add 10 ft [S44].
- Finesse: on bottom, stir the mud [S45].
- Aggressive: up to 10 ft off bottom [S45].
- All other conditions: gen.

---

## 6. Burbot

### A. Overview
- **Preferred temperature:** 7–18 °C (45–64 °F) [S2].[33] This conflicts with S27, which gives a feeding optimum of 12 °C and says burbot avoid water above 14 °C.[34]
- **Juveniles only:** preferendum 11.4 °C for small and 14.2 °C for large juveniles [S25].
- **Spawning:** Jan–Mar at 1–4 °C [S2],[33] or 0.6–1.7 °C over fine to gravel bottom in 1–10 ft under ice [S26].[35] On Last Mountain Lake, burbot move onto shoals from February and spawn for about six weeks, including all of March [S29].[36]
- **Feeding:** nocturnal [S2]. At first ice they feed on cisco and cisco eggs, suckers, shiners, crayfish and perch [S28].[37]
- **Regulations:** limit 8; Blackstrap 4. A province-wide limit of 4 is proposed for 2027-28.[13] No spawning closure was found [S1].

### D. Rod and line
42 in MH ice rod with 20 lb high-visibility braid [S29].[36] The app's 10–15 lb line is light for 1.5 oz spoons [S28].[38] Open water UNVERIFIED. Medium.

### B. Season profiles

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | Feeding after the cisco spawn; ~4 °C | Deepest holes; deeper than 30 ft = harvest only | Deep holes shared with first-ice walleye | Bites after walleye quit at night | n/a | n/a | 3/4 oz flasher jig or 1.5 oz spoon; or a glow jig + dead cisco strip, pounded on bottom then held still | Glow is king; otherwise pink, orange, chartreuse | S1,S28,S30 | Medium |
| midwinter | Pre-spawn to spawn, 0.6–4 °C | Moving to 1–10 ft shoals (from Feb on Last Mountain Lake) | Shallow bays/shoals, fine to gravel bottom | Nocturnal spawning runs | n/a | n/a | Same | Glow | S2,S26,S29 | Medium |
| lateice | Spawning, about six weeks including March; season closes Mar 31 (south/central) | 1–10 | Same | Concentrated; shallow water improves release survival | n/a | n/a | Same; two rods | Glow | S1,S26,S29 | Medium |
| spring | Skipped: no source found | — | — | — | — | — | — | — | — | Low |
| summer | Cold water; avoids >14 °C (or 7–18 °C) | Below the thermocline; depth UNVERIFIED | UNVERIFIED | Nocturnal | UNVERIFIED | UNVERIFIED | — | — | S2,S27 | Low |
| fall | Skipped: no source found | — | — | — | — | — | — | — | — | Low |

### Water-temperature rules (open water)
- **At-depth reading 7–14 °C (45–57 °F):** fish the bottom at that depth at night; > 18 °C → deeper [S2,S27]. Medium.
- **Summer surface > 14 °C (> 57 °F):** below the thermocline; low priority by day [S27]. Low.
- **Surface + depth pair:** shared fixed rule [S23,S24]. Medium.

### C. Condition adjustments
- Night and dusk: peak [S2,S28]. Midday: low.
- Murky: maximum glow (UNVERIFIED).
- Aggressive: bang the bottom [S30].
- Deadstick: dead bait held still [S30].
- All other conditions: gen.

---

## 7. Splake

### A. Overview
- **Origin:** female lake trout × male brook trout [S53].[39]
- **Preferred temperature:** Maine IF&W's Splake Management Plan (Obrey 2002) puts it "somewhere between those of lake trout and brook trout (about 54°F and 61°F, respectively)", i.e. ~12–16 °C. At Parvin Lake, Colorado, "No splake were caught in areas of the lake where the temperature exceeded 60°F" [S54]. Tolerated range and feeding thresholds UNVERIFIED.
- **Reproduction:** splake were "reported on traditional lake trout spawning shoals during October in Lake Huron," but Maine IF&W (2002) finds "no credible documentation of splake reproduction in the wild." Populations exist only through stocking [S54].[40]
- **In Saskatchewan:** stocked in 19 waters from the Echo Lake hatchery; average 2.2–4.4 lb [S53].[41] Diamond, Jade, Sapphire, Beatty and Mullock are open all year [S1,S53].
- **Regulations:** stocked trout limit 5 combined; some waters 2–3 [S1].[13]
- **Behaviour:** acts like a brook trout (shallow) or a lake trout (deeper), depending on the lake [S51,S52].[42]

### D. Rod and line
For ice, a super-fast rod with 10 lb ice braid and an 8 lb fluoro leader [S50].[43] This fits the app's ML–M, Fast, 6–10 lb. Open water UNVERIFIED. Medium.

### B. Season profiles

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | Under ice | 5 ft near shore to 25–30 ft at the point tip | Weedy flats with sunken timber next to a rock breakline; inflows | Roams; move every 15–45 min | n/a | n/a | 1/4 and 2/5 oz Little Cleo, size 30–40 Williams Wabler: rip, then thump. Dead-bait tip-up shallow | Metallic; orange; firetiger | S1,S50,S51,S52,S58 | Medium |
| midwinter | Same | Same | Same | Same | n/a | n/a | Same | Same | S50,S51,S52 | Medium |
| lateice | Same | Same | Same | Same | n/a | n/a | Same | Same | S50,S51 | Medium |
| spring | Skipped: open all year on listed waters, but pattern UNVERIFIED | — | — | — | — | — | — | — | S1 | Low |
| summer | Moves deeper when surface is >16 °C | UNVERIFIED | UNVERIFIED | UNVERIFIED | UNVERIFIED | UNVERIFIED | — | — | S54 | Low |
| fall | Visits spawning shoals in October | Shallow | Rocky shoals | Spawning behaviour without reproduction | UNVERIFIED | UNVERIFIED | — | — | S54 | Low |

### Water-temperature rules (open water)
- **Surface 12–16 °C (54–61 °F):** comfortable at shallow to mid depths [S54]. Low.
- **At-depth reading 12–16 °C (54–61 °F):** fish that depth; surface > 16 °C → go deeper [S54]. Low.
- **Surface + depth pair:** shared fixed rule [S23,S24]. Medium.

### C. Condition adjustments
- Aggressive: rip [S50].[43]
- Finesse: thump [S50].
- Deadstick: dead-bait tip-up [S1,S50].
- All other conditions: gen.

---

## 8. Machine-readable block

```json
[
{"species":"Sauger",
"overview":{"temp_target_c":"20-24 (68-75F) [S2]; 18.6-19.2 Tennessee [S34]","temp_tolerated_c":"UNVERIFIED","feeding_thresholds_c":"UNVERIFIED","spawn_temp_c":"6-12 [S2]; 3.9-6.1 [S31,S33]","spawn":"May-Jun, night, sand-boulder 2-12 ft, after walleye","forage":"fish, invertebrates [S31]; SK UNVERIFIED","sk_regs":"walleye limit 4 incl. sauger, 1 >21.7 in; Tobin 3, 1 >33.9 in, none 21.7-33.9, barbless, closed Apr1-May14; L. of Prairies 4 none >17.7 in, barbless, opens May 9; Athapapuskow 4 none >21.7 in, barbless","prairie_vs_shield":"turbid prairie; rare in clear Shield water [S33]","ice_temp_notes":"rivers ~0 C throughout [S56,S57]; slow pools >6 ft [S35]","sources":["S1","S2","S31","S33","S34","S35","S56"]},
"seasonal_cycle":[
{"stage":"ice-out/spawn","months":"Apr-Jun","water_temp_c":"3.9-12","location":"rivers, gravel shoals, night","feeding":"moderate","best_method":"jig","sources":["S2","S31","S33"],"confidence":"Medium"},
{"stage":"post-spawn","months":"Jun","water_temp_c":"UNVERIFIED","location":"deeper than nearby walleye","feeding":"high","best_method":"jig","sources":["S32"],"confidence":"Medium"},
{"stage":"summer","months":"Jul-Aug","water_temp_c":"20-24","location":"deeper/darker/swifter","feeding":"high in low light","best_method":"jig","sources":["S2","S32"],"confidence":"Medium"},
{"stage":"fall","months":"Sep-Oct","water_temp_c":"UNVERIFIED","location":"UNVERIFIED","feeding":"UNVERIFIED","best_method":"UNVERIFIED","sources":[],"confidence":"Low"},
{"stage":"ice","months":"Nov-Mar","water_temp_c":"0-4 lakes; ~0 rivers","location":"deep holes, river pools","feeding":"low-moderate","best_method":"jig","sources":["S35","S56"],"confidence":"Low"}],
"water_temp_rules":[
{"season":"spring","reading":"surface","if_temp_c":"3.9-6.1","if_temp_f":"39-43","then":"spawn window: night, gravel/rubble 2-12 ft, only if open","sources":["S31","S33"],"confidence":"Medium"},
{"season":"spring","reading":"surface","if_temp_c":"6-12","if_temp_f":"43-54","then":"spawn/post-spawn; deeper than walleye","sources":["S2","S32"],"confidence":"Medium"},
{"season":"summer","reading":"surface","if_temp_c":"20-24","if_temp_f":"68-75","then":"in target; structure deeper than walleye; shallower dark days","sources":["S2","S32"],"confidence":"Medium"},
{"season":"all_open","reading":"at_depth","if_temp_c":"20-24","if_temp_f":"68-75","then":"fish that depth; warmer deeper; colder shallower","sources":["S2"],"confidence":"Low"},
{"season":"all_open","reading":"surface_and_depth","if_temp_c":"D>=3|1-3|<1|<0","if_temp_f":"D>=5.4|1.8-5.4|<1.8|<0","then":"shared fixed rule; sauger favour mixed (D<1) water","sources":["S23","S24","S31"],"confidence":"Medium"}],
"rod":{"power":"ML-M (UNVERIFIED)","action":"F-XF (UNVERIFIED)","length_ft":"UNVERIFIED","line":"6-10 lb fluoro (UNVERIFIED)","setup":"spinning","ice_setup":"UNVERIFIED","trolling_setup":"UNVERIFIED","sources":[],"confidence":"Low"},
"seasons":{
"earlyice":{"stage":"first ice; lakes 0/~4 C, rivers ~0 C","water_temp_c":"0-4","depth_ft":"deeper than walleye on same structure; river pools >6","structure":"deep holes","bathymetry":"channel bends","bottom":"UNVERIFIED","behaviour":"light-sensitive; low-light/dark-day feeder","casting":"n/a","trolling":"n/a","jigging_ice":"bare jig + dead minnow near bottom; size UNVERIFIED","colour_notes":"orange, chartreuse","sources":["S32","S35","S36","S56"],"confidence":"Low"},
"midwinter":{"same_as":"earlyice","stage":"same as earlyice","sources":["S32","S35"],"confidence":"Low"},
"lateice":{"same_as":"earlyice","stage":"pre-spawn UNVERIFIED; check Mar 1 spawning closures","depth_ft":"UNVERIFIED","sources":["S1"],"confidence":"Low"},
"spring":{"stage":"spawn 3.9-12 C then post-spawn; closed before May 5/15/25 (Tobin to May 14)","water_temp_c":"3.9-12","depth_ft":"spawn 2-12 night; post-spawn deeper than walleye","structure":"gravel/rubble shoals, tailwaters","bathymetry":"shoals near deep water","bottom":"sand-boulder","behaviour":"spawns after walleye","casting":"small jig on bottom; size UNVERIFIED","trolling":"UNVERIFIED","jigging_ice":"jig + dead minnow or plastic","colour_notes":"orange, chartreuse","sources":["S1","S2","S31","S32","S33","S36"],"confidence":"Medium"},
"summer":{"stage":"target 20-24 C; often mixed","water_temp_c":"20-24","depth_ft":"rarely <8; humps dawn/dusk in clear bright water; shallower dark/windy days","structure":"structure near deep water","bathymetry":"current seams","bottom":"UNVERIFIED","behaviour":"deeper, darker, swifter than walleye","casting":"jig","trolling":"UNVERIFIED","jigging_ice":"jig","colour_notes":"orange, chartreuse","sources":["S2","S32","S36"],"confidence":"Medium"},
"fall":{"skipped":"no SK/prairie source; only South Dakota river migrations [S33]","confidence":"Low"}},
"adjustments":{"aggressive":"gen","standard":"gen","finesse":"gen","deadstick":"gen","falling_fast":"gen","falling":"gen","stable":"gen","rising":"gen","rising_fast":"gen","dawn":"shallow structure in clear water [S32]","dusk":"shallow structure in clear water [S32]","night":"gen","midday":"deeper; turbid water feeds all day [S31]","bright":"deeper [S32]","overcast":"shallower [S32]","calm":"gen","moderate":"gen","strong":"wind/snow shallower [S32]","windward":"gen","sheltered":"gen","clear":"deeper [S32]","stained":"gen","murky":"longer active period [S34]"}},
{"species":"Lake Trout",
"overview":{"temp_target_c":"8-12 (46-54F) [S8]; preferendum 10.8-12.7 [S9]; ~10 [S3]","temp_tolerated_c":"2-18 used [S5]; night 19-20 [S6]; leaves littoral >15 surface [S7]; DO >4-6 mg/L [S8]","feeding_thresholds_c":"UNVERIFIED","spawn_temp_c":"8.9-13.9 [S3]; surface <=12 [S15]","spawn":"Aug-Nov, boulder/rubble 3-39 ft; dusk/night wind-swept reefs 0-33 ft","forage":"cisco, whitefish, smelt, suckers [S41]; SK UNVERIFIED","sk_regs":"3 (1 >25.6 in); CR1 2 (1 >25.6), CR2 2 (none >25.6), CR3 1 <=25.6; La Ronge CR1 barbless; Reindeer, Wollaston CR1; Athapapuskow 1 none >25.6 barbless; Cold Lake 1 (25.6-27.6 in), 0 Sep15-Nov15; East Trout, Little Bear 2, 0 Sep10-Nov10; Whiteswan 1, Whelan Bay closed Sep10-Nov10","prairie_vs_shield":"Shield; 70 Shield + 10 non-Shield lakes, ~2% of Shield lakes [S12]; big windswept lakes weak thermocline [S14]","ice_temp_notes":"prefers 0-2 C; tracks 2 C isotherm [S10]","sources":["S1","S3","S5","S6","S7","S8","S9","S10","S12","S14","S15"]},
"seasonal_cycle":[
{"stage":"ice-out to late June","months":"May-Jun","water_temp_c":"<10","location":"all depths","feeding":"high","best_method":"flatline/cast","sources":["S11","S43"],"confidence":"Medium"},
{"stage":"stratification","months":"Jul-Aug","water_temp_c":"8-12 at depth","location":"below 10 C isotherm","feeding":"moderate","best_method":"downrigger","sources":["S11","S42"],"confidence":"Medium"},
{"stage":"cooling/spawn","months":"Sep-Oct","water_temp_c":"surface <=12","location":"shallow reefs; check closures","feeding":"spawning","best_method":"shallow troll/cast where legal","sources":["S1","S11","S15"],"confidence":"Medium"},
{"stage":"ice","months":"Nov-Mar","water_temp_c":"0-2 preferred","location":"2 C isotherm; 15-25 ft below ice","feeding":"high","best_method":"jig","sources":["S10","S37"],"confidence":"High"}],
"water_temp_rules":[
{"season":"spring","reading":"surface","if_temp_c":"<10","if_temp_f":"<50","then":"unstratified; shallow 0-30 ft; flatline/cast","sources":["S11","S43"],"confidence":"Medium"},
{"season":"spring/summer","reading":"surface","if_temp_c":"10-15","if_temp_f":"50-59","then":"transition; leadcore 15-30 ft; probe deeper","sources":["S7","S43"],"confidence":"Medium"},
{"season":"summer","reading":"surface","if_temp_c":">15","if_temp_f":">59","then":"below thermocline in 8-12 C; downrigger","sources":["S7","S8","S11"],"confidence":"High"},
{"season":"fall","reading":"surface","if_temp_c":"falling to <=12","if_temp_f":"<=54","then":"spawning; reefs 0-33 ft dusk/night; check closures","sources":["S1","S3","S15"],"confidence":"High"},
{"season":"all_open","reading":"at_depth","if_temp_c":"8-12","if_temp_f":"46-54","then":"fish that depth; >12 deeper; <8 slightly shallower (usable to 2 C)","sources":["S5","S8","S9"],"confidence":"High"},
{"season":"all_open","reading":"surface_and_depth","if_temp_c":"D>=3|1-3|<1|<0","if_temp_f":"D>=5.4|1.8-5.4|<1.8|<0","then":"shared fixed rule; D>=3 and depth <=12 C = trout water","sources":["S23","S24"],"confidence":"Medium"}],
"rod":{"power":"M-MH","action":"Fast","length_ft":"UNVERIFIED","line":"10-15 lb braid/mono","setup":"spinning or baitcaster","ice_setup":"10-14 lb line [S41]","trolling_setup":"fibreglass downrigger rod, 10 lb mono [S42]","sources":["S41","S42"],"confidence":"Medium"},
"seasons":{
"earlyice":{"stage":"first ice; 0/closed to Nov 10 (East Trout, Little Bear, Whelan Bay), Nov 15 (Cold Lake)","water_temp_c":"0-4","depth_ft":"20-60 water (to ~100); fish 15-25 below ice","structure":"rocky points, deep reefs, saddles","bathymetry":"basin flats under suspended forage","bottom":"rock; mud flats for bottom feeders","behaviour":"cruising, suspended; 9/10 hits on the fall","casting":"n/a","trolling":"n/a","jigging_ice":"3-4 in tube 1/4-3/8 oz, lift 3 ft; pause 5-10 ft under ice; 3/4-1 oz pounded on bottom; tip-up dead cisco/smelt","colour_notes":"white/silver; dark works","sources":["S1","S37","S38","S40","S41"],"confidence":"Medium"},
"midwinter":{"same_as":"earlyice","stage":"prefers 0-2 C, tracks 2 C isotherm","water_temp_c":"0-2","depth_ft":"upper water column; start 50 ft water","behaviour":"first-light bite","sources":["S10","S39","S41"],"confidence":"High"},
"lateice":{"same_as":"earlyice","stage":"shift UNVERIFIED; north closes Apr 15","depth_ft":"2 C isotherm logic","sources":["S1","S10"],"confidence":"Medium"},
"spring":{"stage":"post ice-out, unstratified; open May 15 central / May 25 north","water_temp_c":"<10-15","depth_ft":"all depths; flatline 0-15, leadcore 15-30","structure":"shorelines, shoals","bathymetry":"shoals","bottom":"rock","behaviour":"feeds high until stratification","casting":"spoons","trolling":{"speed_mph":"3-4 (4.8-6.4 km/h) US source","lures":"spoons, Len Thompson Yellow & Red","running_depth_ft":"0-30","rig":"flatline/leadcore"},"jigging_ice":"tube","colour_notes":"Len Thompson Yellow & Red","sources":["S1","S11","S42","S43"],"confidence":"Medium"},
"summer":{"stage":"below 10 C isotherm/thermocline","water_temp_c":"8-12 at depth","depth_ft":"below 15-33 ft thermocline to >=118; shallow at night","structure":"basin edges, deep structure","bathymetry":"deep basins","bottom":"UNVERIFIED","behaviour":"compressed; C&R >30 ft discouraged","casting":"n/a","trolling":{"speed_mph":"UNVERIFIED","lures":"Pixie, Syclops, Len Thompson","running_depth_ft":"marked band e.g. 40-80","rig":"downrigger + stackers 20 ft apart, fibreglass rod, 10 lb mono"},"jigging_ice":"vertical tube/spoon on marks","colour_notes":"same","sources":["S1","S6","S7","S11","S13","S42"],"confidence":"Medium"},
"fall":{"stage":"cooling; spawn at surface <=12 C; DO NOT TARGET where 0/closed Sep 10/15-Nov 10/15","water_temp_c":"<=12 surface","depth_ft":"shallow from mid-Sep; reefs 0-33 dusk/night","structure":"wind-swept reefs","bathymetry":"reefs","bottom":"boulder/rubble","behaviour":"spawning aggregations","casting":"spoons over reefs where legal","trolling":{"speed_mph":"UNVERIFIED","lures":"spoons","running_depth_ft":"shallow","rig":"flatline"},"jigging_ice":"n/a","colour_notes":"","sources":["S1","S3","S11","S15"],"confidence":"Medium"}},
"adjustments":{"aggressive":"big lifts, fast troll [S37,S43]","standard":"gen","finesse":"pause [S37]","deadstick":"dead cisco tip-up [S1,S41]","falling_fast":"gen","falling":"gen","stable":"gen","rising":"gen","rising_fast":"gen","dawn":"first-light ice bite [S39]","dusk":"gen","night":"shallow into warm water [S6]","midday":"gen","bright":"gen","overcast":"gen","calm":"gen","moderate":"gen","strong":"gen","windward":"spawning reefs wind-swept [S15]","sheltered":"gen","clear":"gen","stained":"gen","murky":"gen"}},
{"species":"Lake Whitefish",
"overview":{"temp_target_c":"8-14 (46-57F) [S2,S49]","temp_tolerated_c":"UNVERIFIED","feeding_thresholds_c":"goes deep at surface ~18 (mid-60s F) [S47]","spawn_temp_c":"<8 [S4]; 1-8 [S2]","spawn":"Sep-Dec, <30 ft, hard/stony","forage":"insect larvae, clams, leeches, small fish [S47]","sk_regs":"8; 4 Blackstrap, Iroquois, Little Fishing, Peck; Peck SW Bay closed Dec15-Jan15; Cold Lake 10","prairie_vs_shield":"both; La Ronge studied (Qadri 1968 via S4)","ice_temp_notes":"deep ~4 C zone; 40-80 ft = harvest","sources":["S1","S2","S4","S47","S49"]},
"seasonal_cycle":[
{"stage":"early summer","months":"Jun","water_temp_c":"<18 surface","location":"shallow offshore reefs, points","feeding":"high","best_method":"cast small spoons","sources":["S47"],"confidence":"Medium"},
{"stage":"summer","months":"Jul-Aug","water_temp_c":">=18 surface","location":"below thermocline 59-121 ft","feeding":"moderate","best_method":"troll spoons","sources":["S2","S47","S48"],"confidence":"Low"},
{"stage":"fall spawn","months":"Sep-Oct","water_temp_c":"<8","location":"<30 ft hard bottom","feeding":"spawning","best_method":"cast","sources":["S4"],"confidence":"Medium"},
{"stage":"ice","months":"Nov-Mar","water_temp_c":"~4 bottom","location":"40-80 ft near bottom","feeding":"moderate","best_method":"jig","sources":["S44","S45"],"confidence":"Medium"}],
"water_temp_rules":[
{"season":"spring/summer","reading":"surface","if_temp_c":"<18","if_temp_f":"<64","then":"may be on shallow reefs/points","sources":["S47"],"confidence":"Low"},
{"season":"summer","reading":"surface","if_temp_c":">=18","if_temp_f":">=64","then":"below thermocline, 59-121 ft","sources":["S2","S47"],"confidence":"Medium"},
{"season":"fall","reading":"surface","if_temp_c":"<8","if_temp_f":"<46","then":"spawning shallows <30 ft, hard bottom","sources":["S4"],"confidence":"High"},
{"season":"all_open","reading":"at_depth","if_temp_c":"8-14","if_temp_f":"46-57","then":"fish that depth; warmer deeper","sources":["S2"],"confidence":"Medium"},
{"season":"all_open","reading":"surface_and_depth","if_temp_c":"D>=3|1-3|<1|<0","if_temp_f":"D>=5.4|1.8-5.4|<1.8|<0","then":"shared fixed rule; summer fish below thermocline","sources":["S23","S24","S48"],"confidence":"Medium"}],
"rod":{"power":"MH ice (app UL-L not supported)","action":"UNVERIFIED","length_ft":"2.7-2.8 (32-34 in) ice","line":"10 lb braid + 6-8 lb fluoro","setup":"open water UNVERIFIED","ice_setup":"32-34 in MH, 10 lb braid, 6-8 lb fluoro [S46]","trolling_setup":"UNVERIFIED","sources":["S46"],"confidence":"Medium"},
"seasons":{
"earlyice":{"stage":"post-spawn, deep","water_temp_c":"~4","depth_ft":"40-60 (70-80 Simcoe; +10 clear); within 2-3 of bottom","structure":"flats","bathymetry":"bottom transitions","bottom":"clay-mud, gravel-marl","behaviour":"rises 10 ft to jigged lure","casting":"n/a","trolling":"n/a","jigging_ice":"Williams Ice spoon + dead minnow head; nose-heavy jig + 2 in white grub; stir mud","colour_notes":"silver, Half & Half","sources":["S1","S44","S45"],"confidence":"Medium"},
"midwinter":{"same_as":"earlyice","stage":"same","sources":["S44","S45"],"confidence":"Medium"},
"lateice":{"same_as":"earlyice","stage":"shift UNVERIFIED","sources":["S45"],"confidence":"Low"},
"spring":{"stage":"early summer","water_temp_c":"<18 surface","depth_ft":"shallow offshore reefs","structure":"rocky points","bathymetry":"reefs","bottom":"rock","behaviour":"insect feeding; dusk sipping","casting":"Kastmaster/Little Cleo; small jig under float","trolling":"n/a","jigging_ice":"n/a","colour_notes":"","sources":["S47"],"confidence":"Medium"},
"summer":{"stage":"below thermocline at surface >=18","water_temp_c":"8-14 at depth","depth_ft":"59-121","structure":"deep basin","bathymetry":"basin","bottom":"UNVERIFIED","behaviour":"suspends later; C&R >30 ft discouraged","casting":"n/a","trolling":{"speed_mph":"UNVERIFIED","lures":"trolling spoons","running_depth_ft":"suspended fish","rig":"UNVERIFIED"},"jigging_ice":"small spoon","colour_notes":"","sources":["S1","S2","S47"],"confidence":"Low"},
"fall":{"stage":"spawn <8 C","water_temp_c":"<8","depth_ft":"<30","structure":"rocky shallows","bathymetry":"shoals","bottom":"hard/stony","behaviour":"returns to rocky shallows","casting":"small spoons","trolling":"n/a","jigging_ice":"n/a","colour_notes":"","sources":["S4","S47"],"confidence":"Medium"}},
"adjustments":{"aggressive":"up to 10 ft off bottom [S45]","standard":"gen","finesse":"bottom, stir mud [S45]","deadstick":"gen","falling_fast":"gen","falling":"gen","stable":"gen","rising":"gen","rising_fast":"gen","dawn":"gen","dusk":"surface feeding [S47]","night":"gen","midday":"gen","bright":"gen","overcast":"gen","calm":"gen","moderate":"gen","strong":"gen","windward":"gen","sheltered":"gen","clear":"+10 ft [S44]","stained":"gen","murky":"gen"}},
{"species":"Burbot",
"overview":{"temp_target_c":"7-18 (45-64F) [S2]; feeding optimum 12, avoids >14 [S27] (conflict)","temp_tolerated_c":"UNVERIFIED","feeding_thresholds_c":"juvenile preferendum 11.4 small/14.2 large [S25]","spawn_temp_c":"1-4 [S2]; 0.6-1.7 [S26]","spawn":"Jan-Mar under ice, 1-10 ft shoals; Last Mountain Lake shoals from Feb, ~6 wk incl. March [S29]","forage":"cisco + eggs, suckers, shiners, crayfish, perch [S28]","sk_regs":"8; Blackstrap 4; province-wide 4 proposed 2027-28; no spawning closure found","prairie_vs_shield":"both (Last Mountain Lake prairie)","ice_temp_notes":"deep ~4 C first ice; spawns shallow","sources":["S1","S2","S25","S26","S27","S28","S29"]},
"seasonal_cycle":[
{"stage":"first ice","months":"Nov-Dec","water_temp_c":"~4 bottom","location":"deepest holes","feeding":"high at night","best_method":"jig","sources":["S28"],"confidence":"Medium"},
{"stage":"spawn","months":"Feb-Mar","water_temp_c":"0.6-4","location":"1-10 ft shoals","feeding":"moderate","best_method":"jig","sources":["S26","S29"],"confidence":"Medium"},
{"stage":"summer","months":"Jul-Aug","water_temp_c":"7-18 / <14","location":"cold deep water","feeding":"night","best_method":"UNVERIFIED","sources":["S2","S27"],"confidence":"Low"},
{"stage":"spring/fall","months":"Apr-Jun, Sep-Oct","water_temp_c":"UNVERIFIED","location":"UNVERIFIED","feeding":"UNVERIFIED","best_method":"UNVERIFIED","sources":[],"confidence":"Low"}],
"water_temp_rules":[
{"season":"all_open","reading":"at_depth","if_temp_c":"7-14","if_temp_f":"45-57","then":"fish bottom at that depth at night; >18 deeper","sources":["S2","S27"],"confidence":"Medium"},
{"season":"summer","reading":"surface","if_temp_c":">14","if_temp_f":">57","then":"below thermocline; low priority by day","sources":["S27"],"confidence":"Low"},
{"season":"all_open","reading":"surface_and_depth","if_temp_c":"D>=3|1-3|<1|<0","if_temp_f":"D>=5.4|1.8-5.4|<1.8|<0","then":"shared fixed rule","sources":["S23","S24"],"confidence":"Medium"}],
"rod":{"power":"MH ice","action":"UNVERIFIED","length_ft":"3.5 (42 in) ice","line":"20 lb hi-vis braid (app 10-15 lb light)","setup":"open water UNVERIFIED","ice_setup":"42 in MH, 20 lb braid [S29]","trolling_setup":"not typical","sources":["S28","S29"],"confidence":"Medium"},
"seasons":{
"earlyice":{"stage":"post cisco-spawn feeding","water_temp_c":"~4 bottom","depth_ft":"deepest holes; >30 = harvest only","structure":"deep holes with first-ice walleye","bathymetry":"basins","bottom":"UNVERIFIED","behaviour":"bites after walleye quit at night","casting":"n/a","trolling":"n/a","jigging_ice":"3/4 oz flasher jig or 1.5 oz spoon; 1-1.5 oz glow jig + dead cisco/sucker strip, pound bottom, lift 1 ft, hold","colour_notes":"glow; else pink, orange, chartreuse","sources":["S1","S28","S30"],"confidence":"Medium"},
"midwinter":{"same_as":"earlyice","stage":"pre-spawn to spawn 0.6-4 C","water_temp_c":"0.6-4","depth_ft":"moving to 1-10 ft shoals (Feb, Last Mountain)","structure":"shallow bays/shoals","bottom":"fine-gravel","behaviour":"nocturnal spawning runs","colour_notes":"glow","sources":["S2","S26","S29"],"confidence":"Medium"},
"lateice":{"same_as":"midwinter","stage":"spawn ~6 wk incl. March; closes Mar 31 south/central","depth_ft":"1-10","behaviour":"concentrated; shallow = better release survival","jigging_ice":"same; two rods","sources":["S1","S26","S29"],"confidence":"Medium"},
"spring":{"skipped":"no source found for post-ice-out burbot","confidence":"Low"},
"summer":{"stage":"cold water; avoids >14 C (or 7-18)","water_temp_c":"7-14","depth_ft":"below thermocline, UNVERIFIED","structure":"UNVERIFIED","bathymetry":"UNVERIFIED","bottom":"UNVERIFIED","behaviour":"nocturnal","casting":"UNVERIFIED","trolling":"UNVERIFIED","jigging_ice":"n/a","colour_notes":"","sources":["S2","S27"],"confidence":"Low"},
"fall":{"skipped":"no source found for fall burbot","confidence":"Low"}},
"adjustments":{"aggressive":"bang bottom [S30]","standard":"gen","finesse":"gen","deadstick":"dead bait held still [S30]","falling_fast":"gen","falling":"gen","stable":"gen","rising":"gen","rising_fast":"gen","dawn":"gen","dusk":"peak begins [S28]","night":"peak [S2,S28]","midday":"low","bright":"gen","overcast":"gen","calm":"gen","moderate":"gen","strong":"gen","windward":"gen","sheltered":"gen","clear":"gen","stained":"gen","murky":"max glow (UNVERIFIED)"}},
{"species":"Splake",
"overview":{"temp_target_c":"~12-16 (54-61F), between lake and brook trout [S54]","temp_tolerated_c":"UNVERIFIED","feeding_thresholds_c":"UNVERIFIED","spawn_temp_c":"n/a","spawn":"visits shoals Oct; no documented natural reproduction; stocking only [S54]","forage":"UNVERIFIED","sk_regs":"stocked trout 5 combined, some waters 2-3; Diamond, Jade, Sapphire, Beatty, Mullock open all year [S1]","prairie_vs_shield":"19 SK waters, Echo Lake hatchery, avg 2.2-4.4 lb [S53]","ice_temp_notes":"gen","sources":["S1","S53","S54"]},
"seasonal_cycle":[
{"stage":"ice","months":"Nov-Mar","water_temp_c":"0-4","location":"shallow flats by 25-30 ft breaklines","feeding":"active","best_method":"jig + tip-up","sources":["S50","S51"],"confidence":"Medium"},
{"stage":"open water","months":"Apr-Oct","water_temp_c":"12-16 preferred","location":"UNVERIFIED","feeding":"UNVERIFIED","best_method":"UNVERIFIED","sources":["S54"],"confidence":"Low"}],
"water_temp_rules":[
{"season":"all_open","reading":"surface","if_temp_c":"12-16","if_temp_f":"54-61","then":"comfortable shallow-mid depths","sources":["S54"],"confidence":"Low"},
{"season":"all_open","reading":"at_depth","if_temp_c":"12-16","if_temp_f":"54-61","then":"fish that depth; surface >16 go deeper","sources":["S54"],"confidence":"Low"},
{"season":"all_open","reading":"surface_and_depth","if_temp_c":"D>=3|1-3|<1|<0","if_temp_f":"D>=5.4|1.8-5.4|<1.8|<0","then":"shared fixed rule","sources":["S23","S24"],"confidence":"Medium"}],
"rod":{"power":"ML-M","action":"super-fast (ice)","length_ft":"UNVERIFIED","line":"10 lb ice braid + 8 lb fluoro","setup":"spinning","ice_setup":"super-fast rod, 10 lb braid, 8 lb fluoro [S50]","trolling_setup":"UNVERIFIED","sources":["S50"],"confidence":"Medium"},
"seasons":{
"earlyice":{"stage":"under ice","water_temp_c":"0-4","depth_ft":"5 near shore to 25-30 at point tip","structure":"weedy/reedy flats, sunken timber, inflows","bathymetry":"rock breakline/boulder ledge, finger points","bottom":"rock + weeds","behaviour":"roams; move every 15-45 min","casting":"n/a","trolling":"n/a","jigging_ice":"1/4 & 2/5 oz Little Cleo, size 30-40 Williams Wabler; rip then thump; dead-bait tip-up shallow","colour_notes":"metallic gold/silver/copper/blue-silver; orange; firetiger","sources":["S1","S50","S51","S52","S58"],"confidence":"Medium"},
"midwinter":{"same_as":"earlyice","stage":"same","sources":["S50","S51","S52"],"confidence":"Medium"},
"lateice":{"same_as":"earlyice","stage":"same","sources":["S50","S51"],"confidence":"Medium"},
"spring":{"skipped":"open all year on listed waters but pattern UNVERIFIED [S1]","confidence":"Low"},
"summer":{"stage":"deeper when surface >16 C","water_temp_c":"12-16 target","depth_ft":"UNVERIFIED","structure":"UNVERIFIED","bathymetry":"UNVERIFIED","bottom":"UNVERIFIED","behaviour":"UNVERIFIED","casting":"UNVERIFIED","trolling":"UNVERIFIED","jigging_ice":"n/a","colour_notes":"","sources":["S54"],"confidence":"Low"},
"fall":{"stage":"visits spawning shoals Oct","water_temp_c":"UNVERIFIED","depth_ft":"shallow, UNVERIFIED","structure":"rocky shoals","bathymetry":"shoals","bottom":"rock","behaviour":"spawning behaviour without reproduction","casting":"UNVERIFIED","trolling":"UNVERIFIED","jigging_ice":"n/a","colour_notes":"","sources":["S54"],"confidence":"Low"}},
"adjustments":{"aggressive":"rip [S50]","standard":"gen","finesse":"thump [S50]","deadstick":"dead-bait tip-up [S1,S50]","falling_fast":"gen","falling":"gen","stable":"gen","rising":"gen","rising_fast":"gen","dawn":"gen","dusk":"gen","night":"gen","midday":"gen","bright":"gen","overcast":"gen","calm":"gen","moderate":"gen","strong":"gen","windward":"gen","sheltered":"gen","clear":"gen","stained":"gen","murky":"gen"}}
]
```

> Notes for the developer:
> - `"gen"` = use the batch 1 shared rule. `"same_as"` = inherit every field from the named season, then apply the fields listed.
> - In each surface_and_depth rule, `D>=3|1-3|<1|<0` lists the four bands of the shared fixed rule in section 2 (layered / weak / mixed / inverse). Apply the same rule to batch 1 species, replacing the old 0.15 °C/ft threshold.
> - The `trolling` field is an object where a method is described and a plain string ("n/a", "UNVERIFIED") otherwise.

---

## 9. Gaps and questions for the app owner
1. **Thermocline depths in Shield lakes:** still UNVERIFIED. Possible sources: Rawson 1961, Saskatchewan Fisheries Lab surveys, the S12 model, and the Atlas of Alberta Lakes. Do your probe logs show a sharp layer?
2. **The 3 °C trigger:** a reasoned margin, not a published value. Validate it against your downrigger probes.
3. **Sauger:** there is no Saskatchewan source for tactics or rods. Which waters do you fish?
4. **Open-water burbot and splake:** these rows are skipped or UNVERIFIED.
5. **Whitefish rod profiles:** should open water and ice have separate rod profiles?
6. **Source conflicts:**
   - Burbot: 7–18 °C [S2] vs avoids >14 °C [S27].
   - Sauger spawning: 6–12 °C [S2] vs 3.9–6.1 °C [S31,S33].
   - Sauger target: 20–24 °C [S2] vs 18.6–19.2 °C [S34].
7. **Lake trout closures:** geofence the closure waters and suppress lake trout coaching there Sep 10/15–Nov 10/15 [S1].
8. **US sources:** S34, S35 and S43 are flagged wherever they are used.

---

## Reference links (numbered marks used above)

1. Freshwater Fisheries Society of BC, burbot — https://www.gofishbc.com/news/education/burbot-bc-freshwater-cod/
2. Wisconsin DNR, lake trout release — https://dnr.wisconsin.gov/topic/Fishing/lakesuperior/LakeTroutRelease.html
3. Hooked Magazine, "Putting the pressure on fish" — https://www.hookedmagazine.ca/putting-the-pressure-on-fish/
4. CJFAS 2023, ice-angling impairment — https://cdnsciencepub.com/doi/10.1139/cjfas-2023-0037
5. A Primer on Winter Ice and Fish (AFS Fisheries) — https://www.researchgate.net/publication/254305265_A_Primer_on_Winter_Ice_and_Fish_What_Fisheries_Biologists_Should_Know_about_Winter_Ice_Processes_and_Stream-Dwelling_Fish
6. PNAS 2026, sub-ice lake trout — https://www.pnas.org/doi/10.1073/pnas.2600502123
7. Rawson 1961, Lac la Ronge lake trout (via ADF&G) — https://www.adfg.alaska.gov/fedaidpdfs/afrbIL.111.pdf
8. Littlefair et al. 2021, Molecular Ecology — https://onlinelibrary.wiley.com/doi/10.1111/mec.15623
9. Alberta EIA surface water volume (Cold Lake) — https://open.alberta.ca/dataset/8a060768-ed57-47d4-aea3-0fb8577b646e/resource/a14a39a2-583c-4c6b-8485-f933293ba5cd/download/vol2-sec8-surfacewater.pdf
10. Outdoor Canada, climate change — https://www.outdoorcanada.ca/why-we-need-to-stop-debating-climate-change/
11. FishBase glossary, thermocline — https://fishbase.se/glossary/Glossary.php?q=thermocline
12. Wilson et al. 2020, lake mixed depth — https://www.researchgate.net/publication/336237548_Wide-spread_inconsistency_in_estimation_of_lake_mixed_depth_impacts_interpretation_of_limnological_processes
13. Saskatchewan 2026-27 Anglers Guide (PDF) — https://pubsaskdev.blob.core.windows.net/pubsask-prod/153858/2026-27_Anglers_Guide.pdf
14. Ontario Freshwater Fishes, sauger — https://www.ontariofishes.ca/fish_detail.php?FID=154
15. USFWS ecological risk screening summary, sauger (2025) — https://www.fws.gov/sites/default/files/documents/2026-01/ecological-risk-screening-summary-sauger-aug-2025.pdf
16. Michigan NFI, sauger — https://mnfi.anr.msu.edu/species/description/11411/Sander-canadensis
17. Michigan NFI, sauger abstract (PDF) — https://mnfi.anr.msu.edu/abstracts/zoology/Sander_canadensis.pdf
18. Ontario Out of Doors, identifying sauger — https://oodmag.com/identifying-sauger/
19. Lakehead University thesis — https://knowledgecommons.lakeheadu.ca/server/api/core/bitstreams/bfa7e0f0-ed3f-4a0a-82c6-3c0cd73f0e36/content
20. The Lake Trout of Lac la Ronge, Saskatchewan — https://www.researchgate.net/publication/237177119_The_Lake_Trout_of_Lac_la_Ronge_Saskatchewan
21. bioRxiv preprint (lake trout littoral use) — https://www.biorxiv.org/content/10.1101/2020.04.21.042820v1.full
22. DFO, lake trout profile — https://www.dfo-mpo.gc.ca/species-especes/profiles-profils/lake-trout-touladi-eng.html
23. Alberta EIA fish appendix — https://open.alberta.ca/dataset/9625726c-66b5-4673-954a-8e96b67b6637/resource/7563076a-8721-4db2-a055-11daf8332791/download/volume-4-appendices-part-1.pdf
24. FECPL / Carleton thesis 2013 — http://www.fecpl.ca/wp-content/uploads/2013/06/content.pdf
25. DFO Technical Report 2778 — https://publications.gc.ca/collections/collection_2012/mpo-dfo/Fs97-6-2778-eng.pdf
26. Outdoor Canada, trolling tips for walleye, pike and trout — https://www.outdoorcanada.ca/trolling-tips-for-walleye-pike-and-trout/
27. COSEWIC 2008, lake whitefish special report — https://cosewic.ca/images/cosewic/pdf/Lake_Whitefish_Special_Report_2008_e.pdf
28. Ontario Freshwater Fishes, lake whitefish — https://www.ontariofishes.ca/fish_detail.php?FID=93
29. In-Fisherman, Where and How to Catch Whitefish — https://www.in-fisherman.com/editorial/where-and-how-to-catch-whitefish/155141
30. DFO CSAS 2022/044 — https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/41063600.pdf
31. DFO, lake whitefish profile — https://www.dfo-mpo.gc.ca/species-especes/profiles-profils/lake-whitefish-grand-coregone-eng.html
32. In-Fisherman, Ice Fishing Whitefish (Eberts) — https://www.in-fisherman.com/editorial/ice-fishing-whitefish/155957
33. Ontario Freshwater Fishes, burbot — https://www.ontariofishes.ca/fish_detail.php?FID=116
34. Animals 2021, burbot (PMC8389567) — https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8389567/
35. BC burbot species summary (Scott & Crossman) — https://a100.gov.bc.ca/pub/acat/documents/r10789/8840209-App.A-Speciessummary-Burbot_1188324646146_f6d9ed881f674be38a50ea8d31322657.pdf
36. In-Fisherman, Ice Fishing for Burbot — https://www.in-fisherman.com/editorial/ice-fishing-for-burbot/154709
37. Outdoor Canada, Burbot Ice Fishing Primer Part 1 — https://www.outdoorcanada.ca/burbot-ice-fishing-primer-part-1/
38. Outdoor Canada, Burbot Ice Fishing Primer Part 2 — https://www.outdoorcanada.ca/burbot-ice-fishing-primer-part-2/
39. Fish Database, splake — https://www.fishdatabase.com/splake
40. Maine IF&W Splake Management Plan — https://www1.maine.gov/ifw/docs/strategic-management-plans/splake.pdf
41. SaskLakes, splake in Saskatchewan — https://sasklakes.ca/fishing/splake/
42. Outdoor Canada, finding and patterning wintertime splake — https://www.outdoorcanada.ca/ice-fishing-friday-the-key-to-finding-and-patterning-wintertime-splake/
43. Northern Ontario Travel, Ontario's Trophy Splake Prize (Pyzer) — https://northernontario.travel/fishing/ontarios-trophy-splake-prize
