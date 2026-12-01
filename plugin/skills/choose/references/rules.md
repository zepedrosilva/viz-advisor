# VIZ rule catalogue

Kit code: `VIZ`. Outside this file, qualify ids as `VIZ:<ID>`. Ids are never reused or renumbered.

Severity: a failed MUST is a `FIX` unless the user gives a waiver (`Waives VIZ:<ID> for <visual>: <reason>.`); a failed SHOULD is a `FIX` unless a justification is stated; a MAY is a note. In review, a missing takeaway (DEC-01) is `ASK`, and `FIX` only when the visual contradicts a stated takeaway; a review asks at most one question (DEC-03). The verdict mapping and review line are in SKILL.md, review mode. Every rule is judgment: the model checks it from the request, the intake block or the visual under review. Pull a family by prefix, for example `grep -E '^\| (FRM|SHP)-' references/rules.md`.

Source codes: `A<n>` is a track A source in `docs/provenance/viz-research.md`; `S<n>` is listed at the end of this file; `D` is an idea from the built-in dataviz skill, restated here in our own words; `P` is a profile or house rule; `inference` and `assumption` have no external source.

## Declaration (DEC)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| DEC-01 | MUST | A one-sentence takeaway or reader question is stated before a form is chosen | Final output has no takeaway. A plan marked provisional alongside the one question may carry `takeaway=<to set: ...>`; the rule applies to the final choice | Ask once, suggesting a takeaway | S1; A7 |
| DEC-02 | SHOULD | Medium, audience and precision need are stated or assumed in one line | Output has no `assumes=` covering them | State the assumption | A7 |
| DEC-03 | SHOULD | At most one clarifying question, only when the medium, takeaway, precision need or app type is unknown and changes the form, and always with a default | Several questions, or one with no default | Reduce to one question with a default | P |
| DEC-04 | SHOULD | In choose mode, the chart family the user names is kept; only a failed MUST replaces it, never a SHOULD. The data is fitted to the family's caps (a pie folds its tail into "other" to stay within the pie threshold), the concern is stated in `because=`, the recommended form is shown as one `alt` line, and `override=` is recorded in `assumes=`. If a MUST fails, the output names the rule and gives the alternative as the form | User-named form replaced for a SHOULD; kept unfitted past its cap; or kept with no stated concern | Keep the family, fit it to the cap, add the concern and the alt line; replace only for a MUST | P (house rule: respect an informed preference) |
| DEC-05 | SHOULD | An unfamiliar form (one the audience is unlikely to have met, such as a raincloud, streamgraph or sunburst) is chosen when the goal is engagement or memorability, or when the medium leaves time to explain it. For `general` or `exec` readers, or a `decision` precision need, the familiar form is the default. The reason is recorded in `assumes=` | Unfamiliar form for `general`, `exec` or `decision` with no stated reason | Familiar form from the selection table, or state the reason in `assumes=` | assumption; S13 supports only that unusual types are more memorable, no study found that measures reading cost |

## Gate (GAT)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| GAT-01 | MUST | When the answer is the values themselves (no series, and no gap between them as the message), the form is a sentence, stat tile, KPI row or table, not a chart. Two bars are allowed when the gap between two values is the takeaway: the gap is the pattern | Chart chosen for one or two values with no series, where the takeaway states the values, not their gap | Sentence or stat tile | D; A16, A22 |
| GAT-02 | SHOULD | A short ordered series gets a sparkline or a small chart, not tiles alone | Tiles only for an ordered series | Add a sparkline or a small column chart | inference |
| GAT-03 | SHOULD | A ratio against a limit gets a meter or bullet form; several ratios get a list of them | A pie or gauge per ratio | Meter list or bullet graphs | D; A23 |
| GAT-04 | SHOULD | More colour or legend classes than the threshold, or a need for exact values, get a table or heat table. Bar categories read on an axis count against the top-N cap (FRM-01), not this threshold | Chart with more legend or colour classes than the threshold, or exact values needed | Table or heat table | D; A22 |

