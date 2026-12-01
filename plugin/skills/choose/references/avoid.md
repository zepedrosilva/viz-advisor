# Avoid

Selection anti-patterns, each with its replacement. Use in step 7 before stating a choice, and in review mode. Rule rows are in `rules.md`. Drawing faults (gridlines, fonts, label placement, hues) are out of scope.

## Blocking (MUST)

| Pattern | Why it fails | Replace with | Rule |
|---|---|---|---|
| A form chosen with no stated takeaway | Emphasis, chart or number cannot be decided | Ask once, suggesting a takeaway | VIZ:DEC-01 |
| A chart for one or two values with no series, when the takeaway states the values (not their gap) | The values are the answer | Sentence or stat tile; two bars stay when the gap is the takeaway | VIZ:GAT-01 |
| A key value readable only on hover | Not visible on a slide, in print, on touch or to many readers | Label it directly; tooltip for extra detail only. From a screenshot alone: ASK | VIZ:MED-11 |

## Replace (SHOULD)

| Pattern | Why it fails | Replace with | Rule |
|---|---|---|---|
| Bar or column axis starting above zero | Bar length no longer matches the value, so differences look larger | Zero baseline, or a dot plot or line, or the delta in a sentence | VIZ:AVD-05 |
| One-bar chart | One value | Sentence, stat tile or bullet graph | VIZ:AVD-01 |
| Two-slice pie | Effectively one number | Sentence with the share | VIZ:AVD-01 |
| Donut or pie for close values | Angle and area compare poorly (brief A2) | Ranked bars | VIZ:AVD-01, VIZ:FRM-04 |
| Sequential colour job on unordered categories | Implies an order that does not exist | Categorical or emphasis job | VIZ:AVD-01 |
| Pie or segmented bar over the pie threshold | Too many parts to read | Table if exact, else ranked bars with "other" | VIZ:FRM-12 |
| Two pies to compare two totals | Totals and shares mixed | One stacked bar per whole on a shared axis | VIZ:FRM-04 |
| Pie or gauge per ratio | Wasted space, no limit shown | Meter list or bullet graphs | VIZ:GAT-03 |
| Chart with more legend or colour classes than the threshold | Legend and marks cannot be matched | Table or heat table | VIZ:GAT-04 |
| Tiles only for a short ordered series | Direction is lost | Sparkline or small chart | VIZ:GAT-02 |
| Many equally coloured series, takeaway about one | The point is hidden | Emphasis | VIZ:FRM-03 |
| Grouped bars for before and after | Change per item is hard to read | Dumbbell or slope chart | VIZ:FRM-05 |
| Plain stacked bars for a rating scale | Agree and disagree do not share a baseline | Diverging stacked bar | VIZ:FRM-06 |
| Funnel shape | Width is a weak channel; step rates hidden | Ordered bars with step rates | VIZ:FRM-11 |
| Stacked form on signed data | Negative parts break the stack | Lines or diverging bars | VIZ:SHP-02 |
| Raw counts across unequal groups | Size, not rate, drives the picture | Rates | VIZ:SHP-03 |
| Map of a ranking | Area size distorts importance | Sorted bars of regions | VIZ:SHP-06 |
| Dense table on a live slide | Cannot be read at a distance | Key figures on the slide, table in the appendix | VIZ:MED-01 |
| One slide, two messages | Neither lands | Two visuals in sequence | VIZ:MED-04 |
| Flat grid of equal dashboard charts | No primary question | Ranked set with roles | VIZ:MED-07 |
| Chart drawn for 0 to 2 points at runtime | Empty or broken chart | Runtime fallback | VIZ:MED-08 |
| Wide table on a narrow screen | Horizontal scrolling hides columns | Card list | VIZ:MED-09 |
| Bare projection | Reads as certain | Actuals plus a defined band | VIZ:UNC-01 |
| Error bars for a general audience | Often misread | Quantile dotplot or frequency framing | VIZ:UNC-02 |
| Bare point estimate when the decision depends on the range | Hides the risk | Add the range | VIZ:UNC-04 |
| Oversized diagram | Cannot be followed | Split into views | VIZ:DGM-02 |
| Sunburst to compare sizes | Angles are read poorly and outer slices look larger for the same value (S9) | Treemap or indented table; a sunburst only for structure or drill-down in `app-explore` (assumption) | VIZ:SHP-04, VIZ:DEC-05 |
| Streamgraph for exact values | No y axis and no clear zero baseline, so values cannot be read (S11) | Lines or small multiples; an interactive streamgraph only for the shape over time, for trained readers (S11 vendor; trained readers assumption) | VIZ:SHP-01, VIZ:DEC-05 |
| Split violin for `general` or `exec` readers | Smoothing can extend past the data, and mirroring adds little (S10, S12) | Histogram or cumulative distribution | VIZ:FRM-09, VIZ:DEC-05 |

## Flag (MAY)

Flags are notes, never a FIX on their own. Exception: a dual axis for a general or exec audience also fails VIZ:SHP-05 (SHOULD), so it is a FIX unless justified. Otherwise: raise them with the default alternative, and keep the original when the stated condition holds.

| Pattern | Default alternative | Keep when | Rule |
|---|---|---|---|
| Dual axes | Index to 100, or two aligned charts | Trained readers, and absolute levels or peak timing matter (brief A17) | VIZ:AVD-02, VIZ:SHP-05 |
| Line on a nominal axis | Bars | Never; the line implies a sequence | VIZ:AVD-03 |
| Unsorted ranking | Sort by value | The categories have a natural order | VIZ:AVD-03 |
| Mean only on skewed data | Histogram, or median with percentiles | Data is not skewed | VIZ:AVD-03 |
| 3D form | The 2D form | Never for a comparison | VIZ:AVD-04 |
| Gauge | Bullet graph | A single status at a glance where space is not a concern | VIZ:AVD-04 |
| Busy multi-series chart in a live talk | Build steps, one series at a time | Read-ahead deck | VIZ:MED-03 |

## Review checklist

For each visual: takeaway stated (VIZ:DEC-01); values or pattern (VIZ:GAT-01); form matches the task (VIZ:FRM family); data shape respected (VIZ:SHP family); medium fit (VIZ:MED family; from a screenshot, ASK whether any key value is hover-only, VIZ:MED-11); uncertainty shown when it matters (VIZ:UNC family); diagram type and size (VIZ:DGM family); then this file's tables. Report PASS, FIX or ASK with the mapping and line template in SKILL.md.
