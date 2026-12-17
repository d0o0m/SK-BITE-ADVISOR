# SK Bite Advisor: Species Coaching Rulebook, Batch 1 (Walleye, Northern Pike, Yellow Perch)

> Research output for Claude Code. Bracketed numbers like [1] point to the numbered **Reference links** list at the end of this file. Short IDs like [SK-AG26] are source keys, explained in the Source ID key in section 1.

**Bottom line: aim walleye at 18–23 °C (64–73 °F) water, pike at 19–21 °C (66–70 °F) and perch at 21–24 °C (70–75 °F). Three of the app's current assumptions need fixing. The walleye range of 13–21 °C is too cool at the top end. The 29.90–30.05 inHg "peak pressure" rule has no scientific support. And the "no live bait" rule is wrong: Saskatchewan bans live fish as bait but allows Saskatchewan-origin live leeches and worms.**[1]

## TL;DR
- **Target temperatures (sourced):** walleye 18–23 °C, with 11–25 °C as usable habitat. Pike 19–21 °C; big pike move to cooler water once it passes about 20 °C. Perch 21–24 °C, with 17.6–25 °C preferred. Spawning temperatures: walleye 5.6–11.1 °C, pike 4–11 °C, perch 6.7–12.8 °C. In most of Saskatchewan, walleye and pike spawn while the season is closed.
- **Conditions:** light, water clarity and temperature have the strongest evidence. Pressure trend does not. Walleye angling data found no pressure effect (Wisconsin DNR compulsory creel on Escanaba Lake, 2003–2015; Shaw, Renik & Sass 2021, PLOS ONE). Neither did pike angling data (25 anglers on a small German lake; Kuparinen, Klefoth & Arlinghaus 2010). A 12-trial tank study of Lake Bemidji perch also found none (P = 0.55; VanderWeyst 2014). The app's pressure adjustments should be low-weight and flagged Low.
- **Regulations:** live fish can't be used as bait anywhere in Saskatchewan. Dead bait fish must be commercially frozen or preserved. Live leeches must come from Saskatchewan, and worms are allowed; the Ministry of Environment's 2026 letter to competitive anglers says live bait is prohibited "excluding leeches and worms". Barbless hooks are required only on catch-and-release (CR) waters and named lakes. The 2026-27 openers are May 5 (south), May 15 (central) and May 25 (north), so part of the `spring` row is always closed.

---

## 1. Summary

**What's covered:** full rulebooks for Walleye, Northern Pike and Yellow Perch. Each has an overview, a rod check, six season profiles, temperature-reading rules, condition adjustments and JSON.

**Main gaps:**
- Saskatchewan-specific water temperatures by month and stage are mostly UNVERIFIED. No Ministry of Environment lake temperature series was found.
- Saskatchewan thermocline depths come from a single prairie reservoir (Lake Diefenbaker). Other depths are borrowed from Minnesota.
- Open-water perch tactics (trolling speeds, casting sizes) are almost entirely UNVERIFIED.
- 12 of the app's Library links couldn't be opened directly (see Gaps).

**Confidence tally (rules in this batch):** about 38 High, 46 Medium and 41 Low, with 29 fields marked UNVERIFIED.

### Target and spawning temperatures

| Species | Target (optimal) | Preferred / habitat band | Stress / avoidance | Spawning |
|---|---|---|---|---|
| Walleye | 18–22 °C (64–72 °F) for growth; 20–23 °C (68–73 °F) preferred | 11–25 °C (52–77 °F) usable habitat | avoids >24 °C (75 °F) | 5.6–11.1 °C (42–52 °F); usually 6.7–8.9 °C (44–48 °F) |
| Northern Pike | 19–21 °C (66–70 °F) | big pike seek cooler water when it's >20 °C (68 °F) | growth stops ~28 °C (82 °F); lethal 29.4 °C (85 °F); sluggish <6 °C (43 °F) | 4–11 °C (39–52 °F) |
| Yellow Perch | 21–24 °C (70–75 °F) | 17.6–25 °C (64–77 °F) | stress >26 °C (79 °F) | 6.7–12.8 °C (44–55 °F) |

### Source ID key
SK-AG26 = Saskatchewan 2026-27 Anglers Guide (Government of Saskatchewan, 2026). SK-FAQ = Fishing Enforcement FAQ (Government of Saskatchewan, undated). HAS10 = Hasnain, Minns & Shuter, *Key Ecological Temperature Metrics for Canadian Freshwater Fishes*, CCRR-17 (Ontario Ministry of Natural Resources, 2010), as cited in ONT-CC = Ontario climate-change summary for aquatic ecosystems (Ontario government). AFS7 = *Walleye and Sauger Life History*, Ch. 7 (American Fisheries Society). HSI-W = McMahon et al., *Habitat Suitability Information: Walleye* (US Fish & Wildlife Service, 1984). LES04 = Lester et al., Trans. Am. Fish. Soc. 133:588 (2004). LRM20 = Walleye inland-lake habitat review, *Lake and Reservoir Management* (2020). CAS78 = Casselman (1978), pike environmental factors. PEAT16 = Peat et al. (2016), pike/bass thermal biology. KEE = Keeyask Aquatic Environment Supporting Volume (Manitoba Hydro, 2012). DFO-PK = DFO Pacific CSAS northern pike assessment. DFO-YP = DFO *Biological Synopsis of Yellow Perch*. DFO-HY = DFO walleye and hydroelectric development report. SHAW21 = Shaw, Renik & Sass, PLOS ONE (2021). KUP10 = Kuparinen, Klefoth & Arlinghaus, Fisheries Research (2010), with ARL17 = Arlinghaus et al., Fisheries Research (2017). KOW23 = Kowalewski, Parr & Neely, N. Am. J. Aquaculture (2023). VDW14 = VanderWeyst (2014), Bemidji State undergraduate journal. QUIG23 = Quigley et al., SN Applied Sciences (2023). FWC = Florida FWC solunar page. PNAS26 = sub-ice thermal gradients paper, PNAS (2026). CAV21 = Cavaliere et al., Limnology & Oceanography (2021). SWISS = Swiss lake-ice monitoring report (arXiv, 2020). DIEF = Lake Diefenbaker studies (AGU abstract 2011; Sadeghian et al. 2015). WOW = Water on the Web (University of Minnesota). MN-LK = Minnesota lake assessment reports (MPCA/DNR). IF-SPIN, IF-SPIKE, IF-BIGPIKE, IF-DEEP, IF-SPOON, IF-JUMBO, IF-ICEP = In-Fisherman articles on spinner rigs, summer pike, big summer pike, deep summer pike, pike spoons, jumbo perch and ice perch. GF-ICE = Game & Fish "Ice Trolling for Jumbo Perch". BP1S = Bass Pro 1Source perch ice tips. CS24 = Csanda, "Saskatchewan Smorgasbord" (MidWest Outdoors, 2024). CS17 = Csanda, "Canada's Big 5" (MidWest Outdoors, 2017). CS18 = Csanda, "Massive Canadian Northern Pike" (MidWest Outdoors, 2018). TSK-W = Tourism Saskatchewan, Wollaston pike story (2020). TSK-ARC = archived Tourism Saskatchewan ice-fishing pages. TSK-ICE = Tourism Saskatchewan ice fishing guide (2023). WR = Windrider, SK Shield ice fishing. BED = Jim Bedford, Great Lakes Angler. FW = Fishingword lure colour guide. ONX = onX Fish pressure blog. ALB = Alberta oil-sands EIA fish appendix (walleye life history). WIKI-MDG = Wikipedia, Madge Lake.

---

## 2. Shared adjustments (apply to all three species unless the species section says otherwise)