## Form by task (FRM)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| FRM-01 | SHOULD | Magnitude comparison uses sorted bars, horizontal when labels are long, top N plus other above the threshold | Unsorted bars, or vertical bars with long labels | Sort; go horizontal; fold the tail | A2, A3, A8 |
| FRM-02 | SHOULD | A trend over time is a line; a single series may use an area | Bars for a dense time series | Line | A1 |
| FRM-03 | SHOULD | When one item is the point, the form is emphasis: that item stands out and the others recede | Many coloured series and a takeaway about one | Emphasis form | D; A21 |
| FRM-04 | SHOULD | Part to whole follows the reader's question: which part leads, ranked bars; the rough division of one whole, a segmented bar or a pie within the pie threshold; a shift in mix across periods, stacked bars | Pie used to compare close values | Ranked bars | A16, A20; D |
| FRM-05 | SHOULD | Before and after per item is a dumbbell, or a slope chart for few items | Grouped bars for paired values | Dumbbell or slope chart | assumption (idea from D; no independent source in the brief) |
| FRM-06 | SHOULD | Shares on an ordinal rating scale use a diverging stacked bar split at the neutral answer, negative answers on one side and positive on the other | Plain stacked bars for agree to disagree | Diverging stacked bar | assumption (idea from D; no independent source in the brief) |
| FRM-07 | SHOULD | A value against a target or threshold uses a bullet graph or a reference line | Bare value with a known target | Bullet graph or reference line | A23 |
| FRM-08 | SHOULD | Two categorical dimensions by one value use a heatmap or heat table. When the row or column totals also matter, bars of those totals may sit beside it (a note only) | Many grouped series | Heatmap or heat table | assumption (idea from D; no independent source in the brief); marginal totals: assumption, inferred from A2 |
| FRM-09 | SHOULD | A distribution uses a histogram or cumulative distribution; a box plot or violin only for trained readers, a violin with its density cut at the range of the data. For trained readers with few points, a raincloud (half density, raw points, box) is an option and a note only; its shape depends on the smoothing. A heavy tail with a question about the slow or large end uses a cumulative or complementary-cumulative distribution, or a log axis, with p50, p95 and p99 marked (`agg=p50+p95+p99`, `scale=log`) | Mean-only bar on skewed data; a linear histogram that hides the tail the question is about | Histogram plus percentiles; for a tail question, cumulative view or log axis with percentiles | A8; inference; tail treatment is practitioner; S10 (research, a design proposal not a user study); S12 (vendor) |
| FRM-10 | SHOULD | A relation between two quantities uses a scatter. When points overlap heavily, use smaller marks, transparency, a density layer or bins, sampling, or facets; compare two or three bin sizes before trusting one. Density contours per group only for two or three clearly separated groups, otherwise facet | Two lines on two axes to show a relation; a scatter whose overlapping points hide where they concentrate | Scatter, thinned, binned or faceted | A1; S7, S8 (practitioner); bin-size check is assumption |
| FRM-11 | SHOULD | A flow or funnel uses ordered bars with step rates; a flow diagram only when paths branch. A loop-back (for example "reopened") is not a stage: it is shown as a separate rate beside the funnel | Funnel shape; a loop-back drawn as a stage | Ordered bars with step rates; loop-back as its own rate | inference |
| FRM-12 | SHOULD | Part-to-whole precedence; this rule wins over FRM-01, FRM-04, GAT-04 and SHP-01. One whole over the pie threshold: the precision need (DEC-02) decides: `exact` gets a table (GAT-04); `approximate` or `decision` gets ranked bars (FRM-01), parts past the top-N cap folded into "other". Mix over time with more parts than the series ladder (the narrow cap of 3 when `narrow`): first fold the tail into "other" down to the ladder cap; if the reader still needs more parts over time, small multiples, or a table or heat table when precision is `exact`. Which cap: a ranked list of one measure uses top-N, slide mediums the slide value and every app medium (`app-explain` included) the app value; part to whole always folds into "other", and scroll or filter applies only to a ranked list in an interactive `app-explore`. When the user named a pie (DEC-04), the pie is kept and its tail folded into "other" to fit the pie threshold; ranked bars go in the `alt` line | Pie or segmented bar over the threshold; a stacked mix chart past the cap; or a table and bars both proposed with no precision stated | Apply the precedence | inference (resolves FRM-01, FRM-04, GAT-04, SHP-01) |
| FRM-13 | SHOULD | Which inputs move an outcome most (sensitivity) uses a tornado: a low bar and a high bar per input around the baseline outcome, sorted by swing, largest first. State that inputs were varied one at a time, so interactions and correlated inputs are not shown. With few inputs, or when exact swings are needed, sorted bars or a table do | Inputs listed unsorted; grouped low and high bars per input; swing claimed with no note on one-at-a-time variation | Tornado sorted by swing, with the note; sorted bars or a table for few inputs | S5 (standard); S6 (practitioner); the few-inputs fallback is assumption |

