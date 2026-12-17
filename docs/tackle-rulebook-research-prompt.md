# Research brief: Species Coaching Rulebook for SK Bite Advisor

## Your role
You are a fisheries research assistant. You are building a sourced, species-by-species coaching rulebook for a Saskatchewan (Canada) freshwater fishing app. A developer will later turn your rulebook into app logic, and the app owner (an experienced Saskatchewan angler) will review every rule first. **Accuracy and sourcing matter more than completeness.** A gap that is clearly marked is better than a confident guess.

## The app this is for
SK Bite Advisor is a personal fishing app used in Saskatchewan year-round, on open water and through the ice. Its new **Targeting Coach** will work like this:
1. The angler picks a species.
2. The app already knows the current conditions: season, time of day (from sunrise and sunset), barometric pressure trend, cloud cover, wind, and an overall "bite mood".
3. The coach shows, for that species and those conditions: target depth, structure, bathymetric feature, bottom type, lure colour, rod setup, and lure choices by method (casting, trolling with speed, and jigging or ice fishing).

Your rulebook supplies the knowledge behind step 3.

## Species: all 18 Saskatchewan record species
Walleye, Northern Pike, Yellow Perch, Lake Trout, Lake Whitefish, Burbot, Arctic Grayling, Brook Trout, Brown Trout, Rainbow Trout, Sauger, Splake, Lake Sturgeon, Channel Catfish, Cutthroat Trout, Tiger Trout, Largemouth Bass, Common Carp.

**Work in batches.** Do the "SK Big 3" first and in full: **Walleye, Northern Pike, Yellow Perch**. Then stop and deliver. The other 15 species follow in later batches with the same format.

## Seasons (use exactly these six)
| Key | Months | Water |
|---|---|---|
| `earlyice` | Nov–Dec | ice |
| `midwinter` | Jan | ice |
| `lateice` | Feb–Mar | ice |
| `spring` | Apr–Jun | open (ice-out to early summer) |
| `summer` | Jul–Aug | open |
| `fall` | Sep–Oct | open |

Ice-on and ice-off dates vary across Saskatchewan's north–south range. Where timing matters, describe the season by water temperature or stage (for example "pre-spawn", "post-spawn", "turnover") as well as by month.

## Seasonality and target water temperature (required for every species)
Water temperature drives where fish are and how they feed, often more than the calendar does. For every species, research and report:

1. **Temperature preferences,** each in °C (°F), with a source:
   - **Optimal or preferred range:** where the species feeds and grows best. This is the **target temperature** the coach will tell anglers to look for.
   - **Tolerated range:** where it can live but is stressed or sluggish.
   - **Spawning temperature:** the water temperature that triggers spawning.
   - **Feeding thresholds,** if documented: the temperature below or above which feeding slows sharply.

2. **The seasonal cycle in Saskatchewan waters,** stage by stage: ice-out, pre-spawn, spawn, post-spawn, early summer, summer stratification, late summer, fall cooling, fall turnover, first ice, midwinter, late ice. For each stage that applies to the species, give:
   - typical water temperature at that stage in Saskatchewan lakes or rivers, and roughly when it happens (south vs north of the province if they differ);
   - where the species goes **to stay in its target temperature:** shallow vs deep, the thermocline, springs or inflows, current. In summer especially, say whether it holds at, above or below the thermocline, and how deep the thermocline typically sets up in Saskatchewan lakes;
   - feeding level at that stage: high, moderate or low, and why;
   - how the stage changes the best method: casting, trolling or jigging.