- **Barometric pressure (all trends): Low weight.** In 13 years of compulsory creel data from Escanaba Lake, Wisconsin, daily pressure change had no significant effect on walleye trip success (p = 0.122) or catch rate (p = 0.907) [SHAW21].[2] Pike catch rates showed no pressure effect in experimental angling (25 anglers on a small German lake, May–Sept 2005) [KUP10, ARL17]. A small tank trial found pressure did not change perch feeding (P = 0.55) [VDW14].[3] One Kansas study found pressure change helped explain netted male walleye broodstock catch, but that was not angling [KOW23].[4] The "falling = feed, rising_fast = lockjaw" rules come only from angler sources. **Recommendation:** keep the pressure-trend adjustments small (for example, one step slower and one lure size smaller on `rising_fast` after a cold front) and label them Low.
- **The app's "29.90–30.05 inHg = peak":** this appears only in angler blogs [ONX] and a lodge website.[5] No study supports it. Saskatchewan barometers must also report sea-level-adjusted pressure, or the band means nothing at prairie elevations (this is a reasoning point, not a sourced one).
- **Solunar:** Knight's "200 record catches, over 90% at new moon" claim is real as reported (Florida FWC repeats it), but it was a tally, not a test [FWC]. A 2023 trout study found no link between catch rate and any solunar table or moon phase [QUIG23].[6][7][8] However, walleye catch rate was higher with the moon overhead or underfoot (1.18 fish/h underfoot) [SHAW21], and pike catch rose around full and new moon [KUP10].[9][10] **Keep solunar at low weight** for walleye and pike, and give it no weight for perch (no data).
- **Light:** low light raises walleye catch [SHAW21, LES04],[11] and pike catch peaks at dusk [KUP10].[12][10] Each species section gives its own rule.
- **Catch-and-release depth:** the Anglers' Guide says to avoid catch-and-release fishing deeper than 30 ft (9 m) [SK-AG26].[1] The app should show this note whenever a recommended depth goes past 30 ft.
- **Lure colour and depth (conflict, reported rather than resolved):**

| Colour | App | Bedford [BED] | Fishingword [FW] |
|---|---|---|---|
| Red | ~15 ft | 15 ft | ~16 ft |
| Orange | ~25 ft | 20 ft | ~26 ft |
| Yellow | — | 45 ft | ~50 ft |
| Green | — | 65 ft | ~82 ft |
| Blue | — | 110 ft | ~115 ft |
| Violet | — | 70 ft | — |

  Bedford also notes that UV light reaches only about 10 ft on average and that fluorescent finishes stay bright deeper [BED].[13] All of these figures are for clear water. In stained Saskatchewan water, colours disappear much shallower (UNVERIFIED for SK waters).[14]

### Ice seasons: confirming the 0 °C / 4 °C assumption
- **Confirmed for typical lakes.** Ice-covered lakes stratify inversely, with water near 0 °C just under the ice and warmer water below, up to about 4 °C (the temperature of maximum density) [PNAS26, SWISS, WOW].[15][16] Lakes that stratify under ice average 2–4 °C over the water column [PNAS26].[17] **Confidence: High.**
- **Exception 1: large, shallow, wind-exposed lakes.** These mix right up to freeze-up and stay colder. They average below 2 °C, with only 1–2 °C near the bottom [PNAS26].[18][17] Many big prairie lakes may behave this way, but that is UNVERIFIED for any named Saskatchewan lake.
- **Exception 2: shallow Saskatchewan reservoirs.** In Buffalo Pound Lake, the median water temperature was 2.7 °C in the first 30 days of ice and 5.6 °C (range 2.6–9.9 °C) in the last 30 days [CAV21].[19] The sampling depth isn't clear, so treat it as a sign of late-winter warming, not a bottom-temperature rule.
- **Exception 3: late ice.** Sunlight through thinning ice heats a layer just below it, so the water under the ice is no longer pinned at 0 °C [SWISS].[16]
- **Exception 4: rivers and current.** These stay near 0 °C top to bottom. This is UNVERIFIED; no source was found in this batch.
- **Exception 5: winter oxygen.** Low water levels in shallow Saskatchewan prairie lakes increased under-ice anoxia and fish kills in a whole-lake experiment [ResearchGate abstract, Low].[20] This matters more for coaching than temperature does (see the species sections).

### Temperature-reading logic (open water; applies to every species)
- **Spring and fall (mixed water):** a surface reading is close to what the fish feel, so use it directly against the species' target. This is the standard dimictic-lake pattern [WOW].
- **Summer (layered water):** small and moderate lakes in the north-temperate zone mix down to about 3–7 m (10–23 ft). Large lakes mix to about 10–15 m (33–49 ft) [WOW].[21] Example thermoclines: 7–9 m (23–30 ft) in one Minnesota lake and 10–15 m (33–49 ft) in another [MN-LK].[22][23] In Lake Diefenbaker, a thermocline near 20–25 m (66–82 ft) forms only in deep embayments and not across the whole lake; it lasts from June to September and turns over in October [DIEF].[24][25][26] Lakes with a maximum depth of about 15 ft or less usually don't stratify for long (they are polymictic) [WOW, MN-LK].[21][27] **There are no sourced thermocline depths for Saskatchewan Shield lakes (UNVERIFIED).**
- **Surface + depth pair:** Diefenbaker researchers defined the thermocline as a drop of more than 0.5 °C per metre [DIEF].[24] Across a 10 ft (3 m) gap, that is about 1.5 °C (2.7 °F).
  - Surface minus a 10-ft reading **< 1.5 °C (2.7 °F)**: the top 10 ft is mixed, so any thermocline is **deeper than 10 ft**.
  - Difference **≥ 1.5 °C**: the reading depth is in or near the thermocline, so it starts **at or above** that depth.
  - Generalise to any depth d (in ft): the threshold is about 0.15 °C per ft × d. **Confidence: Medium** (a sourced definition, applied by the researcher).
  - On calm, sunny spring afternoons, the surface can be warmer than water just below it without a real thermocline forming. Treat a spring pair as "not layered yet" unless the difference holds for several days (Low; reasoning, not sourced).
- **Which published numbers are measured where:** spawning temperatures are measured in shallow water or at the surface [AFS7, KEE]. Preferred and optimum summer temperatures come from lab tests or habitat choice at whatever depth the fish occupy [HAS10, CAS78]. Lester's 11–25 °C habitat band is measured at the lake bottom [LES04].[28]

---

## 3. WALLEYE

### A. Overview
- **Target temperature:** 18–22 °C (64–72 °F) for growth (Christie & Regier, cited in [AFS7]). Preferred is 20–24 °C (68–75 °F) [AFS7], 20.6–23.2 °C (69–74 °F) [HSI-W] or 20–23 °C (68–73 °F) [ONT-CC/HAS10].[29][30][31] **Coach target: 18–23 °C (64–73 °F).** High.
- **Habitat and feeding band:** walleye use lake-bottom water from 11–25 °C (52–77 °F) where light is 8–68 lux [LES04].[32] They avoid water above 24 °C (75 °F) [HSI-W].[29] The low-end feeding threshold for adults is UNVERIFIED. Northern waters rarely go above 22 °C, so most growth there happens in a short midsummer window [AFS7].[30] The upper lethal temperature for adults is UNVERIFIED; for fry it is 31.6–33 °C [HSI-W].[29]
- **The app's "13–21 °C" range:** this is too cool at the top. The 21–23 °C water that walleye prefer would be wrongly treated as too warm. **Change it to a target of 18–23 °C, with 11–25 °C as "fishable habitat".**
- **Spawning:** walleye spawn at or just after ice break-up, normally at 6.7–8.9 °C (44–48 °F), with a documented range of 5.6–11.1 °C (42–52 °F) [AFS7, DFO-HY].[30][33] Manitoba data gives 6–11 °C [AFS7]. They spawn at night on rocky or gravel shoals, river riffles and dam faces with wave action or current [HSI-W, AFS7].[29][34] One Saskatchewan record: walleye runs out of Lac la Ronge were linked to warmer river water (Rawson 1957, cited in [DFO-HY]).[33] By the 2026-27 openers (May 5, 15 and 25), most southern walleye have probably spawned already (UNVERIFIED for any specific SK lake).
- **Forage in Saskatchewan:** UNVERIFIED in an SK source. Walleye feed mostly on fish [ALB],[35] and perch and ciscoes are key prey in the region [CS18, TSK-W].
- **Where they're found:** large prairie reservoirs such as Diefenbaker and Tobin, plus Last Mountain Lake [CS24].[36] In the north, walleye are more common in smaller lakes and in the bays and rivers of the giant lakes [CS24].[36]
- **Regulations [SK-AG26]:** the general limit is 4 walleye (sauger and saugeye count toward it), and only one may be over 55 cm (21.7 in). Many lakes have lower limits; CR1 waters allow 2 (one over 55 cm) and CR3 waters allow 1 (under 55 cm). Tobin Lake has a 55–86 cm protected slot, closes April 1 to May 14, and requires barbless hooks. Lake of the Prairies has a 45 cm maximum. Lac la Ronge is CR1 with barbless hooks.[1]
- **Prairie vs Shield:** prairie reservoirs fish like Missouri River impoundments [CS24].[36] Lester's model favours moderately turbid water (Secchi depth 1–3 m) [LES04].[37][32] Clear Shield lakes push walleye deeper during the day and make twilight more important [LES04, ALB].[11][35]
- **Ice notes:** the 0/4 °C assumption holds. Winter habitat is similar to summer habitat, except walleye avoid strong current [KEE].[38] Exception 5 (oxygen) is likely to push walleye off the bottom in shallow prairie lakes in late winter (Low).

