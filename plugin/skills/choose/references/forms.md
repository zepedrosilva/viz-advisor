# Forms

Task to form in detail. Rule rows are in `rules.md`; thresholds are the SKILL.md table and can be overridden. Sources: `docs/provenance/viz-research.md`.

## 1. Gate forms: when the answer is the values (VIZ:GAT-01 to VIZ:GAT-04)

Ask first: is the answer the values themselves, or their pattern? The count of values is a hint, never the rule. Four quarterly values have a shape, so they may want a small chart (VIZ:GAT-02). Two values are a pattern only when the gap between them is the takeaway (for example "online sells ten times what stores do" on a slide): then two bars are allowed under VIZ:GAT-01. When the takeaway states the values themselves, use a sentence or tile.

| Form | Use when | Not when |
|---|---|---|
| Sentence | One or two values, or a number that sits naturally in prose | The reader must compare many values |
| Stat tile | One headline value, optionally with its delta and period | The delta's direction over time is the point (add a sparkline) |
| KPI row | A few peer values the reader scans side by side | The values are not peers (mixed meaning) |
| Hero figure or big-number slide | One value carries the message, with one line of context | More than one message |
| Meter or bullet | One ratio against a limit or target | No limit exists |
| List of meters | Several ratios against their limits, read as a ranked list | Ratios with different limits that need explaining |
| Table | Exact lookup, mixed units, many legend classes, or summary plus detail (brief A22) | A live slide past the row threshold (appendix instead) |
| Heat table | A table where the pattern across cells also matters | Values are few |
| Inline sparkline | A trend beside a number in a sentence, tile or table row | The reader must read individual points |

Tie-breaks:
- Four or so ordered points (VIZ:GAT-02, VIZ:FRM-02): a line when the direction or pattern is the message; columns when each period is read on its own.
- Two points (VIZ:MED-08, VIZ:GAT-01): a sentence with the delta for one item; a dumbbell only when several items are compared.

## 2. Task to form (VIZ:FRM-01 to VIZ:FRM-11)

- **Magnitude or rank** (VIZ:FRM-01, VIZ:AVD-05): sorted bars from a zero baseline (a bar axis above zero exaggerates the differences); horizontal when labels are long; fold the tail into "other" past the top-N threshold. Dot plot when the bars would all be long and similar.
- **Trend** (VIZ:FRM-02): line on an ordered axis. Area only for one series. A line or dot plot may start above zero only when a small, important change would be invisible at zero, and the axis says so; bars may not (VIZ:AVD-05, brief A19).
- **Emphasis** (VIZ:FRM-03): when the takeaway names one item, give that item the strong treatment, let every other item recede, and label the strong one directly. Check this before counting series: one standout line among many receding ones is a good chart.
- **Part to whole** (VIZ:FRM-04, VIZ:FRM-12): section 3.
- **Before and after** (VIZ:FRM-05): dumbbell per item, sorted by the change or by the after value; slope chart when items are few and the crossing of ranks matters.
- **Rating-scale shares** (VIZ:FRM-06): diverging stacked bar with disagreeing answers on one side of a shared midline and agreeing answers on the other; the neutral answer sits on the midline or is shown apart.
- **Against a target** (VIZ:FRM-07): bullet graph for one value; reference line on a bar or line chart for many.
- **Two categories by one value** (VIZ:FRM-08): heatmap (weekday by hour, team by month); heat table when exact cells matter. When the totals per row or column also matter, bars of those totals beside the heatmap (a note only; assumption: colour is read less precisely than length, A2).
- **Distribution** (VIZ:FRM-09): histogram for general readers; cumulative distribution when percentiles are the question; box plot or violin only for trained readers (a violin with its density cut at the range of the data). For trained readers with few points, a raincloud: half density, raw points and a box; its shape depends on the smoothing, and with a very large number of points it gets confusing (S10). Skewed data gets median and percentiles, not a mean alone. A heavy tail with a question about the slow or large end (response times, claim sizes): cumulative or complementary-cumulative distribution, or a log axis, with p50, p95 and p99 marked; hints `scale=log agg=p50+p95+p99` (practitioner; a linear histogram hides the tail).
- **Relation** (VIZ:FRM-10): scatter; when points overlap heavily, smaller marks, transparency, a density layer or bins, sampling, or facets (S8), and compare two or three bin sizes before trusting one (assumption); density contours per group only for two or three clearly separated groups, otherwise facet (S7); trend line only when the relation is the takeaway.
- **Which inputs matter most** (VIZ:FRM-13): tornado, one low and one high bar per input around the baseline outcome, sorted by swing (S5). Say that inputs were varied one at a time; correlated inputs held fixed understate the sensitivity (S6). With few inputs, or when exact swings are needed, sorted bars or a table.
- **Flow or funnel** (VIZ:FRM-11): ordered bars with the rate between steps; a branching flow diagram only when paths split or merge. A loop-back such as "reopened" is not a stage (it is not a subset of the step before): show it as a separate rate beside the funnel, for example reopened as a share of resolved.

## 3. Part to whole, by the reader's question (VIZ:FRM-04, VIZ:FRM-12)

A pie is not banned: research finds pie and bar similar for simple shares (brief A20). Start from the question the reader brings.