3. **Rules for water temperature readings (open water only).** The app can't measure water temperature itself. On open water the angler may type in a reading, in °C or °F (most boat transducers show °F; the app converts), so write every rule in °C with °F in brackets. A reading comes with an optional depth:
   - **No depth given:** a **surface** reading, from a fish finder's transducer or a thermometer at the boat. This will be the most common case.
   - **Depth given** (the app suggests 10 ft; any depth is allowed): a reading taken with a thermometer on a line or a downrigger probe.
   - The angler may give a surface reading, a reading at depth, or both.

   Write, for each species:
   - **Surface rules:** "if the surface water is X–Y °C (X–Y °F), then …" for stage, depth or location, speed, and method. When a reading is given, these take priority over the month-based season.
   - **Rules for a reading at depth:** how to compare it with the species' target temperature. For example, in summer: reading in the target range → "fish around that depth"; warmer than target → go deeper; colder → go shallower. Say how this differs in spring and fall.
   - **Rules for a surface + depth pair:** what the difference between the two says about whether the lake has layered yet, and whether the thermocline is likely above or below the reading depth. Two readings can't locate the thermocline exactly, so describe direction ("deeper than 15 ft"), not a precise depth.
   - **For each open-water season, explain how surface temperature relates to the temperature at the depth the species prefers.** Spring and fall water is fairly evenly mixed, so surface is close to what fish feel. In summer the lake layers, so a warm surface reading mostly tells the angler how deep to go (where the target temperature sits, relative to the thermocline). Give typical Saskatchewan thermocline depths where sources allow.
   - Note which published temperatures are surface measurements and which are measured at depth (e.g. spawning temperatures are usually shallow or surface; preferred summer temperatures are often at depth).

   **Ice seasons (`earlyice`, `midwinter`, `lateice`): no temperature input.** The app will assume the usual winter layering, about 0 °C just under the ice and about 4 °C near the bottom (fresh water is densest near 4 °C), and show that as a note. Coaching on ice goes by stage and conditions, not a reading. So:
   - **Don't write temperature-reading rules for ice seasons.**
   - **Confirm the 0 °C / 4 °C assumption** with a source.
   - **List the exceptions** an angler should know about, with sources: for example shallow prairie lakes that can be colder than 4 °C near the bottom, rivers and current areas that stay near 0 °C top to bottom, and late-ice changes from meltwater and sunlight through thinning ice.
   - Say whether any of those exceptions should change the coaching for a species (e.g. where it holds in a shallow lake in midwinter).

4. **Prairie vs Shield waters.** Where sources show that warmer, shallower prairie lakes and clear, cold northern Shield lakes run on different schedules or temperatures, say so.

5. Mark anything without a sourced number as `UNVERIFIED`. Don't estimate temperatures.

## Conditions the app can detect (the shared adjustments)
- **Bite mood:** `aggressive`, `standard`, `finesse` or `deadstick`, worked out from the app's overall bite rating.
- **Pressure trend over the last 3 hours:** `falling_fast`, `falling`, `stable`, `rising` or `rising_fast`.
- **Light:** `dawn`, `dusk`, `night`, `midday`; sky `bright` (<30% cloud) or `overcast` (≥60% cloud).
- **Wind:** calm, moderate or strong (km/h), and windward vs sheltered shore.
- **Inputs the angler may add:** water clarity (`clear`, `stained`, `murky`) and, on open water only, an optional water temperature in °C or °F (most boat transducers show °F; the app converts) with an optional depth (blank = surface). On ice there's no temperature input: the app assumes about 0 °C under the ice and about 4 °C near the bottom.

## Saskatchewan rules to respect (verify against the current Saskatchewan Anglers' Guide)
- **No live bait fish.** Recommend artificial lures, or dead or preserved bait, only. The app currently assumes "no live bait; dead bait, artificial lures and preserved bait only". Confirm or correct this, and note any exceptions (for example leeches or worms) with the source.
- **Check hook rules** (for example whether barbless hooks are required) and any species-specific rules: catch-and-release-only species, sturgeon rules, size or possession limits, closed spring seasons by zone.
- **Never recommend targeting a species during its closed season.** If a season row falls in a common closure period, say so in that row.

## Units
Length in inches. Depth in feet. Weight in pounds. Line in lb test. Trolling speed in mph (add km/h in brackets). Water temperature in °C, with °F in brackets.