### Seasonal cycle (Saskatchewan)

| Stage | When | Water temp | Where | Feeding | Best method | Conf. |
|---|---|---|---|---|---|---|
| Ice-out / pre-spawn | south ~Apr; far north ~June 1 (Wollaston) [TSK-W]; Madge Lake ice-off mid-Apr to early May [WIKI-MDG] | ≤5.6 °C | deeper pools below river and rocky spawning shoals [CS17] | low to moderate | **mostly closed season**; if open, vertical jig | Medium |
| Spawn | at ice break-up | 5.6–11.1 °C [AFS7] | rocky shoals and riffles at night [AFS7, CS17] | low | don't target spawners; many spawning-area closures run to May 31, June 15 or June 30 [SK-AG26] | High |
| Post-spawn → early summer | May–June | 11–18 °C (UNVERIFIED for SK) | shallow flats, current areas, weed edges | rising to high | jig; slow bottom bouncer 0.8–1.2 mph [IF-SPIN] | Medium |
| Summer stratification | July–August | surface ~19.7–21.5 °C on Lake Winnipeg (MB) [Lakehead thesis] | 10–25 ft on points and humps in fertile lakes [CS17]; above the thermocline, avoiding low oxygen (DO >3 mg/L) [HSI-W] | high at twilight [SHAW21, LES04] | troll cranks 1.5–2.5 mph; rigs and jigs | Medium |
| Fall cooling / turnover | Sept–Oct; Diefenbaker turns over in Oct [DIEF] | falling through 18 °C → ~4 °C | UNVERIFIED (consensus: back to structure edges and deeper breaks) | moderate to high (cooler air temperature linked to higher catch [SHAW21]) | jig, crank | Low |
| First ice | safe ice by late Dec [TSK-ARC] | 0–4 °C [PNAS26] | similar to summer habitat, out of current [KEE] | moderate | jig plus deadstick | Medium |
| Midwinter | January | 0–4 °C | same as first ice | low (UNVERIFIED) | finesse jig, deadstick | Low |
| Late ice | Feb–Mar; shelters off by Mar 15 south of Hwy 16 and Mar 31 north [SK-AG26] | surface layer warming [SWISS] | UNVERIFIED (shift toward pre-spawn areas) | high; late afternoon, late Feb to early Mar best [TSK-ARC] | jigging spoon plus deadstick | Low–Medium |

### Water-temperature rules (open water; surface readings override the month)
Spring and fall (mixed water; the surface reading is what the fish feel):
- **<5.6 °C (<42 °F):** pre-spawn. Check whether the water is open. Slow vertical jigging in the deeper water next to spawning areas [AFS7, CS17]. Medium.
- **5.6–11 °C (42–52 °F):** spawning window. Coach "post-spawn fish are close by". Fish slowly and avoid spawning beds and closed areas [AFS7, SK-AG26]. High.
- **11–18 °C (52–64 °F):** post-spawn, inside the usable habitat band [LES04]. Shallow flats and edges. Spinners at 0.8–1.2 mph (1.3–1.9 km/h) [IF-SPIN].[39] Medium.
- **18–23 °C (64–73 °F):** at target, so feeding is high. In spring or fall, fish the depth where you took the reading [AFS7]. High.
- **Fall, falling through 15–10 °C (59–50 °F):** UNVERIFIED feeding pattern. Low.

