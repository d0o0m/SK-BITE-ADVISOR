# SK Bite Advisor — Species Coaching Rulebook, Batch 3 (Rainbow, Brown, Brook, Tiger, Cutthroat Trout, Arctic Grayling)

> Research output for Claude Code, built with web search (Research mode was off), so it is thinner than batches 1–2 and has more UNVERIFIED fields. Source IDs `T1`–`T48` are listed in section 6 (T41 and T43 are unused). `B2-SHARED` = the shared fixed-difference thermocline rule in `SK_Bite_Advisor_Rulebook_Batch2.md`. In the JSON, `"gen"` = batch 1/2 shared rule; `"same_as"` = inherit every field from the named season (`"Brook Trout.earlyice"` points to another species), then apply the fields listed.

## 1. Summary

**Covered:** six species × six seasons, with Saskatchewan distribution and regulations. Rainbow is the reference species; brown, brook, tiger and cutthroat say "same as Rainbow Trout" (or Brook/Brown) where advice matches.

**Key findings**
- **Five of the six are stocked, non-native fish in SK.** Rainbow, brook, brown and tiger trout are stocked by the Saskatchewan Fish Hatchery (Echo Lake) with the SWF [T5,T6]. Stocked ponds and lakes don't support natural reproduction; some streams can [T10]. Lake Diefenbaker is the exception for rainbows (one of two confirmed spawning lakes) [T26]. Arctic grayling is the only native species here, found in the far north [T4,T25].
- **Cutthroat may not be fishable in SK now.** It was stocked from 1988 [T7], holds the record from Little Raspberry Lake (1996) [T9] and shows up in SWF records from Loch Leven to 2005 [T8], but it is not in current stocking lists [T5,T6] and the 2026-27 guide's "stocked trout" definition leaves it out [T1]. **Recommendation:** hide cutthroat in the coach unless you confirm a current water.
- **Regulations:** stocked trout limit 5 combined (brook, brown, rainbow, tiger, splake); many ponds limit 2 and open all year; several lakes limit 3 with only 1 over 43 cm (16.9 in); Diefenbaker tailwaters limit 1; southern trout streams limit 3, 1 over 43 cm [T1]. Grayling: 2, only 1 over 35 cm (13.8 in); 1 on CR waters, barbless [T1].
- **Rod corrections:** rainbow trolling setup added (6.5–8 ft medium, 8–12 lb mono) [T27]; grayling line raised to 4–8 lb (sources say 6–8 lb) and ~5 ft ultralight length added [T35,T36]. Brook, tiger and cutthroat rods are unsourced (kept, Low).

**Main gaps:** SK-specific water temperatures and depths for stocked lakes; summer patterns in shallow prairie ponds; open-water brook/tiger tactics; trolling speeds by season; grayling fall and ice behaviour; whether cutthroat remain.

**Confidence (86 rated rules and rows):** High 1, Medium 46, Low 39.

| Species | Target °C (°F) | Spawning °C (°F) | Timing | SK status |
|---|---|---|---|---|
| Rainbow Trout | 12–18 (54–64) [T11]; troll in 13–16 (55–60) [T27] | 4–10 (39–50) [T11] | Mar–May, streams | Stocked ~100 waters; Diefenbaker reproduces [T2,T26] |
| Brown Trout | 15–18 (59–64) [T12] | 6–9 (43–48) [T12] | Oct–Nov | Stocked ~39 waters [T2] |
| Brook Trout | 13–17 (55–63), max <22 (72) [T13] | 3.5–9 (38–48) [T13] | Sep–Nov | Stocked ~68 waters [T2] |
| Tiger Trout | ~9–17 (48–62) [T19, Low] | n/a (sterile) [T18] | — | Stocked, 23 waters [T3] |
| Cutthroat Trout | <16 (61) [T20] | ~5–6.5 rising (41–44) [T20] | May–Aug, streams | UNVERIFIED (historic stocking) [T7,T8] |
| Arctic Grayling | 7.5–17 (45–63) [T22]; stressed >17.2 [T21] | 5–10 (41–50) [T21] | mid-May–mid-June | Native, far north [T4,T25] |

## 2. Shared sections (only what differs from batches 1–2)

- **Pressure, solunar, lure colour, ice 0/4 °C assumption, surface + depth rule:** same as batches 1–2. Use the **batch 2 fixed-difference rule** (D = surface − depth reading; D ≥ 3 °C / 5.4 °F = layered, thermocline at or above the reading depth). For grayling in rivers the water stays mixed, so use the surface rules only.
- **Deep catch-and-release:** mostly not relevant; these fish are usually caught shallower than 30 ft. Batch 2's 30 ft warning still applies if a suggested depth goes past it.
- **Small prairie trout ponds (new):** many stocked ponds are open all year with limit 2 [T1]. Batch 1's winter-oxygen exception applies; summer cool-water availability in shallow ponds is UNVERIFIED.
- **Light under ice (new, stocked trout):** trout move onto shallow flats in low light, and the bite lasts longer on dark, snowy or cloudy days [T29,T30].
- **Bait:** some sources use live minnows or prawns (T28, T31); in SK use dead/preserved bait, worms, SK leeches or artificials (batch 1 rule).

## 3. Rod and line check

| Species | App value | Finding | Conf. |
|---|---|---|---|
| Rainbow | ML–M, Fast, 6–10 lb fluoro, spinning | **Confirmed** for casting: ~7 ft medium-fast with a fluoro leader (line-shy fish) [T26]. **Add trolling:** 6.5–8 ft medium spinning or casting, 8–12 lb mono [T27]. Ice: light line, small jigs; rod spec UNVERIFIED [T31] | Medium |
| Brown | ML–M, Fast, 6–10 lb fluoro | Same as Rainbow Trout (no brown-specific source) | Low |
| Brook | L–ML, Fast, 4–8 lb fluoro | Kept; UNVERIFIED (length, ice, trolling) | Low |
| Tiger | L–ML, Fast, 4–8 lb fluoro | Same as Brook Trout; UNVERIFIED | Low |
| Cutthroat | L–ML, Fast, 4–8 lb fluoro | UNVERIFIED; hide species until a water is confirmed | Low |
| Grayling | L–ML, Fast, 4–6 lb fluoro | **Correct to UL–L, 4–8 lb, ~5 ft ultralight** with #0–1 spinners; one source uses 6–8 lb on light or medium spinning tackle [T35,T36]. Fly rods are common (Low) [T47] | Medium |

## 4. Species sections

### 4.1 Rainbow Trout (reference species)

**A. Overview**
- **Target:** 12–18 °C (54–64 °F) [T11]; 13–20 °C (55–68 °F) [T14]. Troll structure in 13–16 °C (55–60 °F); a probe beats a surface gauge [T27].
- **Spawning:** 4–10 °C, Mar–May, in streams [T11]. No reproduction in SK stocked ponds/lakes [T10]; Diefenbaker is a confirmed spawning lake [T26].
- **Where in SK:** the most-stocked trout (~100 waters) [T2]; ponds and small lakes province-wide [T5,T6]; Lake Diefenbaker and the Gardiner Dam tailwaters hold stocked, naturalized (from Alberta) and net-pen-escaped rainbows [T5,T26].
- **Regulations:** stocked trout limit 5 combined; ponds often limit 2, open all year; several lakes limit 3, 1 over 43 cm; Diefenbaker tailwaters limit 1; Coteau Bay irrigation bay closed Mar 1–May 14 [T1].

**B. Season profiles**

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | First ice; 0/~4 °C | Just under ice to 20; 8–20 on gravel/weed flats, 1–2 ft off bottom [T28]; flats at dawn/dusk [T29] | Gravel or soft-bottom flats by weeds; inside bends; inflows [T28,T30] | Active all winter; often just below the ice [T31] | n/a | n/a | Small jigs/spoons with dead/preserved bait or waxworm [T31]; action plastics [T28]; Diefenbaker: trout paste bottom rig [T26] | Fl. orange, chartreuse [T28] | T26,T28–T31 | Medium |
| midwinter | Same as earlyice | Same | Same | Bite extended on dark/snowy days [T30]; watch pond oxygen | n/a | n/a | Same | Same | T30 | Medium |
| lateice | Same as earlyice | Same | Inflows [T29] | Same | n/a | n/a | Same | Same | T29 | Medium |
| spring | Ice-out; <12 °C rising | 0–10, just below surface over deep water [T27] | Shorelines, points | Cruises high | Small spinners, spoons, minnowbaits [T27] | 1.5–2.5 mph (2.4–4.0 km/h), US source [T42]; flatline, planer boards in clear water [T27] | n/a | UNVERIFIED | T1,T10,T26,T27,T42 | Medium |
| summer | Stratified; target 13–16 °C at depth | Top 20 if that band exists, else deeper [T27] | Points, humps in the band | Follows temperature more than structure [T27] | Deep spoons | Speed UNVERIFIED; spoons/plugs with clip-on weights or three-way; cowbells in stained water [T27] | n/a | UNVERIFIED | T27 | Medium |
| fall | Cooling; Diefenbaker freezes late | Dief: rocky shore 3–7, bay mouths to ~40 [T26] | Arm junction shorelines, north-end back bays, tailwaters [T26] | Feeds hard in October [T26] | Weighted Mepps, Little Cleo [T26] | 2–2.5 mph (3.2–4.0 km/h), long-lined [T26] | Tailwaters: drop-shot, cut bait [T26] | Perch-fry patterns [T26] | T26,T27 | Medium |

