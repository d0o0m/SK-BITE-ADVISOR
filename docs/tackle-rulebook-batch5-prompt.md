# Research brief, batch 5: top lures and ice rods for the SK Bite Advisor Targeting Coach

Paste everything below the line into a new chat that has web search. Run it in parts (part A first), as with batches 1–4.

---

## Your role
You are a fisheries research assistant adding to a sourced coaching rulebook for a Saskatchewan (Canada) freshwater fishing app. The app owner, an experienced Saskatchewan angler, reviews every rule before it goes in. **Accuracy and sourcing matter more than completeness.** A gap that is clearly marked UNVERIFIED is better than a confident guess. Do not invent numbers, brand claims or study results.

## What the app already has
The app's Targeting Coach already knows, for each of the 18 Saskatchewan record species and six seasons (`earlyice` Nov–Dec, `midwinter` Jan, `lateice` Feb–Mar, `spring` Apr–Jun, `summer` Jul–Aug, `fall` Sep–Oct): target depth, structure, temperature rules, trolling speeds and a short lure list (often just "jigs, crankbaits"). It reads live conditions: time of day (dawn, day, midday, dusk, night), sky (bright / overcast), water surface (calm / chop), pressure trend, water clarity (clear / stained / murky) and a bite mood (aggressive, standard, finesse, deadstick).

The app owner wants the coach to say, quickly and clearly: **the top 3 lures to tie on, what colour, how to work them (cadence), and why.** Part B also fills in missing **ice rod and line setups**.

## Saskatchewan rules to respect
- No live fish as bait. Dead bait fish must be commercially frozen or preserved. Leeches must come from Saskatchewan. Worms are allowed.
- Barbless hooks are required only on certain waters.
- Lake sturgeon and largemouth bass are catch-and-release only. Do not catch and release fish from deeper than 30 ft (9 m).
- Never suggest a lure or rig that is illegal in Saskatchewan. If unsure, say "check the Anglers' Guide".

## Part A: top 3 lures per species and season
**Batch order:** A1 Walleye, Northern Pike, Yellow Perch (deliver, then stop). A2 Lake Trout, Lake Whitefish, Burbot, Splake, Rainbow Trout, Brown Trout. A3 Brook Trout, Tiger Trout, Arctic Grayling, Lake Sturgeon, Channel Catfish, Largemouth Bass, Common Carp. Sauger uses walleye's lures; just note any sauger difference. Cutthroat trout has no known Saskatchewan water, so skip it.

For each species and each season the species is fished in (on ice seasons, ice presentations only; skip seasons the species isn't fished), give **exactly 3 lures, best first**. For each lure:
1. **Lure:** generic type and size (e.g. "1/4 oz jigging spoon", "#3 Colorado spinner rig on a 2 oz bottom bouncer", "3 in paddle-tail on a 1/8 oz jighead"). Brand names are fine as examples, never as the only option.
2. **Method:** `cast`, `troll`, `jig` (open-water vertical) or `ice`.
3. **Where it fits:** depth band or situation (e.g. "10–25 ft on humps", "weed edges").
4. **Colours:** the top 3 colours for that lure in stained water, plus how to change for clear and murky water and for low light. Say where colour advice is angler consensus rather than research.
5. **Cadence:** exactly how to work it, in plain steps (e.g. "lift 12–18 in, let it fall on a slack line, pause 3–5 s; jiggle in place when a fish shows on sonar"). Give the slow (finesse / deadstick) version and the fast (aggressive) version where they differ. For trolling, give speed in mph.
6. **Why:** one sentence on why it works in that season (forage, fish behaviour, water temperature).
7. **Condition switches (optional):** if a source says to change lures for dawn/dusk, bright sun, chop or a cold front, say so.
8. **Confidence:** High (peer-reviewed or agency), Medium (several reputable angling sources agree), Low (single source or general consensus). Plus source IDs.

## Part B: ice rod and line setups (deliver with A1)
The coach has no sourced ice rod setup for: **Walleye** (needed most), Northern Pike (rod spec), Rainbow Trout, Brown Trout, Brook Trout, Tiger Trout, Channel Catfish, Largemouth Bass (Boundary Dam open winter water) and Common Carp. For each that is fished in winter, give:
- **Jigging rod:** length (in), power, action, reel size.
- **Deadstick / setline rod** if commonly used (walleye, trout): length, power, action, and why softer.
- **Line:** main line type and test, and leader type and test, with reasons (cold-weather line behaviour, sonar visibility, clear water).
- **Tip-up setup** where it's the main method (pike, burbot): line and leader.
- Confidence and sources, as above. Saskatchewan or prairie sources are preferred; reputable ice-fishing sources (In-Fisherman, Rapala, Northland, provincial agencies) are fine.

## Output format
1. A short summary of what you found and the gaps.
2. Tables for reading: per species, one table per season (Lure | Method | Where | Colours | Cadence | Why | Conf).
3. A JSON block per species that a developer can merge straight in:

```json
{
  "Walleye": {
    "lures": {
      "earlyice": [
        {"lure": "", "method": "ice", "where": "", "colours": ["", "", ""], "colourClear": "", "colourMurky": "", "colourLowLight": "",
         "cadence": "", "cadenceSlow": "", "cadenceFast": "", "speedMph": null, "why": "", "switches": "", "conf": "Medium", "src": ["ID1"]}
      ]
    },
    "iceRod": {"jig": "", "deadstick": "", "line": "", "leader": "", "tipUp": "", "conf": "", "src": []}
  }
}
```
4. A numbered source list: ID, title, publisher, year, URL. Every rule must cite at least one source ID, or be marked UNVERIFIED.
5. A list of questions only the app owner can answer (his own go-to lures, colours or cadences for Saskatchewan lakes).