## What to produce for each species
### A. Species overview (once per species)
- **Target (optimal) water temperature,** plus the tolerated range and any feeding thresholds (°C, with °F), with sources. See "Seasonality and target water temperature".
- Spawning: timing, water temperature, and habitat.
- **Seasonal cycle:** the stage-by-stage table described in "Seasonality and target water temperature".
- **Water temperature rules:** "if X–Y °C then …" rules for when the angler enters a reading.
- Main forage in Saskatchewan waters.
- Where the species is found in Saskatchewan (lake types, rivers, notable waters), if documented.
- Saskatchewan regulations that affect how it's fished (from the Anglers' Guide).

### B. Season profile: one per applicable season (6 per species, or fewer if the species isn't realistically fished in a season, with the reason)
| Field | Content |
|---|---|
| `stage` | the seasonal stage(s) this period covers, e.g. "post-spawn → early summer" |
| `water_temp_c` | typical Saskatchewan water temperature in this season, and the species' **target temperature**, with where to find that temperature (e.g. "just above the thermocline, 18–25 ft") |
| `depth_ft` | typical range, e.g. "12–22", plus how it shifts by time of day |
| `structure` | e.g. rocky point, weed edge, basin flat, river current seam |
| `bathymetry` | e.g. inside turn, saddle, steep break, gradual taper, mid-lake hump |
| `bottom` | rock or gravel, sand, mud, weed, mixed |
| `behaviour` | 1–3 sentences: what the fish is doing and why |
| `casting` | lures (type and size), retrieve style and speed |
| `trolling` | speed range in mph, lures, running depth, rig (e.g. bottom bouncer + spinner, crankbait on leadcore or snap weights). Use "not typical" if trolling isn't a normal method in that season |
| `jigging_ice` | lures, jig weights, cadence or jigging style; tip-up or deadstick setups for ice seasons |
| `colour_notes` | species-specific colour tendencies, if sourced (the app already handles general light loss with depth) |
| `sources` | the source IDs supporting this row (see sourcing rules) |
| `confidence` | High, Medium or Low (see below) |

### C. Condition adjustments (once per species)
For each condition above, describe how it changes that species' depth, location, speed, lure size or colour. Example: "falling_fast pressure: move 5–10 ft deeper, slow down, downsize". Give a source for each. If an adjustment is the same for most species, say "same as general" and give it once in a shared section.

### D. Rod and line check
The app currently recommends the following. Confirm each value, or suggest a correction with a source:
- **Walleye:** Medium Light – Medium power, Fast – Extra Fast action, 6–10 lb fluorocarbon, spinning.
- **Northern Pike:** Medium Heavy – Heavy power, Fast action, 15–20 lb braid + wire leader, spinning or baitcaster.
- **Yellow Perch:** Ultra Light – Light power, Slow – Moderate action, 2–6 lb mono or fluoro, ultralight spinning.

