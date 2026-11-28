# Viz advisor: choosing a visual

The `choose` skill decides which visual to use in a presentation or an application, and reviews a visual someone already chose. It returns a choice, not a drawing: what to show, why, what to avoid and how the data maps onto the form.

## When it helps

- "Which chart for monthly sign-ups by channel on an exec slide?"
- "Should this be a table or a chart?"
- "Plan the visuals for this quarterly review deck."
- "What should the support dashboard show?"
- "Review the charts in this deck."

It does not restyle a page, change a palette, fix chart CSS or build the visual. Layout and theming belong to `/frontend-design`; building charts to the built-in `/dataviz` skill or another tool; drawing diagrams to other plugins.

## How it decides

1. **Takeaway.** What must the reader see or do? Without a takeaway it cannot choose between a highlighted chart, a plain chart or a single number, so it asks once, with a suggestion.
2. **Values or pattern.** If the answer is the values themselves, a sentence, stat tile, KPI row or table beats a chart. If the answer is their shape, a chart.
3. **Medium.** Live slide, read-ahead deck, monitoring app, exploration app or explanatory app; narrow screen or not; interactive or not. The same data gets a different form in each.
4. **Audience and precision.** General, exec or trained readers; exact values, an approximate picture, or a decision.
5. **Data shape.** Field types, counts, units, negatives, whether parts sum to a whole, hierarchy, place, ranges.
6. **One question at most**, only when an unknown would change the form, and always with a default. Otherwise it states its assumptions.
7. **Choose and state** one line per visual, or a set: a slide sequence, or a dashboard with roles (hero, KPI row, trend, breakdown, detail).

## What you get

```
role=slide 2 | takeaway=North drove most of this quarter's growth | form=sorted horizontal bars, north standing out | because=Sorted bars make the leader obvious, and one strong bar points at it | why=VIZ:FRM-01,VIZ:FRM-03 | avoid=pie:VIZ:FRM-04 | hints: x=growth y=region sort=desc zero=yes agg=sum colour=emphasis | assumes=slide-live, exec
```

- `because` is one plain sentence anyone can read; `why` and `avoid` cite rule ids from the catalogue, so a choice can be checked.
- `hints` give the field-to-axis mapping, sort, zero baseline, aggregation (one value or a list such as `p50+p95+p99`) and a colour job (emphasis, sequential, categorical, diverging or status), plus optional scale, reference lines, facet and size fields. It never names hues, palettes, libraries or code.
- When you ask for options, a MUST would fail, or the form you named fails a SHOULD, it adds one line of three alternatives (minimal, richer, different shape) and picks one.
- If you name a chart type ("a pie of 12 categories"), it keeps that type unless a MUST fails; a SHOULD never forces a replacement. It fits the data to the type's limit (the pie keeps the largest parts plus "other"), says its concern in plain words, shows its recommendation (ranked bars) as the alternative, and records the override.
- A bare "dashboard" request gets one question about both what the screen must answer and what kind of app it is; the provisional plan leaves the takeaway marked "to set".
- Bars always start at zero; a bar axis that starts higher exaggerates differences and is fixed in review.
- When it asks a question, it still gives a plan on its default, marked provisional.

In review mode each visual gets `PASS`, `FIX` (rule ids and the smallest change) or `ASK` (one question with a default). A failed MUST is a FIX unless you waive it; a failed SHOULD is a FIX unless a reason is stated; a MAY is only a note (a dual axis for a general or exec audience is the exception: it fails a SHOULD, so it is a FIX). A visual with no takeaway gets ASK, not FIX. A tooltip you describe as showing the values counts as hover-only unless the values are also labelled; from a bare screenshot it cannot see hover behaviour, so it asks instead of guessing. The review ends with one summary line: counts of PASS, FIX and ASK, the assumptions and the single question. A review asks at most one question, folding every unknown into it.

When it must ask while choosing, it asks one question with the default it will use, for example: `ask=Is this screen for watching status now, exploring, or explaining one finding? | default=app-monitor | changes=primary forms`.

## Rules and thresholds

Rules live in `skills/choose/references/rules.md` in eight families: declaration (DEC), gate (GAT), form by task (FRM), data shape (SHP), medium (MED), uncertainty (UNC), diagrams (DGM) and avoid (AVD). Three are MUST: a takeaway is stated, the values-or-pattern gate is applied, and no key value is readable only on hover. The rest are SHOULD or MAY.

Every number (rows on a live slide, series before small multiples, pie parts, diagram nodes) is a labelled default in the SKILL.md thresholds table. Most are assumptions; give your own value and the skill uses it and says so.

## Positions worth knowing

- Pie charts are not banned. Research finds pie and bar similar for simple shares; a pie of three parts with one dominant part is fine for one whole at a glance (the 3 is an assumption you can override). Two parts are a sentence, not a pie. To compare parts, use ranked bars. Past the pie threshold, the precision need decides: a table for exact values, otherwise ranked bars with the smallest parts folded into "other".
- Two values are a chart only when the gap between them is the message; otherwise they are a sentence or a tile.
- Dual axes are flagged, not forbidden. For general and exec audiences the default is an index to 100 or two aligned charts; trained readers may keep dual axes when absolute levels matter.
- Exact values need a path, but where depends on the medium: a table toggle in an app, an appendix or handout in a deck, never a dense table on a live slide.
- Forecasts show a defined band; general audiences get frequency framing or a dotplot rather than error bars.

## Limits

- Choices come from model judgment applied to a labelled table, not from a measured scoring model. Thresholds are mostly assumptions.
- Docs and READMEs are not a medium in this version.
- It reads a description or a small sample of the data, never a large file.

## Sources

The research behind the rules, with dates and labels, is in [provenance/viz-research.md](../plugin/docs/provenance/viz-research.md). A few rules cite sources added after that brief; they are listed at the end of `skills/choose/references/rules.md`. Ideas taken from the built-in dataviz skill are restated in our own words and marked `D`.