| The reader asks | Choose | Only if |
|---|---|---|
| "Which part leads, and by how much?" | Ranked bars | Any count; past the top-N cap, fold the tail into "other" |
| "Roughly how is this one whole divided?" | Segmented bar, or a pie | Within the pie threshold, with one dominant part; two parts are a sentence (brief A16) |
| "What exactly is each share?" | Table with a share column, or bars inside cells | Precision is `exact` |
| "Has the mix moved between periods?" | Stacked bars, one per period; 100% stacks when only shares count | No negative parts (VIZ:SHP-02); parts within the series ladder cap, else fold (below) |
| "How do these two totals differ in make-up?" | One stacked bar per total on a shared axis | Always; two pies side by side mislead (brief A16) |

Precedence over the pie threshold (VIZ:FRM-12): the precision need decides. `exact` gets a table (VIZ:GAT-04); `approximate` or `decision` gets ranked bars (VIZ:FRM-01) with parts past the top-N cap folded into "other". Nine product lines for leadership who "need to see the split" is `approximate`: nine ranked bars on a slide (inside the 8 to 10 cap, or fold the smallest). VIZ:FRM-12 wins over VIZ:FRM-04, VIZ:GAT-04 and VIZ:SHP-01.

User-named pie (VIZ:DEC-04): keep the pie and fit it, do not replace it. Twelve categories for execs become the 2 largest plus "other" (3 slices, the pie threshold), with ranked bars as the one `alt` line:

```
role=slide 1 | takeaway=<stated or to set> | form=pie, 2 largest categories plus "other" (user-named) | because=Kept as a pie as asked; 12 slices are too many to read, so the smallest are grouped as "other", and ranked bars would show every category | why=VIZ:DEC-04,VIZ:FRM-12 | avoid=12-slice pie:VIZ:FRM-12 | hints: x=n/a y=n/a sort=desc zero=n/a agg=sum colour=categorical | assumes=slide-live, exec; override=pie, fails VIZ:FRM-12
alt A=pie of 2 plus "other" | B=ranked bars, top 9 plus "other", leader standing out | C=table in the appendix | pick=A | why=VIZ:DEC-04,VIZ:FRM-12,VIZ:FRM-01
```

Which cap applies (all values assumptions, from the SKILL.md thresholds):

| Shape | Cap | Past the cap |
|---|---|---|
| Ranked list of one measure, slide medium | Top-N, 8 to 10 | Fold the tail into "other" ("other" counts in the cap) |
| Ranked list of one measure, any app medium (`app-explain` included) | Top-N, 15 | Fold into "other"; in an interactive `app-explore`, scroll or filter instead |
| Mix over time (stacked bars per period) | Series ladder: up to 4 parts plainly, small multiples from 5 | Fold the tail into "other"; if every part is still needed, small multiples, or a table when `exact` |
| Mix over time, `narrow` | Narrow cap, 3 | Fold into "other" |
| One whole at a glance | Pie threshold, 3 | Ranked bars, or a table when `exact` |

Example: 5 plans over 12 months on a narrow screen: the 2 largest plus "other", as stacked columns.

## 4. Series ladder, by treatment (VIZ:SHP-01)

Every count below is an assumption, adapted from an idea in the built-in dataviz skill without its colour reasoning; the real limit depends on chart size, crossings and how close the values are (brief A21).

| Treatment | Pick it when | Count (assumption) |
|---|---|---|
| One standout series, the rest receding (VIZ:FRM-03) | The takeaway is about one series | Any |
| Small multiples on shared axes | Each series' own shape matters | From 5 series; preferred past 6 |
| Fold minor series into "other" | Only a few series matter individually | 7 or more |
| Overlay with labels at the line ends | Series cross rarely and readers compare them at the same x | Up to 4 |
| Plain overlay | Few series, easy to tell apart | Up to 3 |

Narrow viewport: cap at the narrow threshold (VIZ:MED-09). Grouped bars suit a few categories by a few groups when exact comparison inside each category is the question.

## 5. Data-shape effects (VIZ:SHP-02 to VIZ:SHP-06)

- **Negatives** (VIZ:SHP-02): no stacked area, no pie, no 100% stack; use lines or diverging bars around zero.
- **Unequal bases** (VIZ:SHP-03): rates or per-capita values; raw counts only when volume is the takeaway.
- **Hierarchy** (VIZ:SHP-04, VIZ:DGM-01): the question decides. Sizes of the parts of a whole: treemap for an approximate sense of size, indented table for exact values. Reporting lines, org structure or containment: a tree diagram (`diagrams.md`); a treemap shows size, not who reports to whom. Never a pie of many levels.
- **Different units** (VIZ:SHP-05): index both series to 100 at a shared start on one axis, or two aligned charts sharing the x axis; dual axes only per VIZ:AVD-02. An indexed chart has no meaningful zero: `zero=n/a` with `refs=baseline` at 100.
- **Place** (VIZ:SHP-06): a map only when the spatial pattern is the message; a filled-area map shows rates; few regions or a ranking get sorted bars or a table.
- **Ordinal versus nominal**: keep the natural order of ordinal values; sort nominal values by value. Colour job: sequential for ordered, categorical for unordered.
- **Cumulative versus per period**: say which; a running total hides the rate of change, so show per-period bars when the change is the takeaway.

## 6. Hybrids between table and chart

Heat table, sparkline per row, and bars in cells sit between a table and a chart: use them when exact values and a pattern both matter (often in apps, `application.md`).