**Water-temperature rules:** spring surface <12 °C (<54 °F): just below the surface over deep water, cast or flatline [T27]. 12–18 °C (54–64 °F): in range, any method [T11]. Summer surface >18 °C (>64 °F): find 13–16 °C (55–60 °F) on points/humps, top 20 ft if present, else deeper [T27]. At-depth 13–16 °C: fish that depth; warmer → deeper [T27]. Pair: batch 2 fixed rule.

**C. Adjustments:** dawn/dusk (ice): shallow flats [T29]. Overcast: longer, shallower bite [T30]. Clear: planer boards / long-line, fluoro leader [T26,T27]. Stained: cowbell, 12–24 in leader [T27]. Others: gen.

### 4.2 Brown Trout

**A. Overview:** target 15–18 °C (59–64 °F) [T12]; 12–17 °C, optimum ~14.4 °C (58 °F) [T15]. Spawns Oct–Nov at 6–9 °C in streams [T12]; no pond reproduction [T10]. Stocked in several southern waters [T45], ~39 waters [T2]; record 17 lb 12 oz, Piprell Lake 1987 [T9]. Regulations: same as Rainbow Trout.

**B. Season profiles:** ice rows: relatively shallow (<15 ft), on or near bottom, jig or tip-up [T32]; low light best but may feed all day [T34]. Spring: shallow rocky, boulder areas at 10–18 °C (50–65 °F) [T39]; spinners, spoons, streamers near shore [T32]. Summer: same as Rainbow Trout but aim for 15–18 °C; more nocturnal [T33] (Low). Fall: spawning urge at 6–9 °C, no pond reproduction; tactics UNVERIFIED (Low).

**Water-temperature rules:** spring surface 10–18 °C (50–65 °F): shallow rocky areas [T39]. Summer surface >18 °C: go to the 15–18 °C layer; fish dawn/dusk/night [T12,T33] (Low). At-depth 15–18 °C: fish that depth [T12] (Low). Pair: batch 2 rule.

**C. Adjustments:** dawn, dusk, night: prime [T33,T34]; midday: lower (Low) [T34]. Overcast, clear, stained: same as Rainbow Trout.

### 4.3 Brook Trout

**A. Overview:** target 13–17 °C (55–63 °F), maximum <22 °C [T13]; seeks cooler water or springs above ~20 °C [T16]. Spawns Sep–Nov at 3.5–9 °C [T13]. ~68 SK waters [T2]; stocked as fingerlings in rivers (e.g. Armit River) and catchables (Gardiner Dam tailwater, 2025) [T6]; record 6 lb 2 oz, Lake Amyot 1973 [T9]. Regulations: stocked trout limits; southern trout streams (Battle, Bear, Belanger, Conglomerate, Frenchman and others) limit 3, 1 over 43 cm [T1].

**B. Season profiles:** ice rows: shallow, 2–8 ft on mud flats by weeds and timber [T28] or 4–12 ft near shore [T17]; shallower than rainbows; likes lots of movement; orange/chartreuse plastics [T28], copper jigs [T17] (Medium). Spring and fall: most active in lakes, near shore and at the surface; small flies, streamers, copper lures [T17,T40] (Medium). Summer: deeper or at springs once >20 °C [T16]; river fish in cold pools below falls/rapids [T40]; depths UNVERIFIED (Low).

**Water-temperature rules:** spring/fall surface 10–17 °C (50–63 °F): near shore, shallow [T13,T17]. Summer surface >20 °C (>68 °F): go deeper or to spring inflows [T16] (High). ≥22 °C (≥72 °F): above maximum, low priority [T13]. At-depth 13–17 °C: fish that depth [T13]. Pair: batch 2 rule.

**C. Adjustments:** aggressive: lots of jig movement [T28]. Overcast: same as Rainbow Trout. Others: gen.

### 4.4 Tiger Trout

**A. Overview:** sterile hybrid (male brook × female brown), stocking only [T3,T18]; preferences intermediate between brown and brook trout [T18]; ~9–17 °C (48–62 °F) [T19, Low]. In SK: 23 waters, a rarer stocked trout not stocked in large numbers [T3]; e.g. Coal Pit, Exner, Lady, Piprell, Little Raspberry, Picnic, Jade, Dillberry, Mullock, Nesland [T3]; average 1.1–2.2 lb [T3]; record 5 lb 15 oz, Little Jackfish Lake 1998 [T44]. Regulations: same as Rainbow Trout.

**B. Season profiles:** ice rows: same as Brook Trout; shallow sight-fishing is reported on SK waters [T3, Low]. Spring, summer, fall: same as Brown Trout (no tiger-specific data; sterile, so no fall spawning). All Low.

**Water-temperature rules:** surface or at-depth 9–17 °C (48–62 °F): in range, shallow to mid depths [T19] (Low). Pair: batch 2 rule.

**C. Adjustments:** all gen.

### 4.5 Cutthroat Trout

**A. Overview:** westslope cutthroat are associated with water <16 °C (61 °F) at all life stages; critical thermal maximum ~27 °C [T20]. Stream spawner, triggered by rising water at ~5–6.5 °C, May–Aug [T20]. **SK status UNVERIFIED:** stocked from 1988 [T7]; record Little Raspberry Lake 1996 [T9]; Loch Leven fish in SWF records 2001–2005 [T8]; not in current stocking lists [T5,T6]; not named in the guide's stocked-trout definition, so its limit is UNVERIFIED [T1].

**B. Season profiles:** all six seasons "same as Rainbow Trout", flagged UNVERIFIED; in summer keep to <16 °C water, i.e. deeper than rainbows [T20]. All Low.

**Water-temperature rules:** surface >16 °C (>61 °F): go below the warm layer [T20]. At-depth <16 °C: fish at or just above that depth [T20]. Pair: batch 2 rule. All Low.

**C. Adjustments:** all gen.

### 4.6 Arctic Grayling

**A. Overview**
- **Target:** 7.5–17 °C (45–63 °F) optimal (Alberta thermal category) [T22]; juvenile preference ~16.8 °C [T23]. Adults stressed above 17.2 °C (63 °F); upper incipient lethal 23–25 °C [T21].
- **Spawning:** 5–10 °C, mid-May to mid-June, in small tributaries, in daylight; fish start moving as water nears 4 °C [T21,T24]. In SK, late May–early June in northern rapids [T25]. The northern zone opens May 25 [T1]; no grayling-specific spawning closure was found.
- **Forage:** drifting aquatic insects; terrestrials up to ~50% of the diet; occasional small fish and eggs [T21].
- **Where in SK:** far north only [T4]: Lake Athabasca, Wollaston Lake, Reindeer River, Cree River, Fond du Lac River and other cool fast waters north of the Churchill River system [T25]; lakes include Black, Athabasca, Reindeer, Wollaston, Wapata [T4]. SaskLakes water counts conflict (28 vs 53) [T2,T4]. Record 4 lb 5 oz, Fond du Lac River [T4,T9].
- **Regulations:** limit 2, only 1 over 35 cm; CR1 1; CR2 and CR3 1 not over 35 cm; barbless on CR waters [T1].

**B. Season profiles**

| Season | Stage / temp | Depth ft | Structure · bathy · bottom | Behaviour | Casting | Trolling | Jig / ice | Colour | Src | Conf |
|---|---|---|---|---|---|---|---|---|---|---|
| earlyice | **Skipped:** no ice-fishing source; overwinter habitat only (side channels, backwaters, lakes, springs) [T21] | — | — | — | — | — | — | — | T21 | Low |
| midwinter | Skipped (same reason) | — | — | — | — | — | — | — | — | Low |
| lateice | Skipped (same reason) | — | — | — | — | — | — | — | — | Low |
| spring | Pre-spawn to spawn; 4 → 5–10 °C; opens May 25 | Shallow tributaries, rapids | Small tributaries, rapids, riffles [T21,T25] | Territorial males; daylight spawning [T24] | #0–1 spinners [T35]; 1/8 oz jig + 2 in grub drifted [T37]; nymphs | not typical | n/a | UNVERIFIED | T1,T21,T24,T25,T35,T37 | Medium |
| summer | Post-spawn; 7.5–17 °C optimal, stressed >17.2 | Pools and runs (depth UNVERIFIED) | Mainstem pools, riffles, runs [T21]; pools below rapids, seams [T36] | Feeds on drift and terrestrials; rises in hatches [T21,T36] | Dry flies and nymphs #12–16 (Low) [T38]; #0–1 spinners, small spoons/jigs [T35,T36] | not typical | n/a | UNVERIFIED | T21,T35,T36,T38 | Medium |
| fall | Cooling; drops to overwintering pools (Alberta) [T21] | UNVERIFIED | Deeper pools (UNVERIFIED for SK) | Fewer insects late season (Low) [T46] | Small spinners or spoons (Low) [T46] | not typical | n/a | UNVERIFIED | T21,T46 | Low |

**Water-temperature rules:** spring surface 4–5 °C (39–41 °F): pre-spawn, fish moving to tributaries; check the May 25 opener [T1,T21]. 5–10 °C (41–50 °F): spawning in tributaries and rapids [T21,T25]. Summer 7.5–17 °C (45–63 °F): optimal; riffles, runs, pool heads and tails [T21,T22]. >17.2 °C (>63 °F): stressed; favour deeper pools and cooler inflows (direction is inference, Low) [T21]. ≥23 °C (≥73 °F): near lethal; low priority, avoid catch-and-release (Low) [T21]. Pair: lakes only, batch 2 rule.