(The other 15 species' current setups will be provided with their batch.) Add rod length, and separate setups for trolling and ice fishing where they differ.

## Sources already in the app (start here)
The app's **Library** tab already cites these sources, and its **Refs** tab links to the official regulation pages. **Read each one first,** use what holds up, and cite it with a source ID like any other source.

These are starting points, not proof. Most Library links are tackle-company blogs or general fishing sites. Rate what you take from them by the confidence rules below, and confirm their key claims against stronger sources where you can.

Specifically:
- Check the specific numbers the app repeats from them: Knight's "200 record catches, over 90% during new moon"; pressure of "29.90–30.05 inHg" as peak; walleye's optimal range of "13–21 °C".
- The app's colour rule says red fades by about 15 ft and orange by about 25 ft. Jim Bedford's article gives red 15 ft, orange 20 ft, yellow 45 ft, green 65 ft, blue 110 ft and violet 70 ft. Report any conflicts between sources rather than picking one silently.
- If a link is dead or the page doesn't support what the app says about it, list it under "Gaps and questions".

**Official (Refs tab): use these for every regulation point**
- Saskatchewan Anglers' Guide: https://www.saskatchewan.ca/residents/parks-culture-heritage-and-sport/hunting-trapping-and-angling/angling/regulations
- Season Dates & Limits: https://www.saskatchewan.ca/residents/parks-culture-heritage-and-sport/hunting-trapping-and-angling/angling/season-dates-and-limits

**Solunar theory** (the app's bite rating uses solunar periods; note any species-specific evidence)
- Solunar Theory — Overview (Wikipedia): https://en.wikipedia.org/wiki/Solunar_theory
- Knight's Original Solunar Research: https://solunarforecast.com/solunartheory.aspx
- Evolution of Solunar Tables (Mack's Lure): https://mackslure.com/blogs/mack-attack/evolution-of-the-solunar-tables-theory-for-fishing
- Major vs. Minor Periods Explained: https://tides4fishing.com/solunar-tables/solunar-theory

**Barometric pressure and fish behaviour**
- Barometric Pressure & the Swim Bladder (Brian Brosdahl): https://virtualangling.com/fish/walleye/barometric-pressure-what-it-means-for-fish-and-fishing/
- Walleyes and Weather, by an NWS meteorologist: https://www.outdoorsfirst.com/walleye/article/walleyes-and-weather/
- Pressure Science for Fall & Winter Walleye (Mack's Lure): https://mackslure.com/blogs/mack-attack/the-science-of-barometric-pressure-on-fall-winter-walleye
- Weather Patterns & Fish Behaviour (species-specific pressure responses): https://inthespread.com/blog/weather-patterns-fishing-how-barometric-pressure-affects-fish-behavior-346

**Lure colour and light**
- View From Below: How Lures Look Underwater: https://www.fix.com/blog/view-from-below-lures-underwater/
- Lure Color Science: Depth & Visibility Guide (includes tannin-stained water): https://fishingword.com/newbie-guide/lure-color-science-underwater-visibility/
- Lure Visibility, Jim Bedford, Great Lakes Angler: https://www.glangler.com/blogs/articles/lure-visibility
- How Fish See Underwater, spectral science: https://masterfishingmag.com/how-do-fish-see-underwater/

**Walleye vision and biology**
- Why Walleye Eyes Glow (tapetum lucidum): https://www.si.com/onsi/fishing/freshwater/why-walleye-eyes-glow-catch-more-fish
- Walleye Vision, Temperature & Weather: https://verticaljigsandlures.com/blogs/walleye-fishing/walleye-and-weather-whats-the-deal

**Saskatchewan fishing** (most useful for SK-specific seasonal patterns, and for Shield vs prairie lakes)
- Tourism Saskatchewan, Ice Fishing Guide: https://fishhunt.tourismsaskatchewan.com/stories/2023/02/15/guide-to-ice-fishing-in-saskatchewan
- Trophy Pike & Walleye on Northern Shield Lakes (Windrider): https://windrider.com/blogs/tips-and-tricks/saskatchewan-ice-fishing-trophy-pike-walleye-on-northern-shield-lakes
- Saskatchewan Smorgasbord, Dave Csanda, MidWest Outdoors: https://midwestoutdoors.com/fishing/saskatchewan-smorgasbord/
- Northern SK Walleye Behaviour, Spring to Fall: https://www.ncresort.com/fishing.html
- Saskatchewan Ice Fishing — Lakes, Gear & Tips (includes burbot night tactics): https://northhuntfishclub.com/%F0%9F%8E%A3-saskatchewan-ice-fishing-guide/

**Ice safety** (out of scope for coaching rules, but mention it if a season profile involves early or late ice)
- Canada Ice Fishing Safety Guide: https://canadafever.com/complete-guide-to-ice-fishing-in-canada/

## Sourcing rules (most important)
1. **Every factual rule needs a source.** Give each source a short ID (e.g. `[S1]`) and list all sources at the end with title, author or organisation, year and URL.
2. **Preferred sources, in order:**
   1. Government fisheries agencies: Saskatchewan Ministry of Environment and the Saskatchewan Anglers' Guide; Manitoba, Alberta and Ontario fisheries pages; Fisheries and Oceans Canada.
   2. Peer-reviewed fisheries science and university extension material, e.g. temperature preferences, habitat use, seasonal movement.
   3. Established angling publications with named authors, such as In-Fisherman, Outdoor Canada and Ontario Out of Doors, for tactics like trolling speeds, retrieves and lure choice.
   4. General angler consensus, only when nothing better exists. Mark it clearly.
3. **Confidence:**
   - **High:** government or peer-reviewed source.
   - **Medium:** a reputable angling publication, or two or more agreeing sources.
   - **Low:** a single informal source or general consensus. The app owner will review these first.
4. **Prefer Saskatchewan and prairie or boreal sources** over southern US ones. Fish behaviour and seasons differ in the north. If you use a southern source, say so.
5. **Never invent numbers.** If you can't find a sourced value (for example a trolling speed for a given species and season), write `UNVERIFIED` and explain what you looked for.
6. **Summarise in your own words.** Don't copy passages from copyrighted sources. Short factual values (like "1.5–2.5 mph") are fine.
7. Where sources disagree, give the range and name both.

## Output format
Deliver one Markdown document with these parts:
1. **Summary:** what's covered, the main gaps, and how many rules are High, Medium and Low confidence. Include a quick table of every species' target temperature range and spawning temperature.
2. **Shared adjustments:** condition effects that apply to most species.
3. **One section per species,** in this order: overview, rod and line check, season profiles (a table per season or one wide table), condition adjustments.
4. **Machine-readable block:** the same content as JSON in a fenced code block, using this shape:

```json
{
  "species": "Walleye",
  "overview": {
    "temp_target_c": "…", "temp_tolerated_c": "…", "feeding_thresholds_c": "…", "spawn_temp_c": "…",
    "spawn": "…", "forage": "…", "sk_regs": "…", "prairie_vs_shield": "…",
    "ice_temp_notes": "confirm ~0 °C under ice / ~4 °C near bottom; exceptions that matter for this species", "sources": ["S1"]
  },
  "seasonal_cycle": [
    { "stage": "post-spawn", "months": "…", "water_temp_c": "…", "location": "…", "feeding": "high", "best_method": "…", "sources": ["S5"], "confidence": "Medium" }
  ],
  "water_temp_rules": [
    { "season": "spring", "reading": "surface", "if_temp_c": "10–15", "if_temp_f": "50–59", "then": "…", "sources": ["S6"], "confidence": "Medium" },
    { "season": "summer", "reading": "at_depth", "if_temp_c": "above target", "then": "go deeper than the reading depth …", "sources": ["S7"], "confidence": "Medium" },
    { "season": "summer", "reading": "surface_and_depth", "if": "surface minus depth reading > X °C", "then": "lake has layered; …", "sources": ["S8"], "confidence": "Low" }
  ],
  "rod": { "power": "…", "action": "…", "length_ft": "…", "line": "…", "setup": "…", "ice_setup": "…", "trolling_setup": "…", "sources": ["S2"], "confidence": "High" },
  "seasons": {
    "summer": {
      "stage": "…", "water_temp_c": "…",
      "depth_ft": "…", "structure": "…", "bathymetry": "…", "bottom": "…", "behaviour": "…",
      "casting": "…", "trolling": { "speed_mph": "…", "lures": "…", "running_depth_ft": "…", "rig": "…" },
      "jigging_ice": "…", "colour_notes": "…", "sources": ["S3","S4"], "confidence": "Medium"
    }
  },
  "adjustments": { "falling_fast": "…", "dawn_dusk": "…", "bright": "…", "windward_shore": "…", "clarity_murky": "…" }
}
```

5. **Sources:** the full list, with IDs.
6. **Gaps and questions for the app owner:** anything unverified, contradictory, or that depends on local Saskatchewan knowledge the owner may have.

## Out of scope
- Don't design the app or write code.
- Don't cover species outside the 18.
- Don't give regulation advice beyond what the Anglers' Guide states; link to it.
