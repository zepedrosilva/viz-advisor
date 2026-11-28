# Presentation

Medium values `slide-live` and `slide-read`. Rule rows are in `rules.md`; thresholds in SKILL.md.

## Live or read-ahead

The same data can need a different form. Classify first (VIZ:DEC-02); if unknown and it changes the form, that is the one question, suggesting `slide-live`.

| Aspect | Live (`slide-live`) | Read-ahead (`slide-read`) |
|---|---|---|
| Pace | Presenter-paced; the audience cannot study the slide | Reader-paced; read like a document |
| Comparisons per visual | One, with emphasis (VIZ:MED-01) | Several allowed (VIZ:MED-02) |
| Tables | Up to the live-slide row threshold; the rest in the appendix | Denser tables are fine |
| Small multiples | Few panels, or split across slides | Fine |
| Numbers | Big-number slide with one line of context | Numbers in tables or prose |
| Busy chart | Build steps, one series at a time (VIZ:MED-03) | Keep the full chart |
| Exact values | Appendix or handout (VIZ:MED-10) | In the slide or appendix |
| Diagram nodes | Live-slide cap | Read-ahead cap |
| Uncertainty | Band, or animated outcome samples (VIZ:UNC-03) | Band or dotplot |

## One message per slide (VIZ:MED-04)

- A slide states its takeaway as a sentence headline, and the visual is the evidence for it (source S1 in `rules.md`).
- A request with several takeaways gets several visuals: output a slide sequence, one line per slide with `role=slide <n>`. Peer figures read together (a KPI row for "the month at a glance") are one takeaway.
- A contrast in one sentence over the same period ("costs fell while headcount grew") is one takeaway: one slide, with two aligned charts or both series indexed to 100 (VIZ:SHP-05, VIZ:MED-04). Use two slides only when each half needs its own explanation, period or breakdown. The audience defaults to `exec` (or `general`) in `assumes=`; it is not the question.
- The takeaway decides the emphasis: name the standout item in the form, for example "sorted bars, north standing out".
- A slide that only repeats the headline in a chart can be a big-number slide or a sentence instead (VIZ:GAT-01).

## Audience

- `exec` and `general`: emphasis, sorted bars, lines, big numbers; index to 100 or two aligned charts instead of dual axes (VIZ:SHP-05, VIZ:AVD-02); histogram rather than box plot (VIZ:FRM-09); dotplot or frequency framing for uncertainty (VIZ:UNC-02).
- `trained`: box plots, cumulative distributions, connected scatter and dual axes may be kept when the conditions in `avoid.md` hold. This split is an assumption: no source was found for chart literacy by audience.

## Filled intake block

Request: "Quarterly review for leadership, live: revenue grew, north drove it, churn is the risk."

```yaml
takeaway: revenue grew 12%; north drove the growth; churn is nearing its limit
audience: exec
medium: slide-live
precision: decision
data: quarterly revenue, 8 quarters; growth by region, 6 regions; monthly churn rate with a target limit
assumes: no interaction; full tables go to the appendix
```

## Slide sequence example

```
role=slide 1 | takeaway=Revenue grew 12% this quarter | form=big-number slide with a sparkline of the last 8 quarters | because=One number is the news; the small line shows it keeps rising | why=VIZ:GAT-01,VIZ:GAT-02,VIZ:MED-04 | avoid=one-bar chart:VIZ:AVD-01 | hints: x=quarter y=revenue sort=none zero=n/a agg=sum colour=emphasis | assumes=slide-live, exec
role=slide 2 | takeaway=North drove most of the growth | form=sorted horizontal bars of growth by region, north standing out | because=Sorted bars make the leader obvious at a distance | why=VIZ:FRM-01,VIZ:FRM-03 | avoid=pie:VIZ:FRM-04 | hints: x=growth y=region sort=desc zero=yes agg=sum colour=emphasis | assumes=slide-live, exec
role=slide 3 | takeaway=Churn is rising toward the target limit | form=line of monthly churn with a target reference line | because=The line shows the climb and the target line shows how close it is | why=VIZ:FRM-02,VIZ:FRM-07 | avoid=gauge:VIZ:AVD-04 | hints: x=month y=churn rate sort=none zero=yes agg=rate colour=status | assumes=slide-live, exec; full table in the appendix (VIZ:MED-10)
```

Values in the examples are invented for illustration.

## Not covered

Slide layout, fonts, templates and colours are out of scope; the output ends at the choice.
