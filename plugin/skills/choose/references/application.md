# Application

Medium values `app-monitor`, `app-explore` and `app-explain`, with `narrow` and `interactive` as modifiers. Rule rows are in `rules.md`; thresholds in SKILL.md.

## App type decides the primary form

If the type is unknown and changes the form, that is the one question (VIZ:DEC-03). A bare "dashboard" request folds the app type and the subject into its one question, for example: `ask=What must this screen answer, and is it for watching status now, exploring the data, or explaining one finding? | default=app-monitor | changes=primary forms, the hero figure and every role's takeaway`. The provisional plan carries `takeaway=<to set: the dashboard's primary question>` on the hero; VIZ:DEC-01 applies to the final choice, not to a provisional plan. With no answer, use `app-monitor`, record it in `assumes=`, and keep the takeaway marked to set.

| Type | Reader's job | Primary forms | Rule |
|---|---|---|---|
| Monitoring | Is anything out of bounds now? | Status tile, bullet graph, sparkline with a threshold line, list of meters; with no threshold given, say so, draw no invented line, note it in `assumes=` (ask only if it is the only unknown) | VIZ:MED-05 |
| Exploration | Find and compare on my own terms | Overview chart, then filter, then a sortable, filterable detail table | VIZ:MED-06 |
| Explanatory | Understand one finding | Same forms as a read-ahead slide (`presentation.md`), with interaction optional; caps are the app values (VIZ:FRM-12) | VIZ:MED-02 |

## A dashboard is a ranked set (VIZ:MED-07)

One primary question per screen. Choose the visuals and their order of importance; the grid layout is out of scope.

| Role | Purpose | Typical form |
|---|---|---|
| `overview` | The summary an exploration app opens with, before filter and detail (VIZ:MED-06); replaces `hero` in `app-explore` | Small set of KPI tiles or one summary chart |
| `hero` | The one figure the screen exists for | Stat tile with delta, or bullet graph |
| `kpi-row` | A few peer figures scanned together | KPI row, each with a sparkline if direction matters |
| `trend` | How the hero figure moves over time | Line, with a threshold or target line in monitoring |
| `breakdown` | Where the figure comes from | Sorted bars, heatmap or part to whole by question |
| `detail` | Exact values on demand | Sortable, filterable table, or heat table |

Not every screen needs every role. Two primary questions: two screens or tabs.

## Runtime fallbacks (VIZ:MED-08)

App data changes at runtime, so state the form per data size. This is where apps most often show a broken chart (inference).

| Points available | Form |
|---|---|
| 0 | Empty-state sentence saying why and what to do |
| 1 | Stat tile |
| 2 | Sentence with the delta; a dumbbell only when several items are compared (`forms.md` tie-breaks) |
| 3 or more, ordered | Line (or the chosen form) |
| Very many | Aggregate, heatmap or binned scatter; fixed time window for a live stream |

The size at which "very many" starts depends on the form and the screen; treat any number as an assumption.

## Interaction available

- With drill-down: an overview chart plus a detail table is one choice, not two.
- With zoom: a dense time series is acceptable.
- Hover adds detail only; a key value readable only on hover is a wrong choice (VIZ:MED-11, MUST). A tooltip the user says shows the values is hover-only unless the values are also labelled; ask only when it cannot be known (a screenshot with no description).
- Exact values: pair the chart with a table toggle when exact values matter (VIZ:MED-10).
- Without interaction (exported image, email, print), apply slide rules.

## Narrow viewport (VIZ:MED-09)

| Desktop choice | Narrow choice |
|---|---|
| Vertical bars with many categories | Horizontal bars |
| Many series | At most the narrow-viewport series threshold, or one standout series |
| Full trend chart in a KPI row | Sparkline |
| Wide table | Card list, one card per row, key fields first |
| Large diagram | Split view or list |

## Hybrid tables

Heat table, sparkline per row and bars in cells are app choices between a table and a chart: use them when the reader needs exact values and a pattern at once, typically in the `detail` role.

## Dashboard set example

Request: "Support team screen: are we meeting first-response time today?" Medium `app-monitor` (stated by the question, so no ask).

```
role=hero | takeaway=First-response time today against the limit | form=bullet graph | because=It shows today's figure against the limit in one glance | why=VIZ:FRM-07,VIZ:MED-05 | avoid=gauge:VIZ:AVD-04 | hints: x=minutes y=n/a sort=none zero=yes agg=median colour=status | assumes=app-monitor, trained
role=kpi-row | takeaway=Open, waiting and breached tickets now | form=KPI row of three stat tiles | because=Three counts are read as numbers, not shapes | why=VIZ:GAT-01,VIZ:MED-07 | avoid=pie:VIZ:AVD-01 | hints: x=n/a y=n/a sort=none zero=n/a agg=count colour=status | assumes=app-monitor
role=trend | takeaway=Response time by hour against the limit | form=line with a threshold line; tile if 1 point, sentence if 0 | because=The line shows when in the day the limit was crossed | why=VIZ:FRM-02,VIZ:MED-05,VIZ:MED-08 | avoid=bars:VIZ:FRM-02 | hints: x=hour y=minutes sort=none zero=yes agg=median colour=status | assumes=app-monitor
role=detail | takeaway=Which tickets are breaching | form=sortable table, breaching first | because=The team needs the exact tickets to act on | why=VIZ:MED-06,VIZ:MED-10 | avoid=hover-only values:VIZ:MED-11 | hints: x=n/a y=n/a sort=desc zero=n/a agg=none colour=status | assumes=app-monitor
```
