# viz-advisor

Most bad charts are the wrong chart, not a badly drawn one. Ask a model to "make a chart" and it starts drawing before anyone has decided what the reader should see: a pie of twelve slices, two lines on two axes, a dense table on a live slide.

viz-advisor is a Claude Code plugin that makes that decision first. For a presentation or an application, it picks the form for each message: a chart, a diagram, a table, a KPI tile, a plain sentence, or a set of them. It says why, what to avoid and how the data maps onto the form, citing numbered rules. It can also review visuals someone already chose. It chooses; it does not build.

## Install

```
/plugin marketplace add zepedrosilva/plugins
/plugin install viz-advisor@zepedrosilva
```

Only Claude Code is required. The plugin has no scripts, hooks or network access of its own.

## Examples

Ask in plain words; the skill triggers on choice wording. Or call it directly with `/viz-advisor:choose <request>`.

**Pick one chart.** Give the takeaway, where it will be shown and what the data looks like:

```
Which chart for this quarter's growth by region on an exec slide? Five regions,
growth in %, and North is the story.
```

```
role=slide 2 | takeaway=North drove most of this quarter's growth | form=sorted horizontal bars, north standing out | because=Sorted bars make the leader obvious, and one strong bar points at it | why=VIZ:FRM-01,VIZ:FRM-03 | avoid=pie:VIZ:FRM-04 | hints: x=growth y=region sort=desc zero=yes agg=sum colour=emphasis | assumes=slide-live, exec
```

**Settle a table-or-chart argument:**

```
Should the monthly churn numbers be a table or a chart? Finance reads them as a
pre-read before the meeting.
```

**Plan a whole deck or screen.** You get one line per visual, each with a role:

```
Plan the visuals for this quarterly review deck: <outline or notes>
What should the support team's dashboard show? <what the team watches>
```

A bare "dashboard" request gets one question back, about what the screen must answer and what kind of app it is, plus a provisional plan on the defaults, so you have something to react to.

**Keep the chart you want.** Name it, and the skill fits the data to it instead of overruling you:

```
I want a pie of these 12 product categories for the board slide.
```

It keeps the pie with the largest parts plus "other", says why it's worried in one sentence, and puts ranked bars on an `alt` line.

**Review what's already there.** Point it at a deck, a screenshot or a description:

```
Review the charts in this deck: <file or description>
```

```
visual=slide 4 | verdict=FIX | fix=VIZ:MED-01: key figures on the slide, table to the appendix | notes=n/a | ask=n/a
summary | PASS=<n> FIX=<n> ASK=<n> | assumes=<...> | ask=<the one question or n/a> | default=<default or n/a>
```

Then hand the choice to whatever builds the visual, for example the built-in `/dataviz` skill.

## How it decides

```mermaid
flowchart LR
  T[Takeaway] --> G{Values or pattern?}
  G -- values --> V[Sentence, tile or table]
  G -- pattern --> M[Medium]
  M --> A[Audience and precision]
  A --> D[Data shape]
  D --> C[One line per visual, or a set with roles]
```

1. **Takeaway.** What must the reader see or do? Without one it cannot choose, so it asks once, with a suggestion.
2. **Values or pattern.** If the answer is the values themselves, a sentence, stat tile, KPI row or table beats a chart. If it is their shape, a chart.
3. **Medium.** A live slide, a read-ahead deck, or a monitoring, exploration or explanatory app. The same data gets a different form in each.
4. **Audience and precision.** General, exec or trained readers; exact values, an approximate picture or a decision.
5. **Data shape.** Field types, counts, units, negatives, parts of a whole, hierarchy, place, ranges.
6. **One question at most**, only when an unknown would change the form, and always with a default. Otherwise it states its assumptions.

## What you get

One line per visual:

```
role=slide 2 | takeaway=North drove most of this quarter's growth | form=sorted horizontal bars, north standing out | because=Sorted bars make the leader obvious, and one strong bar points at it | why=VIZ:FRM-01,VIZ:FRM-03 | avoid=pie:VIZ:FRM-04 | hints: x=growth y=region sort=desc zero=yes agg=sum colour=emphasis | assumes=slide-live, exec
```

- `because` is one plain sentence anyone can read. `why` and `avoid` cite rule IDs, so a choice can be checked.
- `hints` map fields to axes and give the sort, zero baseline, aggregation and a colour job (emphasis, sequential, categorical, diverging or status). It never names hues, palettes, libraries or code.
- A deck or dashboard comes back as a set, each visual with a role: a slide number, or hero, KPI row, trend, breakdown and detail.
- If you name a chart type, it keeps it unless a hard rule fails, fits the data to it, and shows its own recommendation as an alternative.

In review mode, each visual gets `PASS`, `FIX` (rule IDs and the smallest change) or `ASK` (one question with a default), and the review ends with one summary line.

## Positions worth knowing

- Pie charts are not banned. Three parts with one dominant is fine for one whole at a glance; two parts are a sentence; to compare parts, use ranked bars.
- Two values are a chart only when the gap between them is the message.
- Dual axes are flagged, not forbidden. General and exec audiences get an index to 100 or two aligned charts.
- Bars start at zero. A bar axis that starts higher exaggerates the differences.
- Forecasts show a defined band; general audiences get frequency framing rather than error bars.

More examples and the full reasoning are in [docs/how-it-works.md](docs/how-it-works.md).

## Rules and thresholds

48 rules in eight families: `DEC` declaration, `GAT` gate (is a chart the right tool at all), `FRM` form by the reader's task, `SHP` data shape, `MED` medium, `UNC` uncertainty, `DGM` diagrams and `AVD` anti-patterns. Three are MUST: a takeaway is stated, the values-or-pattern gate is applied, and no key value is readable only on hover. The catalogue is [`rules.md`](plugin/skills/choose/references/rules.md).

Every number, such as rows on a live slide or series before small multiples, is a labelled default you can override. Give your own value and the skill uses it and says so.

## Works with

- The built-in `/dataviz` skill builds charts and handles colour. Hand it the choice. viz-advisor borrows some of its ideas, restated in its own words, and does not depend on it.
- `/frontend-design` owns page layout and theming.
- Drawing diagrams is left to other tools; this plugin picks the diagram type.

## Limits

- Choices come from model judgment applied to a labelled table, not from a measured scoring model. Most thresholds are assumptions, and they say so.
- Docs and READMEs are not a medium yet.
- It reads a description or a small sample of your data, never a large file.

## Research

The research behind the rules, with sources, dates and labels, is in [`viz-research.md`](plugin/docs/provenance/viz-research.md). A few rules cite sources added later, listed at the end of `rules.md`.

## Contributing

Issues and pull requests are welcome. Security issues: [SECURITY.md](SECURITY.md). Licence: [MIT](LICENSE).