## Data shape (SHP)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| SHP-01 | SHOULD | Series are overlaid up to the series ladder; beyond it, small multiples with shared axes, or emphasis | Many equal-weight lines | Small multiples or emphasis | A21; ladder is assumption |
| SHP-02 | SHOULD | Negative values rule out stacked-area and part-to-whole forms | Stacked form on signed data | Lines or diverging bars | inference |
| SHP-03 | SHOULD | Comparison across unequal bases uses rates, not raw counts | Counts across groups of different size | Rates | practitioner |
| SHP-04 | SHOULD | When the question is the sizes of the parts of a hierarchical whole, use a treemap for approximate reading or an indented table for exact values. When the question is reporting lines, org structure or containment, use a tree diagram (DGM-01) instead | Pie of many levels; treemap for an org chart | Treemap or indented table for sizes; tree diagram for structure | inference |
| SHP-05 | SHOULD | Different units or scales on one question use an index to 100 on one axis, or two aligned charts | Dual axis for a general or exec audience | Index or two aligned charts | D; A17, A18 |
| SHP-06 | SHOULD | A map is used only when the spatial pattern is the message, and a filled-area map shows rates; otherwise sorted bars of regions | Map of a ranking, or of raw counts | Sorted bars, or rates on the map | A1; inference |

## Medium (MED)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| MED-01 | SHOULD | A live slide carries one comparison with emphasis and large numbers; a table over the row threshold goes to the appendix | Dense live slide | Split, or move the table to the appendix | assumption |
| MED-02 | SHOULD | A read-ahead deck may use denser tables and small multiples | Read-ahead slide simplified until detail is lost | Allow the denser form | inference |
| MED-03 | MAY | In a live talk, reveal one series at a time instead of showing a busy chart | Busy chart on a live slide | Build steps | practitioner |
| MED-04 | SHOULD | A slide carries one message; a request with several takeaways gets several visuals. One contrast sentence over the same period ("costs fell while headcount grew") is one takeaway and one slide; it needs two slides only when each half needs its own explanation or a different period or breakdown | One visual carrying two messages; a contrast split across slides with no reason | Output a sequence, or join a contrast on one slide | S1; contrast case is inference |
| MED-05 | SHOULD | A monitoring app shows status against a threshold: bullet graph, sparkline with a threshold line, or status tile. With no threshold given, say so, draw no invented line, and note it in `assumes=` (ask only when it is the only unknown) | Raw table for monitoring; an invented threshold | Threshold forms; state the missing threshold | A23 |
| MED-06 | SHOULD | An exploration app gives an overview, then filter, then detail; a sortable, filterable table is a primary form | Static summary only | Overview plus detail table | S2 |
| MED-07 | SHOULD | A dashboard is a ranked set (hero figure, KPI row, trend, breakdown, detail table) with one primary question per screen | Flat grid of equal charts | Ranked set with roles | practitioner |
| MED-08 | SHOULD | An app form has runtime fallbacks: 0 points a sentence; 1 a stat tile; 2 a sentence with the delta (a dumbbell only when several items are compared); 3 or more ordered points a line | Chart drawn for 0 to 2 points | Fallback form | inference |
| MED-09 | SHOULD | A narrow viewport uses horizontal bars, few series, sparklines, and a card list instead of a wide table | Wide table or many series on a narrow screen | Cards, fewer series | assumption |
| MED-10 | SHOULD | Exact values have a path: in an app a table toggle, in a deck an appendix or handout | Exact values needed and no path to them | Add a toggle or an appendix | A25, A27 |
| MED-11 | MUST | No form's key value is readable only on hover | Key value shown only in a tooltip. A tooltip the user says shows the values counts as hover-only unless the values are also labelled; `ASK` only when it cannot be known (a screenshot with no description) | Label it directly | D; A27 |

## Uncertainty (UNC)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| UNC-01 | SHOULD | A forecast shows actuals plus a band, and the band is defined | Bare projection, or a band with no stated meaning | Add and define the band | S4 |
| UNC-02 | SHOULD | For general audiences, the uncertainty of one estimate or a comparison uses a quantile dotplot or frequency framing rather than error bars; a forecast trajectory keeps the defined band of UNC-01 | Error bars for a lay audience | Dotplot or frequency framing | S3, S4 |
| UNC-03 | MAY | A live presentation may show uncertainty as animated outcome samples | n/a | Optional | S4 |
| UNC-04 | SHOULD | A bare point estimate is flagged when the decision depends on the range | Point only, decision depends on spread | Add the range | inference |