**C. Adjustments:** aggressive: dry flies during hatches [T21]. Finesse: small drifted nymphs (Low) [T38]. falling_fast (cold front): switch from dry flies to subsurface (Low) [T48]. Others: gen.

## 5. Machine-readable block

```json
[
 {
  "species": "Rainbow Trout",
  "overview": {
   "temp_target_c": "12-18 (54-64F) preferred [T11]; 13-20 (55-68F) [T14]; troll structure in 13-16 (55-60F) [T27]",
   "temp_tolerated_c": "UNVERIFIED (aquaculture range 0-24 is not a field tolerance)",
   "feeding_thresholds_c": "UNVERIFIED",
   "spawn_temp_c": "4-10 (39-50F), Mar-May, in streams [T11]",
   "spawn": "spring stream spawner; SK stocked lakes/ponds do not support natural reproduction [T10]; Lake Diefenbaker is one of two confirmed SK rainbow spawning lakes [T26]",
   "forage": "insects and invertebrates; perch fry imitations work on Diefenbaker [T26]; SK diet otherwise UNVERIFIED",
   "where_in_sk": "most-stocked trout in SK; ~100 waters [T2]; stocked ponds and small lakes province-wide [T5,T6]; Lake Diefenbaker and Gardiner Dam tailwaters (stocked, naturalized from Alberta, and net-pen escapees) [T5,T26]",
   "sk_regs": "stocked trout limit 5 combined (brook, brown, rainbow, tiger, splake) [T1]; many ponds limit 2 and open all year; several lakes limit 3 with only 1 over 43 cm (16.9 in) [T1]; Diefenbaker tailwaters (Gardiner Dam to Enbridge crossing) limit 1 [T1]; Coteau Bay irrigation bay closed Mar 1-May 14 [T1]; otherwise zone dates [T1]",
   "prairie_vs_shield": "mostly small prairie/parkland stocked ponds and lakes plus Lake Diefenbaker; not a Shield species in SK [T2,T5]",
   "ice_temp_notes": "batch 1 0/4 C assumption holds; small shallow ponds: watch winter oxygen (batch 1 exception 5); Diefenbaker freezes late [T26]",
   "sources": [
    "T1",
    "T2",
    "T5",
    "T6",
    "T10",
    "T11",
    "T14",
    "T26",
    "T27"
   ]
  },
  "seasonal_cycle": [
   {
    "stage": "first ice to late ice",
    "months": "Nov-Mar",
    "water_temp_c": "0-4",
    "location": "8-20 ft gravel/weed flats or just under the ice; shallow flats at low light",
    "feeding": "active all winter",
    "best_method": "jig small spoons/plastics",
    "sources": [
     "T28",
     "T29",
     "T31"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "ice-out / spring",
    "months": "Apr-Jun",
    "water_temp_c": "<12 rising",
    "location": "just below surface over deep water; shorelines",
    "feeding": "high",
    "best_method": "cast or flatline spinners/minnowbaits",
    "sources": [
     "T27"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "summer stratification",
    "months": "Jul-Aug",
    "water_temp_c": "target 13-16 at depth",
    "location": "top 20 ft if 13-16 C exists there, else deeper on points/humps",
    "feeding": "moderate",
    "best_method": "troll deeper spoons/plugs, weights or three-way",
    "sources": [
     "T27"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "fall cooling",
    "months": "Sep-Oct",
    "water_temp_c": "falling",
    "location": "just below surface over deep water; Diefenbaker rocky shorelines 3-7 ft and bay mouths",
    "feeding": "high (Diefenbaker Oct 'ravenous')",
    "best_method": "long-line troll spoons 2-2.5 mph; cast spinners",
    "sources": [
     "T26",
     "T27"
    ],
    "confidence": "Medium"
   }
  ],
  "water_temp_rules": [
   {
    "season": "spring",
    "reading": "surface",
    "if_temp_c": "<12",
    "if_temp_f": "<54",
    "then": "mixed, cool water: fish just below the surface over deep water and along shorelines; cast or flatline shallow spinners/minnowbaits",
    "sources": [
     "T11",
     "T27"
    ],
    "confidence": "Medium"
   },
   {
    "season": "spring/fall",
    "reading": "surface",
    "if_temp_c": "12-18",
    "if_temp_f": "54-64",
    "then": "in preferred range: shallow to mid depths, structure; any method",
    "sources": [
     "T11",
     "T27"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface",
    "if_temp_c": ">18",
    "if_temp_f": ">64",
    "then": "surface above preferred: look for 13-16 C (55-60F) water on points/humps, top 20 ft if present, else deeper with spoons/plugs, clip-on weights or three-way rigs",
    "sources": [
     "T11",
     "T27"
    ],
    "confidence": "Medium"
   },
   {
    "season": "all_open",
    "reading": "at_depth",
    "if_temp_c": "13-16",
    "if_temp_f": "55-60",
    "then": "fish at that depth; warmer -> deeper; colder in summer -> slightly shallower",
    "sources": [
     "T27"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface_and_depth",
    "if_temp_c": "D>=3|1-3|<1|<0",
    "if_temp_f": "D>=5.4|1.8-5.4|<1.8|<0",
    "then": "batch 2 shared fixed rule: D>=3 layered, thermocline at/above reading depth; 1-3 weak, read deeper; <1 mixed to reading depth; <0 inverse (near ice-out/freeze-up)",
    "sources": [
     "B2-SHARED"
    ],
    "confidence": "Medium"
   }
  ],
  "rod": {
   "power": "ML-M (casting); M (trolling)",
   "action": "Fast / medium-fast",
   "length_ft": "~7 casting [T26]; 6.5-8 trolling [T27]",
   "line": "6-10 lb fluoro or fluoro leader (line-shy) [T26]; 8-12 lb mono trolling [T27]",
   "setup": "spinning (app value confirmed)",
   "ice_setup": "light line, small jigs (rod spec UNVERIFIED) [T31]",
   "trolling_setup": "6.5-8 ft medium spinning or casting rod, medium-capacity reel, 8-12 lb mono [T27]",
   "sources": [
    "T26",
    "T27",
    "T31"
   ],
   "confidence": "Medium"
  },
  "seasons": {
   "earlyice": {
    "stage": "first ice; stocked ponds freeze first",
    "water_temp_c": "0 under ice / ~4 bottom",
    "depth_ft": "just under the ice to 20; 8-20 on gravel flats with weeds, 1-2 ft off bottom unless sonar shows fish higher [T28]; shallow flats at dawn/dusk [T29]",
    "structure": "gravel or soft-bottom flats near weeds; inflows",
    "bathymetry": "inside bends where deep water nears the flat [T30]",
    "bottom": "gravel, soft bottom patches in rocky lakes [T28,T30]",
    "behaviour": "feeds actively all winter; often swims just below the ice [T31]",
    "casting": "n/a",
    "trolling": "n/a",
    "jigging_ice": "small jigs or spoons tipped with dead/preserved bait or waxworm [T31]; action-tail plastics [T28]; Diefenbaker early ice: trout paste on a bottom rig [T26]",
    "colour_notes": "fluorescent orange, chartreuse [T28]",
    "sources": [
     "T26",
     "T28",
     "T29",
     "T30",
     "T31"
    ],
    "confidence": "Medium"
   },
   "midwinter": {
    "same_as": "earlyice",
    "stage": "midwinter",
    "behaviour": "bite continues; extended on dark, snowy, cloudy days [T30]; check oxygen in shallow ponds (batch 1)",
    "sources": [
     "T30"
    ],
    "confidence": "Medium"
   },
   "lateice": {
    "same_as": "earlyice",
    "stage": "late ice",
    "structure": "inflows; pattern defined by inflow [T29]",
    "sources": [
     "T29"
    ],
    "confidence": "Medium"
   },
   "spring": {
    "stage": "ice-out, unstratified; zone openers or open-all-year ponds [T1]",
    "water_temp_c": "<12 rising toward 12-18",
    "depth_ft": "0-10 (just below surface over deep water) [T27]",
    "structure": "shorelines, points",
    "bathymetry": "near-shore drop to deep water",
    "bottom": "UNVERIFIED",
    "behaviour": "cruising high in the water column; lake fish can't spawn except Diefenbaker [T10,T26]",
    "casting": "small spinners, spoons, minnowbaits (sizes UNVERIFIED) [T27]",
    "trolling": {
     "speed_mph": "1.5-2.5 (2.4-4.0 km/h) US source, Low [T42]",
     "lures": "shallow spinners, minnowbaits",
     "running_depth_ft": "normal running depth (0-10)",
     "rig": "flatline; planer boards in clear water [T27]"
    },
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T1",
     "T10",
     "T26",
     "T27",
     "T42"
    ],
    "confidence": "Medium"
   },
   "summer": {
    "stage": "stratified (deeper lakes)",
    "water_temp_c": "target 13-16 (55-60F) at depth",
    "depth_ft": "top 20 if 13-16 C available, else deeper [T27]",
    "structure": "points, humps in the target temperature band [T27]",
    "bathymetry": "humps, points",
    "bottom": "UNVERIFIED",
    "behaviour": "relates more to temperature bands than structure [T27]; shallow prairie ponds may lack cool water (UNVERIFIED)",
    "casting": "deep-running spoons",
    "trolling": {
     "speed_mph": "UNVERIFIED",
     "lures": "spoons, plugs",
     "running_depth_ft": "target band",
     "rig": "clip-on weights or three-way rig; cowbells in stained water [T27]"
    },
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T27"
    ],
    "confidence": "Medium"
   },
   "fall": {
    "stage": "fall cooling; Diefenbaker last southern lake to freeze [T26]",
    "water_temp_c": "falling toward 12-18 then below",
    "depth_ft": "Diefenbaker: rocky shorelines 3-7; bay mouths to ~40 [T26]; elsewhere just below surface over deep water [T27]",
    "structure": "rocky shorelines at the Diefenbaker arm junction, small north-end back bays, Gardiner Dam tailwaters [T26]",
    "bathymetry": "bay mouths, shoreline breaks",
    "bottom": "rock",
    "behaviour": "feeds hard before winter ('ravenous' in October) [T26]",
    "casting": "weighted Mepps spinners, Little Cleo spoons [T26]",
    "trolling": {
     "speed_mph": "2-2.5 (3.2-4.0 km/h) [T26]",
     "lures": "Little Cleo spoons",
     "running_depth_ft": "3-7 near shore",
     "rig": "long-line well behind the boat [T26]"
    },
    "jigging_ice": "tailwaters: drop-shot with cut bait [T26]",
    "colour_notes": "perch-fry imitations [T26]",
    "sources": [
     "T26",
     "T27"
    ],
    "confidence": "Medium"
   }
  },
  "adjustments": {
   "aggressive": "gen",
   "standard": "gen",
   "finesse": "gen",
   "deadstick": "gen",
   "falling_fast": "gen",
   "falling": "gen",
   "stable": "gen",
   "rising": "gen",
   "rising_fast": "gen",
   "dawn": "shallow flats (ice) [T29]",
   "dusk": "shallow flats (ice) [T29]",
   "night": "gen",
   "midday": "gen",
   "bright": "gen",
   "overcast": "extended bite; fish shallower longer [T30]",
   "calm": "gen",
   "moderate": "gen",
   "strong": "gen",
   "windward": "gen",
   "sheltered": "gen",
   "clear": "planer boards / long-line, fluoro leader [T26,T27]",
   "stained": "cowbell attractor, 12-24 in leader [T27]",
   "murky": "gen"
  }
 },
 {
  "species": "Brown Trout",
  "overview": {
   "temp_target_c": "15-18 (59-64F) preferred [T12]; 12-17 (54-63F), optimum ~14.4 (58F) [T15]; 13-20 (55-68F) [T32]",
   "temp_tolerated_c": "UNVERIFIED",
   "feeding_thresholds_c": "UNVERIFIED",
   "spawn_temp_c": "6-9 (43-48F), Oct-Nov, streams [T12]",
   "spawn": "fall stream spawner; no natural reproduction in SK stocked ponds/lakes [T10]",
   "forage": "UNVERIFIED for SK",
   "where_in_sk": "stocked in several southern waters [T45]; ~39 waters [T2]; Diefenbaker tailwaters fingerlings (2020) [T26]; SK record 17 lb 12 oz, Piprell Lake 1987 [T9]",
   "sk_regs": "same as Rainbow Trout (stocked trout limits) [T1]",
   "prairie_vs_shield": "same as Rainbow Trout",
   "ice_temp_notes": "same as Rainbow Trout",
   "sources": [
    "T1",
    "T2",
    "T9",
    "T10",
    "T12",
    "T15",
    "T26",
    "T32",
    "T45"
   ]
  },
  "seasonal_cycle": [
   {
    "stage": "ice",
    "months": "Nov-Mar",
    "water_temp_c": "0-4",
    "location": "relatively shallow (<15 ft), near or on bottom",
    "feeding": "active, best at low light",
    "best_method": "jig or tip-up",
    "sources": [
     "T32",
     "T34"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "spring",
    "months": "Apr-Jun",
    "water_temp_c": "10-18",
    "location": "shallow, rocky, boulder-strewn areas",
    "feeding": "high",
    "best_method": "cast spinners/spoons near shore",
    "sources": [
     "T39",
     "T32"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "summer",
    "months": "Jul-Aug",
    "water_temp_c": "target 15-18 at depth",
    "location": "same logic as Rainbow, slightly warmer band",
    "feeding": "low light / night",
    "best_method": "troll or cast at dawn/dusk",
    "sources": [
     "T12",
     "T33"
    ],
    "confidence": "Low"
   },
   {
    "stage": "fall",
    "months": "Sep-Oct",
    "water_temp_c": "cooling to 6-9",
    "location": "shoreline; spawning attempts (no reproduction in ponds)",
    "feeding": "UNVERIFIED",
    "best_method": "cast near shore (UNVERIFIED)",
    "sources": [
     "T12",
     "T10",
     "T32"
    ],
    "confidence": "Low"
   }
  ],
  "water_temp_rules": [
   {
    "season": "spring",
    "reading": "surface",
    "if_temp_c": "10-18",
    "if_temp_f": "50-65",
    "then": "shallow rocky, boulder areas; cast spinners/spoons",
    "sources": [
     "T39"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface",
    "if_temp_c": ">18",
    "if_temp_f": ">64",
    "then": "above preferred: go to the 15-18 C layer; fish dawn, dusk, night",
    "sources": [
     "T12",
     "T33"
    ],
    "confidence": "Low"
   },
   {
    "season": "all_open",
    "reading": "at_depth",
    "if_temp_c": "15-18",
    "if_temp_f": "59-64",
    "then": "fish that depth; warmer -> deeper; colder -> shallower",
    "sources": [
     "T12"
    ],
    "confidence": "Low"
   },
   {
    "season": "summer",
    "reading": "surface_and_depth",
    "if_temp_c": "D>=3|1-3|<1|<0",
    "if_temp_f": "D>=5.4|1.8-5.4|<1.8|<0",
    "then": "batch 2 shared fixed rule: D>=3 layered, thermocline at/above reading depth; 1-3 weak, read deeper; <1 mixed to reading depth; <0 inverse (near ice-out/freeze-up)",
    "sources": [
     "B2-SHARED"
    ],
    "confidence": "Medium"
   }
  ],
  "rod": {
   "power": "ML-M",
   "action": "Fast",
   "length_ft": "same as Rainbow Trout (~7)",
   "line": "6-10 lb fluoro",
   "setup": "spinning; same as Rainbow Trout",
   "ice_setup": "same as Rainbow Trout (UNVERIFIED)",
   "trolling_setup": "same as Rainbow Trout",
   "sources": [
    "T26",
    "T27"
   ],
   "confidence": "Low"
  },
  "seasons": {
   "earlyice": {
    "stage": "first ice",
    "water_temp_c": "0-4",
    "depth_ft": "<15, close to or on bottom [T32]",
    "structure": "shallow flats; same as Rainbow Trout",
    "bathymetry": "same as Rainbow Trout",
    "bottom": "UNVERIFIED",
    "behaviour": "low light best, but may feed all day [T34]",
    "casting": "n/a",
    "trolling": "n/a",
    "jigging_ice": "jig or tip-up near bottom with dead/preserved bait [T32]",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T32",
     "T34"
    ],
    "confidence": "Medium"
   },
   "midwinter": {
    "same_as": "earlyice",
    "stage": "midwinter",
    "sources": [
     "T32",
     "T34"
    ],
    "confidence": "Medium"
   },
   "lateice": {
    "same_as": "earlyice",
    "stage": "late ice",
    "sources": [
     "T32"
    ],
    "confidence": "Low"
   },
   "spring": {
    "stage": "ice-out to early summer",
    "water_temp_c": "10-18 (50-65F) [T39]",
    "depth_ft": "shallow",
    "structure": "rocky, boulder-strewn shallows [T39]",
    "bathymetry": "shoreline",
    "bottom": "rock, boulder",
    "behaviour": "inshore, active",
    "casting": "spinners, spoons, streamers near shore [T32]",
    "trolling": {
     "speed_mph": "same as Rainbow Trout",
     "lures": "small spoons, minnowbaits",
     "running_depth_ft": "shallow",
     "rig": "flatline"
    },
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T32",
     "T39"
    ],
    "confidence": "Medium"
   },
   "summer": {
    "stage": "stratified",
    "water_temp_c": "target 15-18 at depth",
    "depth_ft": "UNVERIFIED (deeper by day)",
    "structure": "same as Rainbow Trout",
    "bathymetry": "same as Rainbow Trout",
    "bottom": "UNVERIFIED",
    "behaviour": "more nocturnal than other trout [T33]",
    "casting": "dawn/dusk casting",
    "trolling": "same as Rainbow Trout summer",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T12",
     "T33"
    ],
    "confidence": "Low"
   },
   "fall": {
    "stage": "cooling; spawning urge at 6-9 C (no pond reproduction)",
    "water_temp_c": "cooling to 6-9",
    "depth_ft": "shallow (UNVERIFIED)",
    "structure": "shorelines, inflows (UNVERIFIED)",
    "bathymetry": "UNVERIFIED",
    "bottom": "gravel (UNVERIFIED)",
    "behaviour": "spawning behaviour in Oct-Nov [T12]",
    "casting": "spinners, spoons near shore (UNVERIFIED)",
    "trolling": "UNVERIFIED",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T10",
     "T12"
    ],
    "confidence": "Low"
   }
  },
  "adjustments": {
   "aggressive": "gen",
   "standard": "gen",
   "finesse": "gen",
   "deadstick": "gen",
   "falling_fast": "gen",
   "falling": "gen",
   "stable": "gen",
   "rising": "gen",
   "rising_fast": "gen",
   "dawn": "prime [T33,T34]",
   "dusk": "prime [T33,T34]",
   "night": "feeds at night [T33]",
   "midday": "lower; go deeper or wait (Low) [T34]",
   "bright": "gen",
   "overcast": "same as Rainbow Trout [T30]",
   "calm": "gen",
   "moderate": "gen",
   "strong": "gen",
   "windward": "gen",
   "sheltered": "gen",
   "clear": "same as Rainbow Trout",
   "stained": "same as Rainbow Trout",
   "murky": "gen"
  }
 },
 {
  "species": "Brook Trout",
  "overview": {
   "temp_target_c": "13-17 (55-63F) preferred; maximum <22 (72F) [T13]; 10-18 (50-65F) [T17]",
   "temp_tolerated_c": "seeks cooler water or springs once water passes ~20 (68F) [T16]",
   "feeding_thresholds_c": "UNVERIFIED",
   "spawn_temp_c": "3.5-9 (38-48F), Sep-Nov [T13]",
   "spawn": "fall; streams or lake gravel with upwelling [T13]; SK stocked ponds don't support reproduction, some streams can [T10]",
   "forage": "UNVERIFIED for SK",
   "where_in_sk": "~68 waters [T2]; stocked as fingerlings in rivers (e.g. Armit River) and catchables (Gardiner Dam tailwater, first time 2025) [T6]; SK record 6 lb 2 oz, Lake Amyot 1973 [T9]",
   "sk_regs": "same as Rainbow Trout (stocked trout) [T1]; southern trout streams (Battle, Bear, Belanger, Conglomerate, Frenchman etc.) limit 3, only 1 over 43 cm [T1]",
   "prairie_vs_shield": "stocked in both; native range is not SK [T10]",
   "ice_temp_notes": "same as Rainbow Trout; shallow-water fish in winter",
   "sources": [
    "T1",
    "T2",
    "T6",
    "T9",
    "T10",
    "T13",
    "T16",
    "T17"
   ]
  },
  "seasonal_cycle": [
   {
    "stage": "ice",
    "months": "Nov-Mar",
    "water_temp_c": "0-4",
    "location": "2-8 ft mud flats by weeds/timber [T28]; 4-12 ft near shore [T17]",
    "feeding": "active",
    "best_method": "jig with lots of movement",
    "sources": [
     "T17",
     "T28"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "spring",
    "months": "Apr-Jun",
    "water_temp_c": "<17",
    "location": "near shore, surface",
    "feeding": "high (most active spring and fall in lakes)",
    "best_method": "cast small spinners/spoons, flies",
    "sources": [
     "T40",
     "T17"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "summer",
    "months": "Jul-Aug",
    "water_temp_c": "target 13-17",
    "location": "deeper or at springs once >20 C; river fish in cold pools",
    "feeding": "lower",
    "best_method": "UNVERIFIED",
    "sources": [
     "T16",
     "T40"
    ],
    "confidence": "Low"
   },
   {
    "stage": "fall",
    "months": "Sep-Oct",
    "water_temp_c": "cooling to 3.5-9",
    "location": "near shore; spawning",
    "feeding": "high in lakes",
    "best_method": "cast",
    "sources": [
     "T13",
     "T40"
    ],
    "confidence": "Medium"
   }
  ],
  "water_temp_rules": [
   {
    "season": "spring/fall",
    "reading": "surface",
    "if_temp_c": "10-17",
    "if_temp_f": "50-63",
    "then": "in range: near shore, shallow, cast",
    "sources": [
     "T13",
     "T17",
     "T40"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface",
    "if_temp_c": ">20",
    "if_temp_f": ">68",
    "then": "seeks cooler depths or spring inflows; fish deeper or at springs",
    "sources": [
     "T16"
    ],
    "confidence": "High"
   },
   {
    "season": "all_open",
    "reading": "surface",
    "if_temp_c": ">=22",
    "if_temp_f": ">=72",
    "then": "above stated maximum: low priority; deepest cool water only",
    "sources": [
     "T13"
    ],
    "confidence": "Medium"
   },
   {
    "season": "all_open",
    "reading": "at_depth",
    "if_temp_c": "13-17",
    "if_temp_f": "55-63",
    "then": "fish that depth; warmer -> deeper; colder -> shallower",
    "sources": [
     "T13"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface_and_depth",
    "if_temp_c": "D>=3|1-3|<1|<0",
    "if_temp_f": "D>=5.4|1.8-5.4|<1.8|<0",
    "then": "batch 2 shared fixed rule: D>=3 layered, thermocline at/above reading depth; 1-3 weak, read deeper; <1 mixed to reading depth; <0 inverse (near ice-out/freeze-up)",
    "sources": [
     "B2-SHARED"
    ],
    "confidence": "Medium"
   }
  ],
  "rod": {
   "power": "L-ML (app value kept)",
   "action": "Fast",
   "length_ft": "UNVERIFIED",
   "line": "4-8 lb fluoro (UNVERIFIED)",
   "setup": "light spinning",
   "ice_setup": "UNVERIFIED",
   "trolling_setup": "not typical (UNVERIFIED)",
   "sources": [],
   "confidence": "Low"
  },
  "seasons": {
   "earlyice": {
    "stage": "first ice",
    "water_temp_c": "0-4",
    "depth_ft": "2-8 [T28]; 4-12 [T17]",
    "structure": "mud flats beside weed beds and submerged trees; any bottom cover [T28]",
    "bathymetry": "shallow near-shore flats",
    "bottom": "mud, weed",
    "behaviour": "shallower than rainbows in shared lakes; likes movement [T28]",
    "casting": "n/a",
    "trolling": "n/a",
    "jigging_ice": "action-tail plastics, lots of movement [T28]; small copper jigs [T17]",
    "colour_notes": "fluorescent orange, chartreuse [T28]; copper [T17]",
    "sources": [
     "T17",
     "T28"
    ],
    "confidence": "Medium"
   },
   "midwinter": {
    "same_as": "earlyice",
    "stage": "midwinter",
    "sources": [
     "T17",
     "T28"
    ],
    "confidence": "Medium"
   },
   "lateice": {
    "same_as": "earlyice",
    "stage": "late ice",
    "sources": [
     "T17",
     "T28"
    ],
    "confidence": "Medium"
   },
   "spring": {
    "stage": "ice-out; most active period in lakes [T40]",
    "water_temp_c": "<17",
    "depth_ft": "shallow, near shore [T17]",
    "structure": "overhanging trees, submerged wood, rocky points, shoals [T40]",
    "bathymetry": "shoals",
    "bottom": "UNVERIFIED",
    "behaviour": "near shore and at the surface [T17]",
    "casting": "small dry flies, streamers, copper lures [T17]",
    "trolling": "not typical (UNVERIFIED)",
    "jigging_ice": "n/a",
    "colour_notes": "copper [T17]",
    "sources": [
     "T17",
     "T40"
    ],
    "confidence": "Medium"
   },
   "summer": {
    "stage": "warm surface",
    "water_temp_c": "target 13-17",
    "depth_ft": "deeper (UNVERIFIED depth)",
    "structure": "spring inflows; river fish in cold pools below falls/rapids [T40]",
    "bathymetry": "UNVERIFIED",
    "bottom": "UNVERIFIED",
    "behaviour": "moves deeper or to springs once >20 C [T16]",
    "casting": "UNVERIFIED",
    "trolling": "UNVERIFIED",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T16",
     "T40"
    ],
    "confidence": "Low"
   },
   "fall": {
    "stage": "cooling; spawning Sep-Nov",
    "water_temp_c": "cooling to 3.5-9",
    "depth_ft": "shallow, near shore [T17]",
    "structure": "gravel with upwelling; shoreline [T13]",
    "bathymetry": "shoals",
    "bottom": "gravel",
    "behaviour": "active again in lakes [T40]; spawning colours",
    "casting": "same as spring [T17]",
    "trolling": "not typical (UNVERIFIED)",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T13",
     "T17",
     "T40"
    ],
    "confidence": "Medium"
   }
  },
  "adjustments": {
   "aggressive": "lots of jig movement [T28]",
   "standard": "gen",
   "finesse": "gen",
   "deadstick": "gen",
   "falling_fast": "gen",
   "falling": "gen",
   "stable": "gen",
   "rising": "gen",
   "rising_fast": "gen",
   "dawn": "gen",
   "dusk": "gen",
   "night": "gen",
   "midday": "gen",
   "bright": "gen",
   "overcast": "same as Rainbow Trout [T30]",
   "calm": "gen",
   "moderate": "gen",
   "strong": "gen",
   "windward": "gen",
   "sheltered": "gen",
   "clear": "gen",
   "stained": "gen",
   "murky": "gen"
  }
 },
 {
  "species": "Tiger Trout",
  "overview": {
   "temp_target_c": "~9-17 (48-62F) [T19, Low]; preferences intermediate between brown and brook trout [T18]",
   "temp_tolerated_c": "UNVERIFIED",
   "feeding_thresholds_c": "UNVERIFIED",
   "spawn_temp_c": "n/a (sterile)",
   "spawn": "sterile hybrid (male brook x female brown); stocking only [T3,T18]",
   "forage": "UNVERIFIED",
   "where_in_sk": "23 waters, rarer stocked trout, not stocked in large numbers [T3]; e.g. Coal Pit, Exner, Lady, Piprell, Little Raspberry, Picnic, Jade, Dillberry, Mullock, Nesland lakes [T3]; avg 1.1-2.2 lb [T3]; first stocked 1988 [T3,T7]; SK record 5 lb 15 oz, Little Jackfish Lake 1998 [T44]",
   "sk_regs": "same as Rainbow Trout (stocked trout limit 5 combined) [T1,T3]",
   "prairie_vs_shield": "same as Rainbow Trout",
   "ice_temp_notes": "same as Rainbow Trout",
   "sources": [
    "T1",
    "T3",
    "T7",
    "T18",
    "T19",
    "T44"
   ]
  },
  "seasonal_cycle": [
   {
    "stage": "all seasons",
    "months": "Nov-Oct",
    "water_temp_c": "see Brook/Brown",
    "location": "same as Brook Trout (ice, shallow) and Brown Trout (open water)",
    "feeding": "UNVERIFIED",
    "best_method": "same as Brook/Brown",
    "sources": [
     "T18"
    ],
    "confidence": "Low"
   }
  ],
  "water_temp_rules": [
   {
    "season": "all_open",
    "reading": "surface",
    "if_temp_c": "9-17",
    "if_temp_f": "48-62",
    "then": "in reported range: shallow to mid depths",
    "sources": [
     "T19"
    ],
    "confidence": "Low"
   },
   {
    "season": "all_open",
    "reading": "at_depth",
    "if_temp_c": "9-17",
    "if_temp_f": "48-62",
    "then": "fish that depth; warmer -> deeper",
    "sources": [
     "T19"
    ],
    "confidence": "Low"
   },
   {
    "season": "summer",
    "reading": "surface_and_depth",
    "if_temp_c": "D>=3|1-3|<1|<0",
    "if_temp_f": "D>=5.4|1.8-5.4|<1.8|<0",
    "then": "batch 2 shared fixed rule: D>=3 layered, thermocline at/above reading depth; 1-3 weak, read deeper; <1 mixed to reading depth; <0 inverse (near ice-out/freeze-up)",
    "sources": [
     "B2-SHARED"
    ],
    "confidence": "Medium"
   }
  ],
  "rod": {
   "power": "L-ML (app value kept)",
   "action": "Fast",
   "length_ft": "UNVERIFIED",
   "line": "4-8 lb fluoro (UNVERIFIED)",
   "setup": "same as Brook Trout",
   "ice_setup": "same as Brook Trout (UNVERIFIED)",
   "trolling_setup": "same as Rainbow Trout (UNVERIFIED)",
   "sources": [],
   "confidence": "Low"
  },
  "seasons": {
   "earlyice": {
    "same_as": "Brook Trout.earlyice",
    "stage": "first ice; shallow sight-fishing reported on SK waters [T3, Low]",
    "sources": [
     "T3",
     "T18"
    ],
    "confidence": "Low"
   },
   "midwinter": {
    "same_as": "Brook Trout.midwinter",
    "stage": "midwinter",
    "sources": [
     "T18"
    ],
    "confidence": "Low"
   },
   "lateice": {
    "same_as": "Brook Trout.lateice",
    "stage": "late ice",
    "sources": [
     "T18"
    ],
    "confidence": "Low"
   },
   "spring": {
    "same_as": "Brown Trout.spring",
    "stage": "ice-out to early summer",
    "casting": "streamers, spinners (Low) [T19]",
    "sources": [
     "T18",
     "T19"
    ],
    "confidence": "Low"
   },
   "summer": {
    "same_as": "Brown Trout.summer",
    "stage": "warm surface; target ~9-17 at depth",
    "water_temp_c": "9-17 [T19]",
    "sources": [
     "T19"
    ],
    "confidence": "Low"
   },
   "fall": {
    "same_as": "Brown Trout.fall",
    "stage": "cooling (no spawning; sterile)",
    "behaviour": "UNVERIFIED",
    "sources": [
     "T18"
    ],
    "confidence": "Low"
   }
  },
  "adjustments": {
   "aggressive": "gen",
   "standard": "gen",
   "finesse": "gen",
   "deadstick": "gen",
   "falling_fast": "gen",
   "falling": "gen",
   "stable": "gen",
   "rising": "gen",
   "rising_fast": "gen",
   "dawn": "gen",
   "dusk": "gen",
   "night": "gen",
   "midday": "gen",
   "bright": "gen",
   "overcast": "gen",
   "calm": "gen",
   "moderate": "gen",
   "strong": "gen",
   "windward": "gen",
   "sheltered": "gen",
   "clear": "gen",
   "stained": "gen",
   "murky": "gen"
  }
 },
 {
  "species": "Cutthroat Trout",
  "overview": {
   "temp_target_c": "<16 (61F) at all life stages (westslope) [T20]",
   "temp_tolerated_c": "critical thermal maximum ~27 (westslope) [T20]",
   "feeding_thresholds_c": "UNVERIFIED",
   "spawn_temp_c": "rising water ~5-6.5 (41-44F), May-Aug, streams [T20]",
   "spawn": "stream spawner [T20]; no SK reproduction documented (UNVERIFIED)",
   "forage": "UNVERIFIED",
   "where_in_sk": "UNVERIFIED whether any remain: stocked from 1988 [T7]; SK record 6 lb 10 oz, Little Raspberry Lake 1996 [T9]; SWF records from Loch Leven 2001-2005 [T8]; not in the current stocked species list [T5,T6]",
   "sk_regs": "UNVERIFIED: the 2026-27 guide defines stocked trout as brook, brown, rainbow, tiger and splake and does not mention cutthroat [T1]",
   "prairie_vs_shield": "UNVERIFIED",
   "ice_temp_notes": "same as Rainbow Trout",
   "sources": [
    "T1",
    "T5",
    "T6",
    "T7",
    "T8",
    "T9",
    "T20"
   ]
  },
  "seasonal_cycle": [
   {
    "stage": "all seasons",
    "months": "Nov-Oct",
    "water_temp_c": "keep to <16 C water",
    "location": "same as Rainbow Trout, but deeper in summer",
    "feeding": "UNVERIFIED",
    "best_method": "same as Rainbow Trout",
    "sources": [
     "T20"
    ],
    "confidence": "Low"
   }
  ],
  "water_temp_rules": [
   {
    "season": "all_open",
    "reading": "surface",
    "if_temp_c": ">16",
    "if_temp_f": ">61",
    "then": "above preferred: go below the warm layer (deeper than Rainbow Trout)",
    "sources": [
     "T20"
    ],
    "confidence": "Low"
   },
   {
    "season": "all_open",
    "reading": "at_depth",
    "if_temp_c": "<16",
    "if_temp_f": "<61",
    "then": "fish at or just above that depth",
    "sources": [
     "T20"
    ],
    "confidence": "Low"
   },
   {
    "season": "summer",
    "reading": "surface_and_depth",
    "if_temp_c": "D>=3|1-3|<1|<0",
    "if_temp_f": "D>=5.4|1.8-5.4|<1.8|<0",
    "then": "batch 2 shared fixed rule: D>=3 layered, thermocline at/above reading depth; 1-3 weak, read deeper; <1 mixed to reading depth; <0 inverse (near ice-out/freeze-up)",
    "sources": [
     "B2-SHARED"
    ],
    "confidence": "Medium"
   }
  ],
  "rod": {
   "power": "L-ML (app value kept)",
   "action": "Fast",
   "length_ft": "UNVERIFIED",
   "line": "4-8 lb fluoro (UNVERIFIED)",
   "setup": "same as Rainbow Trout",
   "ice_setup": "same as Rainbow Trout (UNVERIFIED)",
   "trolling_setup": "same as Rainbow Trout (UNVERIFIED)",
   "sources": [],
   "confidence": "Low"
  },
  "seasons": {
   "earlyice": {
    "same_as": "Rainbow Trout.earlyice",
    "stage": "UNVERIFIED that any SK water still holds cutthroat; coach only if the owner confirms a water",
    "sources": [
     "T1"
    ],
    "confidence": "Low"
   },
   "midwinter": {
    "same_as": "Rainbow Trout.midwinter",
    "stage": "UNVERIFIED that any SK water still holds cutthroat; coach only if the owner confirms a water",
    "sources": [
     "T1"
    ],
    "confidence": "Low"
   },
   "lateice": {
    "same_as": "Rainbow Trout.lateice",
    "stage": "UNVERIFIED that any SK water still holds cutthroat; coach only if the owner confirms a water",
    "sources": [
     "T1"
    ],
    "confidence": "Low"
   },
   "spring": {
    "same_as": "Rainbow Trout.spring",
    "stage": "UNVERIFIED that any SK water still holds cutthroat; coach only if the owner confirms a water",
    "sources": [
     "T1"
    ],
    "confidence": "Low"
   },
   "summer": {
    "same_as": "Rainbow Trout.summer",
    "stage": "UNVERIFIED that any SK water still holds cutthroat; coach only if the owner confirms a water; summer: keep to <16 C water [T20]",
    "sources": [
     "T1",
     "T20"
    ],
    "confidence": "Low"
   },
   "fall": {
    "same_as": "Rainbow Trout.fall",
    "stage": "UNVERIFIED that any SK water still holds cutthroat; coach only if the owner confirms a water",
    "sources": [
     "T1"
    ],
    "confidence": "Low"
   }
  },
  "adjustments": {
   "aggressive": "gen",
   "standard": "gen",
   "finesse": "gen",
   "deadstick": "gen",
   "falling_fast": "gen",
   "falling": "gen",
   "stable": "gen",
   "rising": "gen",
   "rising_fast": "gen",
   "dawn": "gen",
   "dusk": "gen",
   "night": "gen",
   "midday": "gen",
   "bright": "gen",
   "overcast": "gen",
   "calm": "gen",
   "moderate": "gen",
   "strong": "gen",
   "windward": "gen",
   "sheltered": "gen",
   "clear": "gen",
   "stained": "gen",
   "murky": "gen"
  }
 },
 {
  "species": "Arctic Grayling",
  "overview": {
   "temp_target_c": "7.5-17 (45-63F) optimal (Alberta thermal category) [T22]; juvenile preference ~16.8 (62F) [T23]",
   "temp_tolerated_c": "adults stressed >17.2 (63F); upper incipient lethal 23-25 (73-77F) [T21]",
   "feeding_thresholds_c": "UNVERIFIED",
   "spawn_temp_c": "5-10 (41-50F); moves to spawning areas as water nears 4 (39F) [T21]",
   "spawn": "mid-May to mid-June in small tributaries, daylight [T21,T24]; SK: late May-early June in northern rapids [T25]",
   "forage": "drifting aquatic insects; terrestrial insects up to ~50% of diet; occasional small fish and eggs [T21]",
   "where_in_sk": "far north only [T4]; Lake Athabasca, Wollaston Lake, Reindeer River, Cree River, Fond du Lac River and other cool fast waters north of the Churchill River system [T25]; lakes listed include Black, Athabasca, Reindeer, Wollaston, Wapata [T4]; SaskLakes counts conflict (28 vs 53 waters) [T2,T4]; record 4 lb 5 oz, Fond du Lac River [T4,T9]",
   "sk_regs": "limit 2, only 1 over 35 cm (13.8 in); CR1 1; CR2 1 not over 35 cm; CR3 1 not over 35 cm [T1]; barbless on all CR waters [T1]; northern zone opens May 25, closes Apr 15 [T1]; no grayling-specific spawning closure found (check guide)",
   "prairie_vs_shield": "Shield rivers and lakes only",
   "ice_temp_notes": "rivers ~0 C top to bottom (batch 2 exception); overwinters in large-river side channels, backwaters, lakes, springs [T21]",
   "sources": [
    "T1",
    "T2",
    "T4",
    "T9",
    "T21",
    "T22",
    "T23",
    "T24",
    "T25"
   ]
  },
  "seasonal_cycle": [
   {
    "stage": "pre-spawn / spawn",
    "months": "mid-May to mid-June",
    "water_temp_c": "4 rising to 5-10",
    "location": "upstream into small tributaries and rapids",
    "feeding": "moderate",
    "best_method": "drift small lures/flies; season opens May 25 (north)",
    "sources": [
     "T1",
     "T21",
     "T25"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "post-spawn / summer",
    "months": "Jun-Aug",
    "water_temp_c": "7.5-17 optimal",
    "location": "mainstem pools, riffles, runs; pools below rapids",
    "feeding": "high (insect hatches)",
    "best_method": "dry flies, nymphs, #0-1 spinners",
    "sources": [
     "T21",
     "T35",
     "T36"
    ],
    "confidence": "Medium"
   },
   {
    "stage": "fall",
    "months": "Sep-Oct",
    "water_temp_c": "cooling",
    "location": "move downstream to overwintering pools (Alberta data)",
    "feeding": "UNVERIFIED",
    "best_method": "small spinners/spoons as insects slow (Low)",
    "sources": [
     "T21",
     "T46"
    ],
    "confidence": "Low"
   },
   {
    "stage": "winter",
    "months": "Nov-Apr",
    "water_temp_c": "~0 in rivers",
    "location": "side channels, backwaters, lakes, springs",
    "feeding": "UNVERIFIED",
    "best_method": "UNVERIFIED",
    "sources": [
     "T21"
    ],
    "confidence": "Low"
   }
  ],
  "water_temp_rules": [
   {
    "season": "spring",
    "reading": "surface",
    "if_temp_c": "4-5",
    "if_temp_f": "39-41",
    "then": "pre-spawn: fish moving toward tributaries and rapids; check that the northern zone is open (May 25)",
    "sources": [
     "T1",
     "T21"
    ],
    "confidence": "Medium"
   },
   {
    "season": "spring",
    "reading": "surface",
    "if_temp_c": "5-10",
    "if_temp_f": "41-50",
    "then": "spawning window in tributaries and rapids; post-spawn adults drop back to larger rivers/lakes",
    "sources": [
     "T21",
     "T25"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface",
    "if_temp_c": "7.5-17",
    "if_temp_f": "45-63",
    "then": "optimal: riffles, runs, pool heads and tails; dry flies during hatches",
    "sources": [
     "T21",
     "T22"
    ],
    "confidence": "Medium"
   },
   {
    "season": "summer",
    "reading": "surface",
    "if_temp_c": ">17.2",
    "if_temp_f": ">63",
    "then": "adults stressed: favour deeper pools and cooler inflows (direction is inference, Low); keep fish in the water if releasing",
    "sources": [
     "T21"
    ],
    "confidence": "Low"
   },
   {
    "season": "summer",
    "reading": "surface",
    "if_temp_c": ">=23",
    "if_temp_f": ">=73",
    "then": "at the upper incipient lethal range: low priority; avoid catch-and-release",
    "sources": [
     "T21"
    ],
    "confidence": "Low"
   },
   {
    "season": "summer",
    "reading": "surface_and_depth",
    "if_temp_c": "D>=3|1-3|<1|<0",
    "if_temp_f": "D>=5.4|1.8-5.4|<1.8|<0",
    "then": "lakes only: batch 2 shared fixed rule; rivers stay mixed, so use the surface rules",
    "sources": [
     "B2-SHARED"
    ],
    "confidence": "Medium"
   }
  ],
  "rod": {
   "power": "UL-L",
   "action": "Fast",
   "length_ft": "~5 ultralight spinning [T36]; fly rods common (4-weight, Low) [T47]",
   "line": "4-8 lb: sources give 6-8 lb for light spinning [T35]; app's 4-6 lb is on the light side",
   "setup": "light spinning; #0-1 straight-shaft spinners [T35]",
   "ice_setup": "not typical (UNVERIFIED)",
   "trolling_setup": "not typical (UNVERIFIED)",
   "sources": [
    "T35",
    "T36",
    "T47"
   ],
   "confidence": "Medium"
  },
  "seasons": {
   "earlyice": {
    "skipped": "no Saskatchewan or comparable source on ice fishing for grayling; overwinter habitat only (side channels, backwaters, lakes, springs) [T21]",
    "confidence": "Low"
   },
   "midwinter": {
    "skipped": "same reason as earlyice",
    "confidence": "Low"
   },
   "lateice": {
    "skipped": "same reason as earlyice",
    "confidence": "Low"
   },
   "spring": {
    "stage": "pre-spawn to spawn (mid-May to mid-June); northern zone opens May 25 [T1,T21]",
    "water_temp_c": "4 rising to 5-10",
    "depth_ft": "shallow tributaries and rapids",
    "structure": "small tributaries, rapids [T21,T25]",
    "bathymetry": "riffles",
    "bottom": "gravel (UNVERIFIED)",
    "behaviour": "territorial spawning males; daylight spawning [T24]",
    "casting": "#0-1 spinners [T35]; 1/8 oz jig + 2 in grub drifted past the fish [T37]; nymphs",
    "trolling": "not typical",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T1",
     "T21",
     "T24",
     "T25",
     "T35",
     "T37"
    ],
    "confidence": "Medium"
   },
   "summer": {
    "stage": "post-spawn in larger rivers and lakes [T21]",
    "water_temp_c": "7.5-17 optimal; stressed >17.2",
    "depth_ft": "pools and runs (depth UNVERIFIED)",
    "structure": "mainstem pools, riffles, runs [T21]; pools below rapids, current seams [T36]",
    "bathymetry": "pool tails, seams",
    "bottom": "rock, gravel",
    "behaviour": "feeds on drift and terrestrials, rises to dry flies during hatches [T21,T36]",
    "casting": "dry flies (caddis, mayfly, hoppers) and nymphs #12-16 [T38, Low]; #0-1 spinners; small spoons, jigs [T35,T36]",
    "trolling": "not typical",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T21",
     "T35",
     "T36",
     "T38"
    ],
    "confidence": "Medium"
   },
   "fall": {
    "stage": "cooling; drop downstream toward overwintering pools (Alberta) [T21]",
    "water_temp_c": "cooling",
    "depth_ft": "UNVERIFIED",
    "structure": "deeper pools (UNVERIFIED for SK)",
    "bathymetry": "UNVERIFIED",
    "bottom": "UNVERIFIED",
    "behaviour": "fewer insects later in the season [T46, Low]",
    "casting": "small spinners or spoons [T46, Low]",
    "trolling": "not typical",
    "jigging_ice": "n/a",
    "colour_notes": "UNVERIFIED",
    "sources": [
     "T21",
     "T46"
    ],
    "confidence": "Low"
   }
  },
  "adjustments": {
   "aggressive": "dry flies during hatches [T21]",
   "standard": "gen",
   "finesse": "small nymphs drifted (Low) [T38]",
   "deadstick": "gen",
   "falling_fast": "cold front: switch from dry flies to subsurface (Low) [T48]",
   "falling": "gen",
   "stable": "gen",
   "rising": "gen",
   "rising_fast": "gen",
   "dawn": "gen",
   "dusk": "gen",
   "night": "gen",
   "midday": "gen",
   "bright": "UNVERIFIED",
   "overcast": "gen",
   "calm": "gen",
   "moderate": "gen",
   "strong": "gen",
   "windward": "gen",
   "sheltered": "gen",
   "clear": "gen",
   "stained": "gen",
   "murky": "gen"
  }
 }
]
```

