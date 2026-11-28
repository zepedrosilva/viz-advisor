# Uncertainty and forecasts

Use when the data has a range, an interval, a forecast or a spread the decision depends on. Rule rows are in `rules.md` (UNC). Sources S3 and S4 are listed there.

## Rules in brief

- A forecast shows actuals plus a band, and the band says what it is: which interval, from which model or method (VIZ:UNC-01).
- For general audiences, for one estimate or a comparison (not a forecast trajectory, which keeps its defined band), prefer a quantile dotplot or frequency framing ("in 8 of 10 simulated outcomes...") over error bars, which are often misread (VIZ:UNC-02; S3 found animated outcome samples beat error bars for judging whether an order is reliable).
- In a live presentation, or online, animated outcome samples are an option; not in print (VIZ:UNC-03).
- A bare point estimate is flagged when the decision depends on the range (VIZ:UNC-04).

## Form by question and audience

| Question | General or exec | Trained |
|---|---|---|
| Where is this heading? | Line of actuals, then a shaded band for the forecast, with a sentence on what the band means | Same, optionally graded bands |
| How sure are we of one estimate? | Sentence with the range, or a quantile dotplot | Point with interval |
| Is A really above B? | Frequency framing, or animated outcome samples when live | Intervals side by side, or the difference with its interval |
| How spread out is it? | Histogram (VIZ:FRM-09) | Box plot, violin or cumulative distribution |
| Will we cross the limit? | Band against a threshold line, with the chance stated in words | Same, with the probability |

## Choosing whether to show it

- Show the range when the decision changes inside it (a launch date, a budget limit, a target).
- Omit it, and say so in `assumes=`, when the range is small relative to the takeaway and nobody acts on it.
- If the source gives no range for a forecast, state that in the output instead of inventing one.

## Encoding hints

- `colour=sequential` for graded bands; `colour=emphasis` for the actuals line against a muted band.
- `zero=yes` for counts and amounts; a rate may start above zero per `forms.md` section 2.
- Name the interval in `assumes=`, for example `assumes=80% interval from the planning model`.

## Not covered

Statistical method, interval calculation and simulation are out of scope; the kit chooses how to show a range the user already has.