## Diagram (DGM)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| DGM-01 | SHOULD | The diagram type follows the question: system, interaction, lifecycle, data model, process, plan or hierarchy. Reporting lines or org structure get a tree diagram; the sizes of the parts of a whole are not a diagram (SHP-04) | Type does not match the question; treemap for reporting lines | Pick the type from `diagrams.md` | A26, A27 |
| DGM-02 | SHOULD | Node count stays within the cap for the medium (live slide 7 to 9, read-ahead 12 to 15, app with zoom up to 30 visible at once, as in the SKILL.md thresholds); over it, split or layer the view | Oversized diagram | Split into views | A28; assumption |

## Avoid (AVD)

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| AVD-01 | SHOULD | The plan has no one-bar chart, no 2-slice pie, no donut for close values and no sequential colour job on unordered categories | Present in the plan | Replace per `avoid.md` | D; A16 |
| AVD-02 | MAY | Dual axes are flagged as a note; for a general or exec audience a dual axis also fails SHP-05 (SHOULD), so the verdict is `FIX` unless justified | Dual axis chosen | SHP-05; keep only for trained readers when absolute levels matter | A17, A18 |
| AVD-03 | MAY | A line on a nominal axis, an unsorted ranking and a mean-only summary of skewed data are flagged | Present | Fix per FRM-01, FRM-02, FRM-09 | A8, A19 |
| AVD-04 | MAY | 3D forms and gauges are flagged | Present | Bars or bullet graph | A2, A23 |
| AVD-05 | SHOULD | Bars encode value by length from zero, so a bar or column axis starts at zero; a line or dot plot may use a non-zero axis when a small change would otherwise be invisible. In review, a truncated bar axis that exaggerates a stated takeaway fails this rule and is `FIX` unless justified | Bar or column axis starting above zero | Start at zero, or switch to a dot plot or line, or state the delta in a sentence | A19 |

## Sources not in the brief

| Code | Work | Link |
|---|---|---|
| S1 | Assertion-evidence slide structure: a sentence headline backed by visual evidence | https://writing.engr.psu.edu/research.html |
| S2 | Information-seeking mantra: overview first, zoom and filter, then details on demand (1996) | https://www.cs.umd.edu/~ben/papers/Shneiderman1996eyes.pdf |
| S3 | Hypothetical outcome plots outperform error bars and violin plots (PLOS ONE, 2015) | https://pmc.ncbi.nlm.nih.gov/articles/PMC4646698/ |
| S4 | Fundamentals of data visualization, chapter 16, visualizing uncertainty | https://clauswilke.com/dataviz/visualizing-uncertainty.html |
| S5 | Eschenbach 1992, Spiderplots versus tornado diagrams for sensitivity analysis (Interfaces 22(6)) | https://ideas.repec.org/a/inm/orinte/v22y1992i6p40-46.html |
| S6 | Tornado plots, discussion thread on Edward Tufte's notebook (contributor posts on correlated and skewed inputs) | https://www.edwardtufte.com/notebook/tornado-plots/ |
| S7 | Fundamentals of data visualization, chapter 18, handling overlapping points | https://clauswilke.com/dataviz/overlapping-points.html |
| S8 | From Data to Viz, how to avoid overplotting | https://www.data-to-viz.com/caveat/overplotting.html |
| S9 | From Data to Viz, sunburst | https://www.data-to-viz.com/graph/sunburst.html |
| S10 | Allen et al., Raincloud plots: a multi-platform tool for robust data visualization (Wellcome Open Research, 2019, v2 2021) | https://pmc.ncbi.nlm.nih.gov/articles/PMC6480976/ |
| S11 | Flourish, Streamgraphs: how to make them and what you need to know | https://flourish.studio/blog/streamgraphs |
| S12 | seaborn 0.13.2 documentation, violinplot (the `cut` parameter and split violins) | https://seaborn.pydata.org/generated/seaborn.violinplot.html |
| S13 | Borkin et al., What makes a visualization memorable? (InfoVis 2013) | https://vcg.seas.harvard.edu/publications/20130101-what-makes-a-visualization-memorable |