## 6. Sources

| ID | Source | URL |
|---|---|---|
| T1 | Saskatchewan 2026-27 Anglers Guide, Gov. of Saskatchewan, 2026 | https://pubsaskdev.blob.core.windows.net/pubsask-prod/153858/2026-27_Anglers_Guide.pdf |
| T2 | SaskLakes, Fishing in Saskatchewan (species water counts) | https://sasklakes.ca/fishing/ |
| T3 | SaskLakes, Tiger Trout in Saskatchewan | https://sasklakes.ca/fishing/tiger-trout/ |
| T4 | SaskLakes, Arctic Grayling in Saskatchewan | https://sasklakes.ca/fishing/arctic-grayling/ |
| T5 | SaskLakes, Fish Stocking in Saskatchewan | https://sasklakes.ca/fishing/stocked-waters/ |
| T6 | SWF / Saskatchewan Fish Hatchery, Stocked Waters Guide 2025 | https://swf.sk.ca/wp-content/uploads/2025/11/20252BStocked2BWaters2BGuide.pdf |
| T7 | Saskatchewan Interactive (1998), History of the Fort Qu'Appelle Fish Culture Station | https://kitcho1.github.io/SaskInteractive98/Interactive/fisheries/sport/history.html |
| T8 | SWF Master Angler catch record, cutthroat, Loch Leven | https://swf.sk.ca/catches/10733/ |
| T9 | Stacker, Record fish caught in Saskatchewan (2022) | https://stacker.com/stories/canada/saskatchewan/record-fish-caught-saskatchewan |
| T10 | Andy Goodson, Where the Trout Roam: Fort Qu'Appelle Fish Culture Station (2015) | https://andy-goodson.squarespace.com/articles/2015/6/4/where-the-trout-roam-fort-quappelle-fish-culture-station |
| T11 | Ontario Freshwater Fishes Life History Database, rainbow trout | https://www.ontariofishes.ca/fish_detail.php?FID=103 |
| T12 | Ontario Freshwater Fishes Life History Database, brown trout | https://ontariofishes.ca/fish_detail.php?FID=108 |
| T13 | Ontario Freshwater Fishes Life History Database, brook trout | https://www.ontariofishes.ca/fish_detail.php?FID=110 |
| T14 | Maine IF&W, Rainbow Trout | https://www.maine.gov/ifw/fish-wildlife/fisheries/species-information/rainbow-trout.html |
| T15 | NYSDEC, Trolling for Lake Ontario Trout and Salmon (US) | https://dec.ny.gov/things-to-do/freshwater-fishing/places-to-fish/great-lakes-niagara-river-st-lawrence-river/trolling-lake-ontario-trout-salmon |
| T16 | COSEWIC, Aurora trout status report ch. 11 (brook trout thermal behaviour) | https://www.canada.ca/en/environment-climate-change/services/species-risk-public-registry/cosewic-assessments-status-reports/aurora-trout/chapter-11.html |
| T17 | Maine IF&W, Brook Trout; and MDIFW winter ice-fishing tips (2022) | https://www.maine.gov/ifw/fish-wildlife/fisheries/species-information/brook-trout.html ; https://www.maine.gov/ifw/blogs/mdifw-blog/winter-ice-fishing-tips-targeting-specific-species |
| T18 | Connecticut DEEP, Tiger Trout | https://portal.ct.gov/DEEP/Fishing/Freshwater/Freshwater-Fishes-of-Connecticut/Tiger-Trout |
| T19 | Fish Database, Tiger Trout (Low) | https://www.fishdatabase.com/tiger-trout |
| T20 | COSEWIC, Westslope cutthroat trout status report ch. 6 and ch. 8 | https://www.canada.ca/en/environment-climate-change/services/species-risk-public-registry/cosewic-assessments-status-reports/westslope-cutthroat-trout/chapter-8.html ; .../chapter-6.html |
| T21 | Alberta Environment and Parks / ACA, Status of the Arctic Grayling in Alberta, Update 2015 | https://open.alberta.ca/dataset/a4463230-1cc2-4b2e-b465-2689b18f586e/resource/35cbc02a-4e50-479f-86fc-57846d47a50c/download/sar-statusarcticgraylingalberta-dec2015.pdf |
| T22 | Alberta Conservation Association, Redwillow Watershed oxygen and temperature report (2024) | https://ab-conservation.com/downloads/report_series/aca_project_report_2023_oxygen-temperature_redwillow_watershed_final.pdf |
| T23 | UNBC thesis, juvenile Arctic grayling temperature preference | https://unbc.arcabc.ca/_flysystem/repo-bin/2017-03/unbc_16159.pdf |
| T24 | Government of Alberta, Arctic grayling | https://www.alberta.ca/arctic-grayling |
| T25 | Saskatchewan Interactive (1998), Arctic grayling | https://kitcho1.github.io/SaskInteractive98/Interactive/fisheries/fish/types/grayling.html |
| T26 | Hooked Magazine, Unlocking Diefenbaker Rainbow | https://hookedmagazine.ca/late-fall-on-lake-diefenbaker |
| T27 | In-Fisherman, Trolling for Rainbow Trout in Still Waters (2012) | https://www.in-fisherman.com/editorial/trolling-for-rainbow-trout-in-still-waters/153613 |
| T28 | Outdoor Canada, A western take on trout (Chad St. Amand, BC) | https://www.outdoorcanada.ca/?p=35910 |
| T29 | In-Fisherman, Stocked Ice Trout Once the Ceiling Freezes | https://www.in-fisherman.com/editorial/stocked-ice-trout-ceiling-freezes/153940 |
| T30 | In-Fisherman, Ice Fishing Trout | https://www.in-fisherman.com/editorial/ice-fishing-trout/153754 |
| T31 | Minnesota DNR, Trout lake fishing tips (US) | https://dnr.state.mn.us/fishing/trout_lakes/tips.html |
| T32 | Maine IF&W, Brown Trout | https://www.maine.gov/ifw/fish-wildlife/fisheries/species-information/brown-trout.html |
| T33 | MassWildlife, Trout identification and fishing tips (US) | https://www.mass.gov/info-details/trout-identification-and-fishing-tips |
| T34 | In-Fisherman, Ice Tactics for Bulging Brown Trout | https://www.in-fisherman.com/editorial/ice-tactics-for-bulging-brown-trout/154656 |
| T35 | MidWest Outdoors, Canadian River Splendor: brook trout, grayling and Arctic char | https://midwestoutdoors.com/?p=31754 |
| T36 | Fishing Manitoba, Fishing Grayling: A Jewel of the Northern Waters | https://fishingmanitoba.com/fishing-grayling-jewel-of-the-north/ |
| T37 | Outdoor Canada, The #1 tactic for catching Arctic grayling | https://www.outdoorcanada.ca/?p=28866 |
| T38 | Take Me Fishing, 4 tips on how to catch Arctic grayling (Low) | https://takemefishing.org/blog/august-2017/4-tips-on-how-to-catch-artic-grayling |
| T39 | Michigan DNR, Brown trout (US) | https://www.michigan.gov/dnr/education/michigan-species/fish/brown-trout |
| T40 | Government of Ontario, Brook Trout | https://www.ontario.ca/page/brook-trout |
| T42 | Northwest Fishing Reports, Trolling Tactics for Trout and Kokanee (US, Low) | https://northwestfishingreports.com/Articles/Details/813 |
| T44 | SCPO, Angling Records (tiger trout record) | https://scpo.ca/?p=624 |
| T45 | Tourism Saskatchewan, What you will catch | https://www.Tourismsaskatchewan.com/things-to-do/fishing/what-you-will-catch |
| T46 | Lawrence Bay Lodge, The Arctic Grayling of Saskatchewan: Fishing Tips (Low) | https://www.lawrencebay.com/?p=6431 |
| T47 | Hatch Magazine, Fond du Lac grayling (Low) | https://www.hatchmag.com/comment/194059 |
| T48 | Scott Lake Lodge, All About Arctic Grayling (Low) | https://scottlakelodge.com/?p=25210 |

## 7. Gaps and questions for the app owner
1. **Cutthroat:** do you know any SK water that still holds them? If not, should the coach hide this species?
2. **Stocked-water list:** the coach would be far more useful with a per-water list (pond vs lake, depth, open all year). The 2026 Stocked Waters Guide and the Anglers Guide water tables could feed this.
3. **Shallow prairie ponds:** do your ponds keep cool water in July–August, or do trout go off the bite? Summer rows assume a deeper lake.
4. **Trolling speeds:** only Diefenbaker fall (2–2.5 mph) is SK-sourced; spring 1.5–2.5 mph is a US source.
5. **Brook, tiger, cutthroat rods:** no sources found; app values kept. Confirm from your own gear.
6. **Grayling:** ice and fall patterns are skipped or UNVERIFIED; do you fish them after the summer fly-in season?
7. **Grayling spawning vs the May 25 opener:** spawning runs mid-May to mid-June, so it overlaps the opener. No grayling-specific closure was found; check the water-specific tables.
8. **Source conflicts:** grayling SK water count (28 vs 53) [T2,T4]; grayling record year listed as 1966 and 1996 [T4].