Summer (layered water; the surface reading tells you how deep to go):
- **Surface ≤ 22 °C (≤72 °F):** the whole upper layer is within the target, so fish structure at 10–25 ft [CS17].[40] Medium.
- **Surface 23–25 °C (73–77 °F):** the shallows are at the upper edge of the habitat band. Go deeper, to just above the thermocline [LES04, HSI-W]. Medium.
- **Surface > 25 °C (>77 °F):** past the habitat band and avoidance threshold [LES04, HSI-W]. Fish the low-light periods, or go deep but stay above water with less than 3 mg/L oxygen [HSI-W]. High.
- **At-depth reading:** 18–23 °C → "fish around this depth". Above 23 °C → go deeper. Below 18 °C in summer → go shallower, because colder water lower down usually means you've dropped below the thermocline, where oxygen may be low [HSI-W, WOW]. In spring and fall, an at-depth reading simply confirms the surface reading. Medium.
- **Surface + depth pair:** use the shared rule (a drop of 1.5 °C (2.7 °F) per 10 ft means you've reached the thermocline). Target the band from just above the thermocline up to the depth where water reaches 23 °C. Medium.

### B. Rod and line check
- **Current setting:** Medium Light–Medium power, Fast–Extra Fast action, 6–10 lb fluorocarbon, spinning.
- **Spinning (jigging and rigging):** keep it, Low (no authoritative source found). One guide recommends 10 lb braid with a 6–8 lb fluorocarbon leader, which fits the app's line range [guidepole, Low].[41] Rod length about 6 ft 6 in to 7 ft is UNVERIFIED.
- **Trolling:** 7 ft Medium rod with a line-counter reel and 10–14 lb mono or braid [guidepole, Low].[41] Bottom bouncer weight: 1 oz in 10–15 ft, 2 oz in 15–25 ft, 3 oz deeper. Leader 60 in on clean bottom, 36 in or shorter around cover [IF-SPIN, Medium].[39]
- **Ice:** rod length, power and line are UNVERIFIED for walleye.

### C. Season profiles (Walleye)

| Field | earlyice | midwinter | lateice | spring | summer | fall |
|---|---|---|---|---|---|---|
| stage | first ice | midwinter | late ice / pre-spawn | spawn (closed) → post-spawn | stratified | cooling → turnover |
| water_temp_c | 0 °C under ice → ~4 °C bottom | same | surface layer warming | 5.6–18; target 18–23 | surface 19–22+; target 18–23 just above the thermocline | falling 18 → 4 |
| depth_ft | UNVERIFIED | UNVERIFIED | UNVERIFIED | UNVERIFIED (shallow) | 10–25; shallower at twilight and night [CS17, SHAW21] | UNVERIFIED |
| structure | summer-type structure, out of current [KEE] | same | edges near spawning areas (UNVERIFIED) | rocky current areas and shoals [CS17] | long points, rocky humps [CS17] | UNVERIFIED |
| bathymetry | UNVERIFIED | UNVERIFIED | UNVERIFIED | shallow shoals | humps, point tips | UNVERIFIED |
| bottom | UNVERIFIED | UNVERIFIED | UNVERIFIED | rock and gravel [AFS7] | rock, mixed | UNVERIFIED |
| behaviour | moderate feeding, low-light bites | slowest period (Low) | heavy feeding, late afternoon [TSK-ARC] | spawning at ice-out; open season starts after it | feeds at twilight and in turbid water, holds in cover on bright days [LES04, ALB] | cooler air temperature linked to higher catch [SHAW21] |
| casting | n/a | n/a | n/a | jig and soft plastic [CS24] | jigs, crankbaits [CS24] | jig, crank (Low) |
| trolling | n/a | n/a | n/a | bottom bouncer + small blade, 0.8–1.2 mph (1.3–1.9 km/h) [IF-SPIN] | cranks 1.5–2.5 mph (2.4–4.0 km/h) [angler consensus, Low]; spinners 1.2–1.6 mph (1.9–2.6 km/h) for #3–5 blades [IF-SPIN] | UNVERIFIED |
| jigging_ice | jig + deadstick with dead or preserved bait or SK leech (weights UNVERIFIED) | finesse | spoon + deadstick | #7 Jigging Rap–style lure [CS17] | vertical jigging on humps [CS17] | jig |
| colour_notes | none sourced | — | — | — | Low: walleye cones favour red to green [fishinfo, Low] | — |
| confidence | Low | Low | Low–Medium | Medium | Medium | Low |

### D. Condition adjustments (Walleye)
- **Light (dawn, dusk, night):** go shallower and step up activity. Catch rises at low light [SHAW21], and preferred light is 8–68 lux [LES04].[42][11] High.
- **Bright midday:** go deeper or tighter to cover [ALB, LES04].[35] High.
- **Overcast:** a wider shallow window (inferred from LES04). Medium.
- **Clarity:** stained or moderately turbid water (Secchi 1–3 m) is best [LES04, LRM20]. In clear water (>3 m), go deeper and fish twilight. In murky water (<1 m), vision limits feeding [LRM20];[42] go shallower and use flash or vibration (Low). Medium.
- **Windward shore:** waves cut light, so walleye may move shallower (inferred from LES04). Medium.
- **Pressure / falling_fast:** see the shared section. No effect found [SHAW21].[2] Low.
- **Moon overhead or underfoot:** a small positive effect [SHAW21].[9] Medium.

---

## 4. NORTHERN PIKE

### A. Overview
- **Target temperature:** 19–21 °C (66–70 °F). Growth peaks at 19 °C for weight and 21 °C for length. Swimming activity peaks at 19–20 °C [CAS78]. Adults prefer 19–21 °C [PEAT16, DFO-PK].[43][44][45] High.
- **Tolerated range:** 0.1–29 °C. Growth stops at about 28 °C (82 °F), and the upper lethal limit is 29.4 °C (85 °F) [CAS78, DFO-PK].[44][45] Above 20 °C, big pike look for cooler water and follow the thermocline down [PEAT16].[43] In-Fisherman puts big pike in "mid-60s °F or less" water [IF-DEEP].[46] High.
- **Feeding thresholds:** pike are much less active below 6 °C (43 °F) than above 9 °C (48 °F). Gillnet catch in shallow lakes peaked at 15–17 °C (59–63 °F) [CAS78].[45] High.
- **Spawning:** just after ice-out, at 4–11 °C (39–52 °F), during daylight, in water under 0.5 m (20 in) deep over flooded vegetation in marshes and bays [KEE].[38] High. In the south this happens mostly during the closed season. Far north, ice-out is around June 1 [TSK-W], so spawning can overlap the season. Check the spawning closures listed in [SK-AG26].
- **Forage:** smaller walleye, perch, smaller pike, cisco and whitefish [Tourism SK pike story; CS18].[47][48] Medium.
- **Where they're found:** throughout the province. Trophy pike come from the far-north giants such as Athabasca, Tazin, Wollaston, Reindeer and Lac la Ronge, and from Tobin and Diefenbaker in the south [CS24].[36]
- **Regulations [SK-AG26]:** the general limit is 5, with only one over 75 cm (29.5 in). CR1 waters allow 3 and CR3 waters allow 1 (under 75 cm). Tobin Lake allows 4, with a 75–115 cm protected slot. Only J-hook gaffs of 1.5 m or less may be used on ice, and spears are banned.[1]
- **Prairie vs Shield:** in shallow, weedy lakes, big-pike fishing shuts down when the water warms. Deep, oxygenated lakes hold big pike below the thermocline by mid to late August [IF-SPIKE].[49] Medium.
- **Ice notes:** the 0/4 °C assumption holds. Pike survive winter oxygen as low as 0.3 mg/L and detect and avoid low-oxygen zones [CAS78].[45] In shallow prairie lakes in late winter, coach shallower, near inflows (Low; inference).

### Seasonal cycle

| Stage | When | Temp | Where | Feeding | Method | Conf. |
|---|---|---|---|---|---|---|
| Ice-out / spawn | Apr (south) to ~June (far north) | 4–11 °C [KEE] | flooded vegetation <20 in deep [KEE] | low during spawn | mostly closed | High |
| Post-spawn | opener to June | 9–17 °C | shallow bays with new weeds | high (peak catch at 15–17 °C [CAS78]) | slow spoons and spinnerbaits in cold water [Wired2Fish, Low] | Medium |
| Early summer | June–July | 17–21 °C | cabbage beds (July on Wollaston [TSK-W]) | high | cast and troll weed edges | Medium |
| Summer stratification | late July–Aug | surface >20 °C | big pike move to deep rock points, humps, and below the thermocline if oxygen is present [CS18, IF-SPIKE] | big fish moderate; small fish stay in the weeds | troll 2.5–4 mph, deep cranks, 1-oz jig + 5-in white plastic [IF-BIGPIKE, CS18] | Medium |
| Fall cooling | Sept–Oct | falling | points into bays; whitefish spawning reefs [IF-SPOON] | high ("season of heavyweights") [IF-SPOON] | heavy spoons, big baits | Medium |
| First ice / midwinter | Dec–Jan | 0–4 °C | UNVERIFIED (weed edges, consensus) | moderate | tip-ups with dead smelt or sucker [WR] | Low–Medium |
| Late ice | Feb–Mar | surface warming | UNVERIFIED | high; pike get very good in late Feb to early Mar [In-Fisherman SK ice story] | tip-ups, jigging | Medium |

### Water-temperature rules
- **Spring / fall surface < 6 °C (<43 °F):** sluggish [CAS78]. Slow, shallow, sunny bays. Fish late morning to afternoon as the sun warms the water [CS18]. High.
- **6–15 °C (43–59 °F):** increasingly active. Shallow bays. Slow-rolled spinnerbaits and spoons (Low lure source). Medium.
- **15–21 °C (59–70 °F):** peak. Weed edges, any method [CAS78]. High.
- **Summer surface > 20 °C (>68 °F):** big pike go deeper and cooler, so fish the deep weedline, then deep rock and humps; deep oxygenated lakes may push them below the thermocline [PEAT16, IF-SPIKE].[50][49] Small pike stay shallow. High/Medium.
- **Summer surface > 25 °C (>77 °F) in shallow lakes:** the big-pike bite shuts down except during brief feeding sprees ahead of fronts [IF-SPIKE].[49] Coach "fish small pike, or go to a deeper lake". Avoid long catch-and-release fights (Low; warm-water stress guidance). Medium.
- **At-depth reading:** 16–21 °C (61–70 °F) → target big pike at that depth [PEAT16]. Warmer → go deeper. Colder in summer → you're below the thermocline; check oxygen. Medium.
- **Pair:** use the shared rule. Big pike hold at or below the thermocline when oxygen is present [IF-SPIKE]. Medium.

### B. Rod and line check
- **Current setting:** Medium Heavy–Heavy power, Fast action, 15–20 lb braid + wire leader.
- **Correction (Medium):** Csanda uses a 7½ ft flippin' stick with 30 lb superline and a wire leader [CS17].[40] **Raise the braid to about 30 lb and add rod length 7–7½ ft.** The wire leader is confirmed as essential [CS17].[40]
- **Trolling:** use rod holders for solid hooksets [IF-BIGPIKE].[49] Line class is UNVERIFIED.
- **Ice:** tip-ups with large dead bait [WR].[51] Rod spec is UNVERIFIED. Bait must be commercially frozen or preserved, and smelt from Ontario, Quebec and several US states needs VHS-free proof [SK-AG26].[1] Windrider's "whole sucker minnows" must be dead in Saskatchewan.[51]

### C. Season profiles (Northern Pike)

| Field | earlyice | midwinter | lateice | spring | summer | fall |
|---|---|---|---|---|---|---|
| stage | first ice | midwinter | late ice | spawn (closed) → post-spawn | early summer → stratified | cooling, turnover |
| water_temp_c | 0–4 | 0–4 | warming under ice | 4–17; target 19–21 | big pike target 16–21, at the deep weedline or thermocline | falling |
| depth_ft | UNVERIFIED | UNVERIFIED | UNVERIFIED | 1–5 (pre/post-spawn) [Wired2Fish, Low] | 25–35+ on deep structure for big pike [Mercury, Low; IF-SPIKE ≥35 ft rockpiles] | UNVERIFIED |
| structure | weed edges (consensus, Low) | same | UNVERIFIED | shallow bays, flooded vegetation [KEE] | cabbage, deep rock points, humps [CS18] | points into bays, whitefish reefs [IF-SPOON] |
| bathymetry | UNVERIFIED | UNVERIFIED | UNVERIFIED | flats | sharp drops next to deep flats at the thermocline [IF-SPIKE] | reefs and shoals |
| bottom | weed | — | — | vegetated mud | weed, rock | rock and gravel (spawning whitefish) |
| behaviour | ambush | slower | feeding increases | spawns at 4–11 °C | big pike leave warm shallows | feeds heavily before winter |
| casting | n/a | n/a | n/a | spoons, slow spinnerbaits | spinnerbaits over cabbage, weedless spoons [IF-SPIKE, IF-DEEP] | big spoons, swimbaits |
| trolling | n/a | n/a | n/a | not typical (Low) | 3–3.5 mph (4.8–5.6 km/h) on weedlines; 2.5–4 mph (4.0–6.4 km/h) open water [IF-SPIKE, IF-BIGPIKE] | heavy deep spoons near reefs [IF-SPOON]; speed UNVERIFIED |
| jigging_ice | tip-up, dead smelt or sucker [WR] | same | same plus jigging | — | 1-oz jig + 5-in white plastic [CS18] | — |
| colour_notes | white matches cisco [CS18] | — | — | — | white | — |
| confidence | Low–Medium | Low | Medium | Medium | Medium | Medium |

### D. Condition adjustments (Northern Pike)
- **Dusk:** catch peaks [KUP10].[10][52] High.
- **Bright days in cold spring water:** better from late morning [CS18].[50] Medium.
- **Strong wind / windward shore:** catch was higher in high wind [KUP10].[10] High.
- **Cold water:** catch was higher at lower temperatures within the open-water season [KUP10].[10]
- **Pressure:** no effect found [KUP10, ARL17].[53] Low weight.
- **Heavy recent fishing:** catch drops after a lot of effort in the past two days [KUP10].[10][52] Medium.
- **Murky water:** UNVERIFIED.

---

## 5. YELLOW PERCH

### A. Overview
- **Target temperature:** 21–24 °C (70–75 °F). Preferred range is 17.6–25 °C (64–77 °F) [DFO-YP].[54][55] High.
- **Tolerated range:** stress above 26 °C (79 °F). Upper lethal limit is 26.5 °C per Scott & Crossman, or 32–33 °C per other authors; sources disagree [DFO-YP].[55] High.
- **Feeding and growth threshold:** minimum growth temperature is about 10 °C (50 °F) (Hokanson, cited in [DFO-YP]).[55] Perch stay active all winter [riverrapport technical report],[56] so the ice bite stays strong. Medium.
- **Spawning:** spring, at 6.7–12.8 °C (44–55 °F) [DFO-YP], at night or early morning, in shallows or tributaries, laying egg ribbons over weeds or brush [DFO-YP].[54][55] High.
- **Movement:** perch don't travel far. Seasonal movements tend to follow the 20 °C isotherm [DFO-YP].[55] Medium-High.
- **Forage:** aquatic insects, then small fish (including perch).[57] In winter they feed on insect larvae hatching from mud basins [IF-JUMBO, GF-ICE].[58][59] Medium.
- **Where they're found:** Last Mountain, Tobin, Diefenbaker and Rafferty/Alameda are named perch-ice waters [TSK-ICE].[60] Perch do poorly in cold, deep, nutrient-poor lakes (a general statement in a secondary summary, Low).
- **Regulations [SK-AG26]:** the general limit is 25. Many southern waters allow 10 (Buffalo Pound, Blackstrap, Condie and others). Round Lake allows 25 but only 10 over 25 cm. Perch eyes or belly from a legally kept perch can be used as bait if that fish counts toward your limit [SK-AG26].[1]
- **Prairie vs Shield:** best in fertile prairie and parkland lakes (Low).
- **Ice notes:** in midwinter, perch roam mud basins. Shallow, low-oxygen prairie lakes may push them up off the bottom (Low).

### Seasonal cycle

| Stage | When | Temp | Where | Feeding | Method | Conf. |
|---|---|---|---|---|---|---|
| Ice-out / spawn | Apr–May | 6.7–12.8 °C [DFO-YP] | shallows, weeds, brush | moderate | mostly closed season (south opens May 5) | High |
| Post-spawn / early summer | May–June | 12–20 °C | weedy flats | rising | small jigs (UNVERIFIED) | Low |
| Summer | Jul–Aug | ~20 °C isotherm [DFO-YP] | deeper edges; big schools roam deeper water [IF-JUMBO] | high | UNVERIFIED | Low–Medium |
| Fall | Sep–Oct | falling | UNVERIFIED | UNVERIFIED | UNVERIFIED | Low |
| First ice | Dec | 0–4 °C | last green weeds and shallow flats [GF-ICE, BP1S] | high | aggressive jigging, keep moving | Medium |
| Midwinter | Jan | 0–4 °C | deeper flats, mud basins; hard-to-soft bottom transitions [IF-ICEP, GF-ICE] | moderate | keep moving between holes | Medium |
| Late ice | Feb–Mar | warming | out onto basin flats as insects hatch (late Jan to March) [GF-ICE, IF-JUMBO] | high | spoon to call fish in, small jig to catch | Medium |

### Water-temperature rules
- **Spring surface 6.7–12.8 °C (44–55 °F):** spawning. Shallow weeds. Check that the season is open [DFO-YP, SK-AG26]. High.
- **10–17 °C (50–63 °F):** feeding builds above the growth threshold. Weedy flats (UNVERIFIED depths). Medium.
- **17.6–25 °C (64–77 °F):** preferred range. Feeding is high [DFO-YP]. High.
- **Summer surface > 25 °C (>77 °F):** go deeper, toward the 20–24 °C layer [DFO-YP]. Medium.
- **At-depth reading:** 20–24 °C → fish that depth. Warmer → deeper. Colder in summer → shallower [DFO-YP]. Medium.
- **Pair:** use the shared rule. Perch follow the 20 °C isotherm [DFO-YP]. Medium.

### B. Rod and line check
- **Current setting:** Ultra Light–Light power, Slow–Moderate action, 2–6 lb, ultralight spinning.
- **Open water:** keep it (Low; no source found). Rod length UNVERIFIED.
- **Ice: correction.** Use Medium-Light (plus one Medium for jumbos) with **fast to ultra-fast action**, 24–28 in [BP1S], or 18–24 in rods on 500–1000 reels [Game & Fish Northeast perch].[61][62] Medium. A slow or moderate action conflicts with both sources on ice.

### C. Season profiles (Yellow Perch)

| Field | earlyice | midwinter | lateice | spring | summer | fall |
|---|---|---|---|---|---|---|
| stage | first ice | midwinter | late ice | spawn (closed) → post-spawn | summer | fall |
| water_temp_c | 0–4 | 0–4 | warming | 6.7–20; target 21–24 | target 21–24, around the 20 °C isotherm | falling |
| depth_ft | shallow weeds (UNVERIFIED ft) | UNVERIFIED | UNVERIFIED | shallow | UNVERIFIED | UNVERIFIED |
| structure | green weeds, flats [GF-ICE] | deep flats, points, bars [BP1S] | basin flats [IF-JUMBO] | weeds, brush [DFO-YP] | deeper edges | UNVERIFIED |
| bathymetry | slow tapers near weeds [BP1S] | hard-to-soft transitions [IF-ICEP] | basin | shallows | UNVERIFIED | — |
| bottom | weed | mud / sand transitions | mud (insect hatches) | weed | UNVERIFIED | — |
| behaviour | aggressive | roaming schools | feeding on insect hatches | spawning | schools | UNVERIFIED |
| casting | n/a | n/a | n/a | small jigs (UNVERIFIED) | UNVERIFIED | UNVERIFIED |
| trolling | n/a | n/a | n/a | not typical | not typical (UNVERIFIED) | not typical |
| jigging_ice | spoon tipped with maggot or perch eye; small jigs [IF-ICEP] | same, keep moving | spoon to call, jig to catch | — | — | — |
| colour_notes | none sourced | — | — | — | — | — |
| confidence | Medium | Medium | Medium | Medium | Low | Low |

### D. Condition adjustments (Yellow Perch)
- **Time of day:** jumbos bite best from 9 am to 3 pm in winter [IF-JUMBO].[58] Medium.
- **Night:** UNVERIFIED.
- **Cold front:** shallow fish drop into depressions and basins, while deep fish are less affected [GF-ICE].[59] Medium.
- **Pressure:** no effect on feeding found [VDW14].[3] Low.
- **Clarity and wind:** UNVERIFIED.

---

## 6. Machine-readable block

```json
[
  {
    "species": "Walleye",
    "overview": {
      "temp_target_c": "18–23 (growth 18–22; pref 20–24)",
      "temp_tolerated_c": "habitat 11–25; avoids >24; adult lethal UNVERIFIED",
      "feeding_thresholds_c": "low-end UNVERIFIED; aversion >24",
      "spawn_temp_c": "5.6–11.1 (usually 6.7–8.9)",
      "spawn": "at ice-out, night, rocky shoals/riffles; mostly before opener",
      "forage": "fish, mainly perch/cisco (SK source UNVERIFIED)",
      "sk_regs": "4 (1 >55 cm); CR1 2, CR3 1 <55 cm; Tobin slot 55–86 cm, barbless, closed Apr 1–May 14; openers May 5/15/25",
      "prairie_vs_shield": "turbid prairie (Secchi 1–3 m) best; clear Shield: deeper by day, twilight bite",
      "ice_temp_notes": "0/4 °C confirmed; avoids current; shallow-lake low O2 late winter (Low)",
      "sources": ["AFS7", "HSI-W", "ONT-CC", "LES04", "SK-AG26", "KEE"]
    },
    "seasonal_cycle": [
      { "stage": "spawn", "months": "ice-out", "water_temp_c": "5.6–11.1", "location": "rocky shoals", "feeding": "low", "best_method": "closed/avoid", "sources": ["AFS7"], "confidence": "High" },
      { "stage": "post-spawn", "months": "May–Jun", "water_temp_c": "11–18", "location": "flats, current", "feeding": "high", "best_method": "jig; bouncer 0.8–1.2 mph", "sources": ["IF-SPIN", "LES04"], "confidence": "Medium" },
      { "stage": "summer", "months": "Jul–Aug", "water_temp_c": "18–23 target", "location": "10–25 ft points/humps above thermocline", "feeding": "high at twilight", "best_method": "troll/rig/jig", "sources": ["CS17", "SHAW21", "HSI-W"], "confidence": "Medium" },
      { "stage": "late ice", "months": "Feb–Mar", "water_temp_c": "0–4, warming", "location": "UNVERIFIED", "feeding": "high", "best_method": "jig+deadstick", "sources": ["TSK-ARC"], "confidence": "Low" }
    ],
    "water_temp_rules": [
      { "season": "spring", "reading": "surface", "if_temp_c": "5.6–11", "if_temp_f": "42–52", "then": "spawn window; fish slow near but not on spawning areas; check closures", "sources": ["AFS7", "SK-AG26"], "confidence": "High" },
      { "season": "spring", "reading": "surface", "if_temp_c": "11–18", "if_temp_f": "52–64", "then": "post-spawn shallows; spinners 0.8–1.2 mph", "sources": ["LES04", "IF-SPIN"], "confidence": "Medium" },
      { "season": "summer", "reading": "surface", "if_temp_c": ">25", "if_temp_f": ">77", "then": "twilight or deep above hypoxic layer", "sources": ["LES04", "HSI-W"], "confidence": "High" },
      { "season": "summer", "reading": "at_depth", "if_temp_c": "above 23", "then": "go deeper than reading depth", "sources": ["HSI-W"], "confidence": "Medium" },
      { "season": "summer", "reading": "surface_and_depth", "if": "surface minus depth >= 0.15 °C per ft of depth", "then": "thermocline at/above reading depth; fish band above it", "sources": ["DIEF"], "confidence": "Medium" }
    ],
    "rod": {
      "power": "ML–M", "action": "F–XF", "length_ft": "UNVERIFIED (~6.5–7)",
      "line": "6–10 lb fluoro or 10 lb braid + 6–8 fluoro leader", "setup": "spinning",
      "ice_setup": "UNVERIFIED",
      "trolling_setup": "7 ft M, line-counter, 10–14 lb; bouncer 1 oz/10–15 ft, 2 oz/15–25 ft",
      "sources": ["IF-SPIN", "guidepole"], "confidence": "Low"
    },
    "seasons": {
      "summer": {
        "stage": "stratified", "water_temp_c": "target 18–23 above thermocline",
        "depth_ft": "10–25, shallower at twilight", "structure": "points, rocky humps",
        "bathymetry": "hump tops/point tips", "bottom": "rock/mixed", "behaviour": "twilight/turbid feeder",
        "casting": "jigs, cranks",
        "trolling": { "speed_mph": "1.5–2.5 cranks; 1.2–1.6 spinners", "lures": "cranks, spinner rigs", "running_depth_ft": "near bottom of target band", "rig": "bottom bouncer" },
        "jigging_ice": "vertical jig", "colour_notes": "Low",
        "sources": ["CS17", "IF-SPIN", "LES04"], "confidence": "Medium"
      }
    },
    "adjustments": {
      "falling_fast": "no effect found; low weight",
      "dawn_dusk": "shallower, more active",
      "bright": "deeper/cover",
      "windward_shore": "shallower (inferred)",
      "clarity_murky": "vision-limited; flash/vibration, shallower"
    }
  },
  {
    "species": "Northern Pike",
    "overview": {
      "temp_target_c": "19–21",
      "temp_tolerated_c": "0.1–29.4; growth stops ~28",
      "feeding_thresholds_c": "sluggish <6; peak catch 15–17",
      "spawn_temp_c": "4–11",
      "spawn": "post ice-out, day, <0.5 m flooded vegetation",
      "forage": "perch, cisco, whitefish, walleye, pike",
      "sk_regs": "5 (1 >75 cm); CR1 3; CR3 1 <75 cm; Tobin slot 75–115 cm",
      "prairie_vs_shield": "shallow weedy lakes shut down warm; deep oxygenated lakes hold big pike below thermocline",
      "ice_temp_notes": "0/4 °C confirmed; tolerates 0.3 mg/L O2, avoids low O2",
      "sources": ["CAS78", "PEAT16", "KEE", "IF-SPIKE", "SK-AG26"]
    },
    "seasonal_cycle": [
      { "stage": "spawn", "months": "Apr–Jun", "water_temp_c": "4–11", "location": "flooded vegetation", "feeding": "low", "best_method": "closed", "sources": ["KEE"], "confidence": "High" },
      { "stage": "summer", "months": "late Jul–Aug", "water_temp_c": ">20 surface", "location": "deep rock/humps/below thermocline", "feeding": "moderate", "best_method": "troll 2.5–4 mph, jig", "sources": ["PEAT16", "IF-BIGPIKE", "CS18"], "confidence": "Medium" },
      { "stage": "fall", "months": "Sep–Oct", "water_temp_c": "falling", "location": "points, whitefish reefs", "feeding": "high", "best_method": "heavy spoons", "sources": ["IF-SPOON"], "confidence": "Medium" }
    ],
    "water_temp_rules": [
      { "season": "spring", "reading": "surface", "if_temp_c": "<6", "if_temp_f": "<43", "then": "sluggish; slow, sunny bays, late morning on", "sources": ["CAS78", "CS18"], "confidence": "High" },
      { "season": "summer", "reading": "surface", "if_temp_c": ">20", "if_temp_f": ">68", "then": "big pike deeper/cooler", "sources": ["PEAT16"], "confidence": "High" },
      { "season": "summer", "reading": "at_depth", "if_temp_c": "16–21", "then": "fish this depth for big pike", "sources": ["PEAT16"], "confidence": "Medium" }
    ],
    "rod": {
      "power": "MH–H", "action": "F", "length_ft": "7–7.5",
      "line": "~30 lb braid + wire leader (app 15–20 lb: raise)",
      "setup": "spinning or baitcaster",
      "ice_setup": "tip-ups, dead smelt/sucker",
      "trolling_setup": "rod holders",
      "sources": ["CS17", "WR", "IF-BIGPIKE"], "confidence": "Medium"
    },
    "seasons": {
      "summer": {
        "stage": "stratified", "water_temp_c": "16–21 deep", "depth_ft": "25–35+",
        "structure": "cabbage, deep rock points, humps", "bathymetry": "sharp drops at thermocline",
        "bottom": "weed/rock", "behaviour": "big pike leave warm shallows",
        "casting": "spinnerbaits, weedless spoons",
        "trolling": { "speed_mph": "3–3.5 weedline; 2.5–4 open", "lures": "spoons, deep cranks", "running_depth_ft": "at thermocline", "rig": "rod holder" },
        "jigging_ice": "n/a", "colour_notes": "white (cisco)",
        "sources": ["IF-SPIKE", "IF-BIGPIKE", "CS18"], "confidence": "Medium"
      }
    },
    "adjustments": {
      "falling_fast": "no effect found",
      "dawn_dusk": "dusk peak",
      "bright": "cold water: late morning better",
      "windward_shore": "higher catch in wind",
      "clarity_murky": "UNVERIFIED"
    }
  },
  {
    "species": "Yellow Perch",
    "overview": {
      "temp_target_c": "21–24",
      "temp_tolerated_c": "pref 17.6–25; stress >26; lethal 26.5–33",
      "feeding_thresholds_c": "growth min ~10",
      "spawn_temp_c": "6.7–12.8",
      "spawn": "spring, night, shallows/tributaries over weeds/brush",
      "forage": "insects, small fish; winter mud-hatch larvae",
      "sk_regs": "25; many southern waters 10; eyes/belly of kept perch legal bait",
      "prairie_vs_shield": "fertile prairie lakes (Low)",
      "ice_temp_notes": "0/4 °C confirmed; active all winter",
      "sources": ["DFO-YP", "SK-AG26", "IF-JUMBO"]
    },
    "seasonal_cycle": [
      { "stage": "spawn", "months": "Apr–May", "water_temp_c": "6.7–12.8", "location": "shallow weeds", "feeding": "moderate", "best_method": "closed", "sources": ["DFO-YP"], "confidence": "High" },
      { "stage": "midwinter", "months": "Jan", "water_temp_c": "0–4", "location": "mud basins, hard/soft transitions", "feeding": "moderate", "best_method": "mobile jigging", "sources": ["IF-ICEP", "GF-ICE"], "confidence": "Medium" },
      { "stage": "late ice", "months": "Feb–Mar", "water_temp_c": "warming", "location": "basin flats", "feeding": "high", "best_method": "spoon + jig", "sources": ["GF-ICE", "IF-JUMBO"], "confidence": "Medium" }
    ],
    "water_temp_rules": [
      { "season": "spring", "reading": "surface", "if_temp_c": "6.7–12.8", "if_temp_f": "44–55", "then": "spawning shallows; check season", "sources": ["DFO-YP", "SK-AG26"], "confidence": "High" },
      { "season": "summer", "reading": "at_depth", "if_temp_c": "20–24", "then": "fish this depth", "sources": ["DFO-YP"], "confidence": "Medium" }
    ],
    "rod": {
      "power": "UL–L open water; ML (+M) ice",
      "action": "open UNVERIFIED; ice fast–ultra-fast",
      "length_ft": "ice 1.5–2.3",
      "line": "2–6 lb", "setup": "ultralight spinning",
      "ice_setup": "24–28 in ML fast",
      "trolling_setup": "not typical",
      "sources": ["BP1S"], "confidence": "Medium"
    },
    "seasons": {
      "lateice": {
        "stage": "late ice", "water_temp_c": "warming", "depth_ft": "UNVERIFIED",
        "structure": "basin flats", "bathymetry": "basin", "bottom": "mud",
        "behaviour": "insect-hatch feeding", "casting": "n/a",
        "trolling": { "speed_mph": "n/a", "lures": "n/a", "running_depth_ft": "n/a", "rig": "n/a" },
        "jigging_ice": "spoon to call, small jig/maggot or perch eye",
        "colour_notes": "none sourced",
        "sources": ["IF-JUMBO", "GF-ICE", "IF-ICEP"], "confidence": "Medium"
      }
    },
    "adjustments": {
      "falling_fast": "no effect found",
      "dawn_dusk": "winter jumbos 9am–3pm",
      "bright": "UNVERIFIED",
      "windward_shore": "UNVERIFIED",
      "clarity_murky": "UNVERIFIED"
    }
  }
]
```

> Note for the developer: the JSON block is a condensed version. It includes only the seasons and rules shown above (for example, one `seasons` entry per species). The Markdown tables in sections 3–5 are the complete content and should be treated as the source of truth for the other seasons.

---

## 7. Gaps and questions for the app owner

1. **Bait rule: correct the app.** Live fish are banned. Dead bait fish must be commercially frozen or preserved, with VHS-free proof for some origins. Live leeches must come from Saskatchewan. Frogs, salamanders and crayfish are banned. Nightcrawlers, mealworms and waxworms may be brought into Saskatchewan [SK-AG26, SK-FAQ]. **Suggested wording:** "No live fish. Dead or preserved bait, artificial lures, SK-origin leeches and worms."
2. **Barbless hooks are not province-wide.** They're required on CR waters, Lake of the Prairies, Athapapuskow, Tobin and Lac la Ronge [SK-AG26]. Ice fishing allows 2 lines; open water allows 1.
3. **Closed periods for the `spring` row:** the season is closed April 1 to May 4 (south), April 1 to May 14 (central) and April 16 to May 24 (north), plus water-specific spawning closures [SK-AG26].
4. **Couldn't open (the tool rejected the URL or it never came up in search):** both official saskatchewan.ca pages (the official 2026-27 guide PDF was used instead), solunarforecast.com, the Mack's Lure articles (×2), tides4fishing, virtualangling (Brosdahl), outdoorsfirst, inthespread, fix.com, si.com, verticaljigsandlures, ncresort, northhuntfishclub and the Wikipedia solunar page. Bedford, Csanda, the Tourism SK ice guide and Windrider were seen in search results only.
5. **Owner knowledge needed:**
   - typical summer thermocline depths on your lakes;
   - ice-on and ice-off dates by region;
   - open-water perch patterns;
   - walleye ice depths and jig weights;
   - whether big prairie lakes like Last Mountain run below 2 °C under the ice.

---

## Reference links (numbered marks used above)

1. Saskatchewan 2026-27 Anglers Guide (PDF) — https://publications.saskatchewan.ca/api/v1/products/128321/formats/153858/download
2. fishing.info, barometric pressure — https://fishing.info/techniques/conditions/barometric-pressure/
3. VanderWeyst 2014, Bemidji State — https://pines.bemidjistate.edu/j-earth-life-sci/50/
4. Kowalewski, Parr & Neely 2023, N. Am. J. Aquaculture — https://onlinelibrary.wiley.com/doi/abs/10.1002/naaq.10292
5. onX Fish, barometric pressure — https://www.onxmaps.com/fish/blog/how-barometric-pressure-affects-fishing-times
6. fishing.info, moon phase — https://fishing.info/techniques/conditions/moon-phase/
7. SciProfiles (Quigley et al.) — https://sciprofiles.com/profile/1109264
8. DOAJ (Quigley et al. 2023) — https://doaj.org/article/90e34b295b8a4d1b833e9a0fac84f226
9. Shaw, Renik & Sass 2021, PLOS ONE — https://journals.plos.org/plosone/article?id=10.1371%2Fjournal.pone.0257882
10. Kuparinen et al., ScienceDirect author page — https://www.sciencedirect.com/author/16029152600/anna-k-kuparinen
11. Walleye Habitat Management and Research Needs — https://www.researchgate.net/publication/267877057_Walleye_Habitat_Management_and_Research_Needs
12. PMC article (PMC8483380) — https://pmc.ncbi.nlm.nih.gov/articles/PMC8483380/
13. Jim Bedford, Lure Visibility, Great Lakes Angler — https://www.glangler.com/blogs/articles/lure-visibility
14. Master Fishing Mag, turbidity and lure visibility — https://masterfishingmag.com/water-turbidity-lure-visibility/
15. Biology Insights, ice density and aquatic life — https://biologyinsights.com/how-the-density-of-solid-water-ice-affects-aquatic-life/
16. Swiss lake-ice monitoring report (arXiv 2020) — https://arxiv.org/pdf/2008.00512
17. PNAS 2026, sub-ice thermal gradients — https://www.pnas.org/doi/full/10.1073/pnas.2600502123
18. PNAS 2026 (PDF) — https://www.pnas.org/doi/pdf/10.1073/pnas.2600502123
19. Cavaliere et al. 2021, Limnology & Oceanography — https://aslopubs.onlinelibrary.wiley.com/doi/full/10.1002/lno.11687
20. Whole-lake winter drought experiment, shallow lakes — https://www.researchgate.net/publication/225432185_A_Whole-Lake_Experiment_to_Determine_the_Effects_of_Winter_Drought_on_Shallow_Lakes
21. Water on the Web, stratification — https://waterontheweb.org/under/lakeecology/05_stratification.html
22. Minnesota DNR SLICE fact sheet — https://files.dnr.state.mn.us/fish_wildlife/fisheries/slice/fact-sheets/wq-slice11-0413.pdf
23. Minnesota Legislative Reference Library lake report — https://www.lrl.mn.gov/docs/2009/other/090464.pdf
24. Lake Diefenbaker sampling stations (ResearchGate) — https://www.researchgate.net/figure/A-map-of-sampling-stations-in-Lake-Diefenbaker-Saskatchewan-Canada-The-reservoir-was_fig1_280234681
25. Lake Diefenbaker AGU abstract 2011 — https://ui.adsabs.harvard.edu/abs/2011AGUFM.B51F0464S/abstract
26. Lake Diefenbaker temperature model — https://www.researchgate.net/publication/284016985_Lake_Diefenbaker_temperature_model
27. MPCA lake assessment report — https://www.pca.state.mn.us/sites/default/files/wq-lar41-0110b.pdf
28. Lester et al. 2004 (PDF) — https://jamieschmale.ca/walleye/2004_Lester.pdf
29. McMahon et al. 1984, HSI Walleye (USFWS) — https://www.arlis.org/docs/vol1/AK_Heritage/FWS/OBS/82/FWS-OBS-82-10-56.pdf
30. AFS, Walleye and Sauger Life History, Ch. 7 — https://fisheries.org/docs/books/55065P/7.pdf
31. Ontario climate change and aquatic ecosystems — https://files.ontario.ca/environment-and-energy/aquatics-climate/stdprod_088243.pdf
32. Lester et al. 2004, Trans. Am. Fish. Soc. — https://academic.oup.com/tafs/article/133/3/588/7888567
33. DFO walleye and hydroelectric development — https://waves-vagues.dfo-mpo.gc.ca/Library/58359.pdf
34. Alberta Conservation Assoc., South Heart River Walleye Project — https://www.ab-conservation.com/downloads/report_series/South-Heart-River-Walleye-Project-2004.pdf
35. Alberta EIA fish appendix — https://open.alberta.ca/dataset/9625726c-66b5-4673-954a-8e96b67b6637/resource/7563076a-8721-4db2-a055-11daf8332791/download/volume-4-appendices-part-1.pdf
36. Csanda, Saskatchewan Smorgasbord (MidWest Outdoors) — https://midwestoutdoors.com/fishing/saskatchewan-smorgasbord/
37. University of Toronto thesis — https://utoronto.scholaris.ca/server/api/core/bitstreams/b11dabee-9f18-49f0-9641-ba0c389d6e8a/content
38. Keeyask Aquatic Environment Supporting Volume — https://keeyask.com/wp-content/uploads/2012/07/5.-Keeyask-AE-SV-Fish-Community_appendices-5A-5B-and-5C_7-o.pdf
39. In-Fisherman, Spinner Rigs for More Walleye — https://www.in-fisherman.com/editorial/spinner-rigs-for-more-walleye/154500
40. Csanda, Canada's Big 5 (MidWest Outdoors) — https://midwestoutdoors.com/destinations/canadas-big-5-primary-patterns-pike-walleyes-trout-smallmouths-muskies/
41. Guidepole, How to Catch Walleye — https://guidepole.com/guides/how-to-catch-walleye
42. Lake and Reservoir Management 2020 — https://www.tandfonline.com/doi/full/10.1080/10402381.2019.1697771
43. Peat et al. 2016, pike/bass thermal biology — https://www.fecpl.ca/wp-content/uploads/2016/09/Peat2016CompThermalPikeBass.pdf
44. DFO northern pike assessment — https://waves-vagues.dfo-mpo.gc.ca/library-bibliotheque/343573.pdf
45. Casselman 1978 (EurekaMag) — https://eurekamag.com/research/020/935/020935404.php
46. In-Fisherman, Deep Summer Pike — https://www.in-fisherman.com/editorial/deep-summer-pike/155967
47. Tourism Saskatchewan, Catch a Trophy Pike — https://www.tourismsaskatchewan.com/blog/2020/01/13/catch-a-trophy-pike
48. Tourism Saskatchewan, In Between for Pike — https://fishhunt.tourismsaskatchewan.com/stories/2020/01/13/in-between-for-pike
49. In-Fisherman, Big Pike Don't Disappear in Summer — https://www.in-fisherman.com/editorial/big-pike-dont-disappear-in-summer-they-move-here/559738
50. Csanda, Massive Canadian Northern Pike (MidWest Outdoors) — https://midwestoutdoors.com/fishing/massive-canadian-northern-pike-fishing/
51. Windrider, SK Shield ice fishing — https://windrider.com/blogs/tips-and-tricks/saskatchewan-ice-fishing-trophy-pike-walleye-on-northern-shield-lakes
52. In-Fisherman, tournament mortality and catch rates — https://www.in-fisherman.com/editorial/tournament-mortality-catch-rates-old/489156
53. Arlinghaus et al. 2017, Fisheries Research — https://www.sciencedirect.com/science/article/abs/pii/S0165783616303022
54. JungleDragon, Yellow Perch — https://www.jungledragon.com/specie/2868/yellow_perch.html
55. DFO, Biological Synopsis of Yellow Perch — https://waves-vagues.dfo-mpo.gc.ca/Library/337848.pdf
56. River Rapport, Yellow Perch technical report — https://riverrapport.ca/wp-content/uploads/2023/11/Technical-Report-Yellow-Perch-V7-Technical-Report.pdf
57. TackleShare, Yellow Perch — https://www.tackleshare.com/resources/yellow-perch/
58. In-Fisherman, Finding Jumbo Perch — https://www.in-fisherman.com/editorial/finding-jumbo-perch/154662
59. Game & Fish, Ice Trolling for Jumbo Perch — https://www.gameandfishmag.com/editorial/ice-trolling-jumbo-perch/514582
60. Tourism Saskatchewan, Guide to Ice Fishing — https://fishhunt.tourismsaskatchewan.com/stories/2023/02/15/guide-to-ice-fishing-in-saskatchewan
61. Game & Fish, Northeast Perch Ice Fishing — https://www.gameandfishmag.com/editorial/northeast-perch-ice-fishing/517370
62. Bass Pro 1Source, Perch Ice Fishing Tips — https://1source.basspro.com/news-tips/ice-fishing/7600/perch-ice-fishing-tips-and-strategies
