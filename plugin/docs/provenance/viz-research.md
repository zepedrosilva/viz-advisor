# Viz research brief
Date: 2026-11-18. Scope: choose the right visual form (chart, diagram, table, KPI tile or plain sentence) for a reader's question and the data, say why, and say what to avoid. Selection only. Implementation, libraries, lint, colour and contrast tooling, page layout and theming are out of scope and appear here only as notes. Kit code VIZ, core skill `choose`, archetypes workflow and review. Source material: the user-supplied report "Building a Token-Efficient Visualization Selection Plugin for Claude Code" (589 lines, read in full; call it "the report"). The report answers most of Track A at survey level; this brief verifies its selection claims against primary sources and runs Track B, which the report only covered in part.

Label key: **standard** (formal standard), **research** (peer-reviewed empirical result), **vendor** (vendor or publisher guidance), **opinion** (named practitioner), **inferred** (our deduction, treat as an assumption).

## TL;DR
- Stance: choose the form from the reader's question first (Munzner what-why-how, FT purposes), the data shape second, medium and audience third. The first decision is "is a chart the wrong tool?" Text, KPI tile or table when the answer is 1-4 numbers or exact lookup. This decision is the biggest gap in existing skills.
- Rules belong in code or a table, not in model taste. DracoGPT shows GPT-family models diverge from human-experiment guidance; a 2026 study shows LLMs detect common chart-rule violations well but subtle perceptual rules poorly. Keep the SKILL.md router small and put thresholds in a deterministic `recommend`.
- Most report claims check out (FT nine categories, Cleveland-McGill order, Draco 2 86% and 18/147, DracoGPT 63.54% and 23.09%, LIDA VER 3.5% and the summary ablation). Wrong or stale: the 25-30 node limit has no source (practitioner range is 7-20); "pie over 5 slices" is vendor convention, not a research finding (Spence and Lewandowsky found pie and bar similar); AntV CKB is real but about five years old and covers charts only; Datawrapper softened its dual-axis stance in July 2026.
- Biggest overlap risk: Claude Code's built-in `/dataviz` (v2.1.198, July 2026) already "picks the chart form for the data" per the official commands page. The profile calls it "colour and layout craft" only; that is incomplete. VIZ must differentiate on non-chart forms (sentence, KPI, table, diagrams), the review archetype, the data profile and a stable one-line output.
- Gaps VIZ fills: a "chart or not" gate, diagram-type selection with size limits, a review mode that judges a visual choice (not code), a deterministic data profile, and a one-line seam output. No surveyed skill does all of these.

## Sources (track A)
| # | Source | Type | Date | Key points |
|---|---|---|---|---|
| A1 | [FT Visual Vocabulary, chart-doctor repo](https://github.com/Financial-Times/chart-doctor/tree/main/visual-vocabulary) | vendor (publisher) | undated page; checked 2026-11-18 | Nine categories confirmed: deviation, correlation, ranking, distribution, change over time, part-to-whole, magnitude, spatial, flow. Page states "Copyright The Financial Times Limited, all rights reserved": reuse the taxonomy as an idea, do not copy the poster or chart lists verbatim. Stated aim: help readers recognise where charts can work alongside words. |
| A2 | [Cleveland and McGill 1984, JASA 79(387)](https://math.pku.edu.cn/teachers/xirb/Courses/biostatistics/Biostatistics2016/GraphicalPerception_Jasa1984.pdf) (via search summary) | research | 1984 | Ranking, most to least accurate: position on a common scale; position on non-aligned scales; length, direction, angle; area; volume and curvature; shading and colour. Position was 1.4-2.5x more accurate than length and about 1.96x more accurate than angle. |
| A3 | [Heer and Bostock 2010, CHI](http://vis.stanford.edu/files/2010-MTurk-CHI.pdf) (via search summary) | research | 2010 | Replicated the ranking on Mechanical Turk (50 subjects per task) and extended it to pie, bubble and treemap area encodings; results consistent with Cleveland-McGill. |
| A4 | [The Risks of Ranking, arXiv 2212.10533](https://arxiv.org/pdf/2212.10533) (via search summary) | research | 2022 | Bayesian re-analysis: the main ambiguity is the exact order of non-bar types. Bars are reliably best; do not over-trust fine ordering below that. |
| A5 | [Marks, Channels, and Dead Ends, arXiv 2608.07834](https://arxiv.org/abs/2608.07834) | research (critique) | 2026-08-08 | Argues the marks-and-channels perception model is "fundamentally flawed" and proposes image-based evaluation. Not in the report. Record as a dissent; it does not change selection practice yet. |
| A6 | [Mackinlay 1986, ACM TOG 5(2)](https://dl.acm.org/doi/10.1145/22949.22950) (via search summary) | research | 1986 | APT; expressiveness and effectiveness criteria; importance ordering (encode the most important information most accurately). The report's per-data-type ranking (nominal: position, hue, texture, shape) was not re-checked in the primary text. |
| A7 | Munzner, Visualization Analysis and Design (CRC, 2014), via [course slides](https://www.cs.ubc.ca/~tmm/talks/minicourse14/minicourse14-session1.pdf) | recognised book | 2014 | What (data abstraction), why (task), how (idiom); nested model of four levels; expressiveness and effectiveness. I read slides and summaries, not the book. |
| A8 | [data-to-viz.com](https://www.data-to-viz.com/) and [caveats](https://www.data-to-viz.com/caveats.html) (Holtz and Healy) | practitioner | undated | Decision tree by data type; 61 caveat flashcards plus 9 extras: cut y-axis, dual y-axis, 3D, pie, spaghetti, sort bars, rainbow, stacked charts, overplotting, bubble by area. Numeric thresholds are rare: legends become a concern at about 14 groups. No threshold for pie or spaghetti. Content licence not stated on the page. |
| A9 | [Draco 2, arXiv 2308.14247](https://arxiv.org/html/2308.14247) (Yang, Gyarmati, Zeng, Moritz) | research | 2023 | Confirmed quotes: "the two systems agreed on the ranking 86% of the time" (100 pairs, Kim and Heer data); "only a small subset of the defined soft constraints (18 out of 147)" matter in the first query example; a later, more partial query involved 40 of 147. Hard constraints "span the space of all designs considered valid"; soft constraints "define the preferences". The paper does not give a hard-constraint count. Repo [cmudig/draco2](https://github.com/cmudig/draco2) is MIT, 118 stars, empty Releases section. |
| A10 | [DracoGPT, arXiv 2408.06845 (v2 Oct 2024)](https://arxiv.org/html/2408.06845v2) (Wang, Gordon, Battle, Heer; TVCG, VIS 2024) | research | 2024 | Abstract: both pipelines "substantially diverge from guidelines drawn from human subjects experiments". Verified numbers: GPT4-Turbo matched Kim et al. labels 63.54% (GPT4 56.51%, GPT3.5-Turbo 9.98%); inconsistent responses on order swaps: GPT4-Turbo 23.09%, GPT4 28.56%, GPT3.5-Turbo 72.48%; "Chart 1" chosen in 92.71% (GPT4) and 96.53% (GPT3.5) of inconsistent cases, a positional bias. Correction to the report: GPT4-Turbo did not show the bias (37.59%). Only three OpenAI models, 2024: directional for Claude models, not proof. |
| A11 | [Do LLMs understand data visualization rules? arXiv 2602.20137](https://arxiv.org/abs/2602.20137) | research | 2026-02-23 | Not in the report. 2,000 Vega-Lite specs with Draco-derived violations. Common violations detected well (F1 up to 0.82); subtle perceptual rules poorly (F1 below 0.15 for some). Natural-language rule phrasing helped smaller models by up to 150%. Supports "rules in code, language-phrased rules for the model". |
| A12 | [LIDA, ACL 2023 demo, arXiv 2303.02927](https://arxiv.org/html/2303.02927); [README](https://github.com/microsoft/lida) | research / vendor | 2023 | Verified: "lida is able to generate visualizations with a low error rate (ver = 3.5%)"; "including a summary leads to reduced error rate compared to simply adding field names (schema) as summary". Benchmark: 57 vega datasets. The report's "n=2,280, GPT-3.5, baseline over 10%" is only partly confirmed: README says over 2,200 visualizations and "compared to a baseline of over 10% error rate" without naming the baseline. MIT. This is a code-generation error rate, not a chart-choice quality result; use it only as support for profiling data before choosing. |
| A13 | [AntV chart knowledge base, npm @antv/knowledge](https://registry.npmjs.org/@antv/knowledge) and [npm page](https://www.npmjs.com/package/@antv/knowledge) | vendor | v1.1.4, about 5 years old | MIT. JSON chart wiki keyed by chart id with fields id, name, alias, family, def, purpose (for example Comparison, Trend, Anomaly), coord, category, shape, dataPres (field slots with min/max quantity and field conditions such as Time, Ordinal, Nominal, Interval), channel, recRate. Charts only: no diagrams, tables or text forms. Older source walk-through: 43 chart types, 11 advisor rules. |
| A14 | [AVA rule walk-through (cnblogs, Chinese, older)](https://www.cnblogs.com/EnSnail/p/13835236.html); [@antv/chart-advisor on npm](https://www.npmjs.com/package/@antv/chart-advisor) | vendor / secondary | older; chart-advisor 2.0.4 | Rule set: hard rules data-check, data-field-qty, no-redundant-field, purpose-check; soft rules series-qty-limit (pie, donut, rose limit 6, radar limit 8, score 2/series count), diff-pie-sector, limit-series, nominal-enum-combinatorial. advise() and lint() split confirmed. Package last published about four years ago. |
| A15 | [VizLinter, TVCG 2022, arXiv 2108.10299](https://arxiv.org/html/2108.10299) | research | 2021 | 41-rule ASP rule base plus a fixer; about 90% of suggested fixes accepted (alphaxiv summary). Evidence that chart rules are mechanically checkable. |
| A16 | [Datawrapper, What to consider when creating pie charts](https://www.datawrapper.de/blog/pie-charts) | vendor | undated | "five max" slices; pie of two values is effectively one number, say it in text; weak for comparing slices; best for shares near 25/50/75%; do not compare two totals with two pies (use stacked bar); group small slices into "others". |
| A17 | [Datawrapper, dual axes](https://www.datawrapper.de/blog/dualaxis) and [why I changed my mind](https://www.datawrapper.de/blog/why-i-changed-my-mind-on-dual-axis-charts) | vendor | 2018, edited July 2026 | Original: scales are arbitrary and can mislead; alternatives: side-by-side charts, indexed chart, prioritise and label, connected scatterplot. July 2026 edit: dual axes can be best when readers navigate a situation, absolute levels matter or peak timing and composition are the focus, and trained audiences (finance) are not necessarily misled; general audiences still better served by alternatives. |
| A18 | [Isenberg et al. 2011, dual-scale charts, TVCG](https://www.lri.fr/~isenberg/publications/papers/Isenberg_2011_ASO.pdf) (via search summary) | research | 2011 | Superimposed dual-scale charts performed poorly on accuracy and time (small study; Datawrapper's summary says 15 participants). |
| A19 | [Datawrapper Academy, why bars start at zero](https://www.datawrapper.de/academy/why-our-column-and-bar-charts-start-at-zero); [Pandey et al. 2015, CHI](https://dl.acm.org/doi/10.1145/2702123.2702608); [Correll et al., Truncating the y-axis](https://arxiv.org/pdf/1907.02035) | vendor + research | 2015, 2019 | Truncated bar axes exaggerate the message (mean rating 2.77 vs 1.45 control, 1-5 scale, per preprint snippet). Line charts and dot plots may start above zero; Correll finds exaggeration also occurs on lines, so the exception is conditional (a small but important change is invisible at zero). |
| A20 | [Spence and Lewandowsky 1991, Applied Cognitive Psychology](https://onlinelibrary.wiley.com/doi/abs/10.1002/acp.2350050106) (abstract via search) and [Kosara 2019, EuroVis](https://media.eagereyes.org/papers/2019/Kosara-EuroVis-2019b.pdf) | research | 1991, 2019 | Abstract: little to choose between pie and bar, pie slightly ahead for complicated judgements; both better than a table for the proportion tasks studied. Contradicts the blanket "pies are bad" heuristic. |
| A21 | [EU data visualisation guide, number of series](https://data.europa.eu/apps/data-visualisation-guide/number-of-series) | vendor (EU publications office academy) | 2023 footer | Too many lines become spaghetti; the limit depends on chart size, how often lines cross and how close values are. Gives no number. Alternatives: highlight important series with a muted rest, or small multiples with shared axes. |
| A22 | Few, Show Me the Numbers, via [Perceptual Edge white paper](https://www.perceptualedge.com/articles/Whitepapers/Communicating_Numbers.pdf) and [search summaries](https://www.perceptualedge.com/articles/visual_business_intelligence/save_the_pies_for_dessert.pdf) | opinion (recognised authority) | 2004-2012 | PDF text not extractable here; the search summary of the Perceptual Edge documents says tables work best for looking up individual values and when values must be precise; secondary summaries add comparing individual values, summary plus detail together, and more than one unit of measure; graphs for patterns and relationships. If both are needed, show both. Re-verify the full lists before quoting. |
| A23 | [Few, Bullet Graph Design Specification](https://www.perceptualedge.com/articles/misc/Bullet_Graph_Design_Spec.pdf) (via search) | opinion | rev. 2013-10 | Bullet graph developed to replace gauges and meters on dashboards (gauges show too little, take too much space, carry decoration). |
| A24 | [Borland and Taylor 2007, rainbow colour map](https://www.sci.utah.edu/~kpotter/Library/Papers/borland:2007:RCCH/index.html) | research | 2007 | Standard citation for "avoid rainbow for ordered data". A 2023 CG&A paper, [Rainbow Colormaps Are Not All Bad](https://dl.acm.org/doi/abs/10.1109/MCG.2023.3246111), calls the rule dogma. Record both; keep the rule as flag-only. |
| A25 | [WCAG 2.2 SC 1.4.1 Use of Color](https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html) | standard | updated 2025-09-16 | Level A: colour is not the only visual means of conveying information. Backs the "colour never the only cue" enforce rule. |
| A26 | [C4 model, diagrams](https://c4model.com/diagrams); [dynamic](https://c4model.com/diagrams/dynamic); [checklist](https://c4model.com/diagrams/checklist) | recognised practitioner (Simon Brown) | checked 2026-11-18 | Context and container diagrams are enough for most teams ("you don't need to use all 4 levels"). Dynamic diagrams: a runtime collaboration for one feature or flow, used sparingly; resembles a sequence diagram. No element-count guidance on the site. Review checklist: title, type and scope, legend, named elements, labelled arrows. |
| A27 | [Google developer documentation style guide, images](https://developers.google.com/style/images) | vendor | checked 2026-11-18 | Use an image only for what is hard to say in words; give a text equivalent; new information goes in text, not only in the figure. Backs "sentence beats diagram when it only repeats prose". |
| A28 | Diagram size sources, via [search summary](https://visual-paradigm.com/guide/c4-container-diagram-a-practical-guide-for-beginners/) of Visual Paradigm, diagrams.us, ArchitectureDiagram.ai, Archyl | opinion (vendors and bloggers) | undated | Split thresholds: 7-9 nodes (Visual Paradigm, "7+-2", a loose reference to Miller's memory work, no cited diagram evidence), about 15 (ArchitectureDiagram.ai, Visual Paradigm complete guide), 15-20 or more (Archyl, booksofall). More than 3-4 crossing arrows is "unreadable" per ArchitectureDiagram.ai. One zoom level per diagram (Archyl). |
| A29 | [Mermaid syntax reference](https://mermaid.js.org/intro/syntax-reference.html), [config schema](https://mermaid.js.org/config/schema-docs/config.html), [xyChart](https://mermaid.js.org/syntax/xyChart.html), [C4](https://mermaid.js.org/syntax/c4.html) | vendor docs | checked 2026-11-18 | 32 diagram entries; beta-marked: swimlanes, use case, architecture, radar, venn, wardley, cynefin, treeView. C4 is not marked beta on the current page (the report said "experimental"; I could not find that wording) but several C4 features are unsupported. XY chart: only bar and line, labels on lines only, no series limit stated. Defaults: maxTextSize 50000 characters, maxEdges 500: these are hard renderer limits, not readability guidance. Note only; implementation is out of scope. |
| A30 | [Claude Code skills docs](https://code.claude.com/docs/en/skills.md); [Agent Skills spec](https://agentskills.io/specification) | vendor / standard | checked 2026-11-18 | Confirmed: combined description and when_to_use capped at 1,536 characters in the listing (configurable); listing budget scales at 1% of the context window and drops least-invoked descriptions first; SKILL.md under 500 lines; spec description max 1,024 characters; instructions under 5,000 tokens recommended. |

## Existing skills and tools (track B)
Popularity figures come from skills.sh, GitHub pages and third-party directories fetched 2026-11-18; directories disagree with each other, so treat them as rough. No scripts were run and nothing was installed.

| Name | Publisher | Signal | Covers | Borrow | Gaps vs our intent | License |
|---|---|---|---|---|---|---|
| Built-in `/dataviz` | Anthropic (Claude Code v2.1.198, [changelog week 27](https://code.claude.com/docs/en/whats-new/2026-w27), [commands page](https://code.claude.com/docs/en/commands.md)) | Ships by default | Official text: picks the chart form for the data, colour by role, palette validation with a bundled script, mark, interaction and accessibility rules | Its existence: link to it for colour and implementation, and match its "is it even a chart" intent without copying | Official description does not mention diagrams, tables as an alternative, review of an existing choice, or a data profile. I did not read its reference files; unofficial copies of its text exist on GitHub and I did not use them (unauthorised reproduction) | Proprietary bundled; not stated |
| data-visualization | Anthropic, [knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) ([skill file](https://github.com/anthropics/knowledge-work-plugins/blob/main/data/skills/data-visualization/SKILL.md)); [skills.sh](https://www.skills.sh/anthropics/knowledge-work-plugins/data-visualization) | 15.0K installs; repo 36.5K stars; passed three skills.sh audits | About 305 lines: selection table (trend, comparison, ranking, composition, distribution, correlation, geography, flows, KPIs) with a "when not to use" list; Python patterns; design principles; accessibility | Table shape: data relationship, recommended, alternative, avoid. Its rules: pie only under six categories and rough comparison; dual axes with caution; bars from zero; sort by value | No table-versus-chart rule (tables appear only as an accessibility fallback); Python-only code; no diagrams; no review mode | Apache-2.0 (repo) |
| chart-selection | [sj2407](https://github.com/sj2407/chart-selection) | 0 stars, 1 commit (low popularity; strongest structure) | State the one-sentence takeaway, map to one of 12 families, pick from a family reference; 22 named anti-patterns; about 135 chart types; tie-breakers by categories, series, points, audience, precision versus shape | Question-first intake; tie-breaker axes (category count, series count, point count, audience, precision versus shape); dual-axis alternatives list | Unproven (no evals seen); heavy: 12 reference files plus a React atlas; diagrams only as flow/network forms; no plain-sentence option | MIT |
| dataviz-skills (roast-my-chart, caveats) | [holtzy](https://github.com/holtzy/dataviz-skills), author of data-to-viz | 80 stars, 24 commits | `roast-my-chart` reviews a finished chart against the 61 Data to Viz caveats and returns prioritised fixes; other skills are D3, ggplot2, matplotlib craft | The review pattern for VIZ review mode: findings ranked, each with a fix. Caveat taxonomy as an idea source | Selection of the form before building is not covered; most skills are implementation | MIT |
| viz-engineering-skills | [JoaZaech](https://github.com/JoaZaech/viz-engineering-skills) | 0 stars, 4 commits, v0.2.0 | Six skills following Munzner's nested model: domain, data abstraction, task abstraction, encoding, prototype, iterate | The ordering principle: fix the outermost wrong block, do not restyle (maps to "wrong form, not wrong colour") | Six-skill pipeline is far too heavy for a one-line choice; builds five D3 prototypes; figures from Munzner's book stay under authors' terms | MIT (text and code) |
| chart-visualization | [antvis/chart-visualization-skills](https://github.com/antvis/chart-visualization-skills) | 536 stars; 63 commits; directory install counts 4.9K to 6.5K (inconsistent); claims 98.2% on 174 test cases (method not shown) | Picks among 26+ chart types, then posts a JSON request to a hosted renderer and returns an image link; companion skills for G2, G6, X6 | Chart-type vocabulary grouped by purpose (comparison, trend, distribution, proportion, hierarchy, relationship, process, table) | Sends the user's data to a remote endpoint (antv-studio.alipay.com); selection is a prose guide, not a rule set; tied to AntV | MIT |
| data-visualization | [inference-sh/skills](https://github.com/inference-sh/skills) via [claudemarketplaces](https://claudemarketplaces.com/skills/inference-sh/skills/data-visualization) | repo 814 stars; skills.sh counts disagree (6 to 1.1K) | Per directory summary: chart selection table with "what not to use", sequential and diverging palettes, bars from zero, annotation | Nothing beyond the Anthropic skill, as far as seen | I could not fetch the SKILL.md (404); low confidence, summary only | MIT (repo) |
| dataviz (qwen-code) | [QwenLM](https://tessl.io/registry/skills/github/QwenLM/qwen-code/dataviz) | Tessl score 62 overall, 78% quality | Workflow: identify the analytic task, choose the simplest form, state the finding in the title, pick colour, check anti-patterns; references include `choosing-a-form.md` | "Choose the simplest form"; "avoid dual axes unless both series share a clearly explained transformation" | Reference files not visible to me | Not stated on the page I read |
| dataviz-selector | [skthewimp](https://github.com/skthewimp/karthik-data-visualization-skill) | 52 stars | Decides which form fits a claim, including when a table beats a chart | Closest in intent to VIZ's first gate | Rules not visible to me; unread | MIT |
| chart-visualization | [bytedance/deer-flow on skills.sh](https://www.skills.sh/bytedance/deer-flow/chart-visualization) | 2.3K installs (directory report) | Selects among 26 chart types and generates an image with a script | Nothing new | Generation-focused | not checked |
| Draco 2 | CMU/UW, [repo](https://github.com/cmudig/draco2) | 118 stars, MIT | Hard and soft constraints over charts, solved with ASP (clingo); weights can be learned from ranked pairs | Hard-versus-soft split in the rule model; "a small rule set does most of the work" | Needs a solver and Vega-Lite; research prototype | MIT |
| AVA CKB and ChartAdvisor | AntV, [AVA](https://github.com/antvis/AVA) | AVA 1,095 commits; packages stale (CKB 1.1.4 about 5 years, advisor 2.0.4 about 4 years) | Chart knowledge JSON; advise() versus lint() | Schema ideas: purpose list, data prerequisites (min/max field counts and field types), recommended-rate per chart; deterministic rules versus overridable lint | Charts only; stale; do not depend | MIT |
| VizLinter | [Chen et al.](https://arxiv.org/html/2108.10299) | 41 rules, TVCG 2022 | Linter and fixer on Vega-Lite | Evidence for what is mechanically checkable | Code-level, so out of scope for choice review | not checked |

Local-skill note: `living-architecture` and `codebase-explainer` exist in the user's environment (per the profile) and generate diagrams; I did not inspect them. The organisation catalogue was not searched (no suitable tool in this run).

## Heuristics
| Heuristic | Value | Label | Source |
|---|---|---|---|
| Channel accuracy order for quantities | position common scale, then non-aligned position, then length/direction/angle, then area, then volume/curvature, then shade/colour | research | A2, A3, A4 |
| Purpose taxonomy | FT nine: deviation, correlation, ranking, distribution, change over time, part-to-whole, magnitude, spatial, flow | vendor (publisher taxonomy) | A1 |
| Answer is 1-4 numbers: use text, KPI tile or a table, not a chart | 1-4 | inferred (matches Datawrapper "two-value pie is one number" and Few's lookup rule; no source gives the number 4) | A16, A22 |
| Exact lookup, mixed units, summary plus detail: table | qualitative | opinion (Few) | A22 |
| Shape, trend, pattern or relationship is the message: chart | qualitative | opinion (Few) | A22 |
| Pie or donut maximum slices | 5 (Datawrapper), 6 (AVA rule), 4 (Rost via secondary), 10 (Kosara via secondary) | vendor and opinion; ranges conflict | A16, A14 |
| Pie only for one total and its shares; never two pies to compare totals | rule | vendor | A16 |
| Pie versus bar accuracy | roughly equal for simple proportions | research | A20 (contradicts blanket "avoid pie") |
| Bar and column baseline | zero, always | vendor guidance backed by research | A19 |
| Line baseline | may start above zero when a small change would otherwise be invisible | vendor, conditional | A19 |
| Dual y-axis | avoid for general audiences; allowed for trained audiences or when absolute levels or peak timing matter; alternatives: two charts, indexed, label, connected scatter | vendor (softened 2026) and research (n=15) | A17, A18 |
| Line series before "spaghetti" | about 4-7 (practitioner range), no number from the EU guide | opinion | A21 and search summary |
| More than the cap of series: highlight one with muted rest, or small multiples with shared axes | rule | vendor | A21 |
| Legend becomes a problem | about 14 groups | opinion | A8 |
| Sort bars by value unless the order is natural | rule | opinion (data-to-viz, Anthropic skill) | A8 |
| Rainbow colour for ordered data | avoid (flag only) | research with dissent | A24 |
| Colour never the only cue | rule | standard (WCAG 1.4.1, level A) | A25 |
| Gauges: use bullet graph for value against target | rule | opinion (Few) | A23 |
| Mean-only summary of skewed data | flag | inferred (no primary source fetched; recheck with Wilke or similar) | none |
| C4: context and container levels cover most needs | levels 1-2 | opinion (Simon Brown) | A26 |
| Diagram split threshold | about 7-9 (strict), about 15 (common), 20 plus (lenient); report's 25-30 unsupported | opinion; ranges conflict; the kit's number is an assumption | A28 |
| Sequence diagram participant cap | report says 8 or fewer | inferred (no source found) | none |
| Diagram only when it explains something hard to say in words; give a text equivalent | rule | vendor | A27 |
| One zoom level per diagram; one concern per diagram; label every arrow; add title, legend | rule | opinion plus C4 checklist | A26, A28 |
| Stacked area: avoid negatives, more than 4 layers | report's value | inferred (not verified) | none |
| More than 7 categorical hues | report's value | inferred (data-to-viz gives about 14 for legends) | A8 |
| LLMs as chart-choice judges | unreliable on perceptual preference; fair on common violations | research (2024 and 2026, other models untested) | A10, A11 |

## Candidate principles and rule families
Principles (draft, for kit design):
1. Question before data: state the reader's question in one sentence; the form follows from it (Munzner why before how).
2. Ask first whether a chart is the wrong tool: sentence, KPI tile or table before any chart.
3. Put the key comparison on the most accurate channel; avoid area, angle and colour for primary comparisons.
4. Data shape constrains the form: profile before choosing, never read raw data into context.
5. Rules live in a table and code, phrased in natural language for the model; the model applies them but does not invent thresholds.
6. State the choice in one line with a reason and an "avoid": a stable seam an implementation kit can consume.
7. Diagrams are chosen by the question they answer (structure, interaction over time, lifecycle, data model, process, plan), then trimmed to one level and a size cap.
8. Distinguish enforce from flag: enforce what research or WCAG supports; flag what is convention or contested (dual axes, rainbow, pie slice counts).

Rule families (reuse cross-domain first):
| Prefix | Meaning | Status |
|---|---|---|
| ACC | Declaration of purpose, audience, medium, precision need (reuse of the framework's ACC/DEC) | reuse |
| CAP | Limits and budgets: slices, series, nodes, categories | reuse |
| EVD | Findings that need the data profile as evidence (skew, cardinality, sum-to-whole, negatives) | reuse |
| FRM | Form choice: sentence, KPI, table, chart, diagram | new, register |
| ENC | Encoding: channel, sort, baseline, aggregation | new, register |
| DGM | Diagram type and size | new, register |
| ACX | Access: colour not the only cue, text alternative, table fallback (selection-level only) | new, register |

## Draft rules (superseded by the shipped catalogue in skills/choose/references/rules.md; ids here do not match it)
Severity follows the framework: MUST, SHOULD, MAY. Detect says what a reviewer or script reads from the request, data profile or existing artefact.

| ID | Sev | Assertion | Detect | Remediation | Source |
|---|---|---|---|---|---|
| VIZ:ACC-01 | MUST | The choice states the reader's question, medium and audience. | Request lacks a question, or medium or audience is unknown and changes the choice | State an assumption in one line; ask only if two readings would mislead differently | A7 (Munzner) |
| VIZ:FRM-01 | MUST | When the answer is 1-4 numbers, use a sentence, KPI tile or table, not a chart. | Profile: 1-4 values; or request names "chart" for 1-4 numbers | Sentence for 1-2 numbers; KPI tile with delta for 3-4 dashboard values; table in docs | A16, A22; threshold inferred |
| VIZ:FRM-02 | MUST | When exact values, lookup, mixed units or summary plus detail are the need, offer a table (alone or with a chart). | Request says exact, lookup, compare precisely; fields with different units | Table; add a chart only if shape also matters | A22 |
| VIZ:FRM-03 | SHOULD | When shape, trend, distribution or relationship is the message, use a chart, and say which question it answers. | Purpose classified as trend, distribution, correlation | Pick from the purpose x data-shape table | A1, A22 |
| VIZ:FRM-04 | SHOULD | A diagram is used only when it explains something hard to say in words, and has a text equivalent. | Diagram proposed for a small or linear fact | Prose or list; keep the diagram and add a one-sentence summary | A27 |
| VIZ:ENC-01 | MUST | Rankings and magnitude comparisons of nominal items use sorted bars (horizontal for long labels), top N plus "other" above about 15 items. | Nominal x quantitative, ranking purpose | Sorted horizontal bar; dot plot or lollipop as alternative | A2, A8, A1; the 15 is inferred |
| VIZ:ENC-02 | MUST | Bar and column charts use a zero baseline. | Encoding hints show non-zero scale for a bar | Zero baseline, or switch to dot plot or line | A19 |
| VIZ:ENC-03 | MUST | Lines connect ordered or temporal x only. | Line proposed for nominal x | Bars | A8 (connect only when the sequence is meaningful) |
| VIZ:ENC-04 | SHOULD | Pie or donut only for one total with few parts (at most 5), parts that sum to a whole; otherwise sorted or stacked bars. | Parts do not sum to a whole, more than 5 parts, or two pies compared | 100% stacked bar, sorted bar, or sentence if 2 parts | A16, A14, A20; 5 is a vendor convention |
| VIZ:ENC-05 | SHOULD | Choose the position-on-common-scale encoding for the main comparison; avoid area, angle, 3D and shade for it. | Bubble, treemap, radial or gauge proposed for precise comparison | Bar, dot plot, bullet graph | A2, A3, A23 |
| VIZ:ACX-01 | MUST | Colour is never the only cue for a distinction the reader needs. | Encoding relies on colour only (no label, shape, position or text) | Direct labels, position, or pattern | A25 (WCAG 1.4.1) |
| VIZ:ACX-02 | SHOULD | A table or text fallback exists when exact values matter or the chart is the only carrier of a finding. | Chart proposed with no stated fallback in a doc or report | Add a data table or a one-sentence finding | A27, A22 |
| VIZ:CAP-01 | SHOULD | Line charts carry few series (assumed 5); more use highlight-one-and-mute or small multiples with shared axes. | Series count in profile | Highlight plus grey, or facet | A21; 5 is opinion |
| VIZ:CAP-02 | SHOULD | A diagram has one level and a node cap (assumed 15, hard stop 25); above it split into views. | Node count, or mixed abstraction levels | Context plus per-domain views | A26, A28; numbers are assumptions |
| VIZ:DGM-01 | SHOULD | Pick the diagram by question: structure (context or container), interaction over time (sequence), lifecycle (state), data model (entity-relationship), process or decision (flowchart), plan or history (timeline or table). | Request wording; diagram proposed that does not match | Switch type; do not use a flowchart for message order | A26, A27, A29; mapping is practitioner convention |
| VIZ:DGM-02 | MAY | Prefer C4 levels 1-2 for system overviews; skip component and code levels unless asked. | System-overview request | Context plus container only | A26 |
| VIZ:DGM-03 | SHOULD | Diagram has a title, labelled arrows, a legend if symbols vary. | Reviewing an existing diagram | Add them | A26 checklist |
| VIZ:ENC-06 | MAY (flag) | Dual axes are flagged; recommend two aligned charts, an indexed line or a labelled single series first. | Two y-axes proposed | Alternatives from A17; allow when audience is trained and absolute levels matter | A17, A18 |
| VIZ:ENC-07 | MAY (flag) | Mean-only summary of skewed data is flagged. | Profile skew high, single aggregate | Histogram or ECDF plus percentiles, or median with spread | inferred |
| VIZ:ENC-08 | MAY (flag) | Rainbow colour maps for ordered data are flagged. | Colormap named jet, rainbow, hsv | Single-hue or perceptually uniform ramp | A24 |
| VIZ:EVD-01 | SHOULD | Choice that depends on skew, cardinality, negatives or sum-to-whole cites the data profile, not an assumption. | Data file given but no profile output | Run `profile`; label as an assumption if no data | A12 (support only) |

## Technology differences
Selection is engine-agnostic. Differences that touch the choice:
- Rendering availability changes the diagram or chart pick, not the question. Mermaid renders natively on GitHub, GitLab, and many docs tools; other targets need a committed image with its source. The report's per-platform matrix (Confluence, Notion, MkDocs, Docusaurus) was not verified here and belongs to implementation. Mermaid C4 and several newer diagram types are beta or limited (A29), so a flowchart with subgraphs is a safer container-level default. This is a medium override, not a different form.
- Medium: static docs and print cannot rely on hover; mobile favours horizontal bars and few series; slides want one message per visual. These come from the report and general practice; none was verified from a primary source. Treat as opinion.
- Dual axes: vendor stance differs by audience (A17), so the rule depends on the audience field.
- Out of scope: library choice, Highcharts licensing, Recharts or shadcn versions, tokens, contrast maths, lint hooks, `claude plugin eval` details. The report's facts there were not re-verified except the skill-listing limits (A30).

## Aging facts
| Fact | Checked | Recheck by | Source |
|---|---|---|---|
| Claude Code bundled `/dataviz` exists since v2.1.198 and "picks the chart form"; contents may change | 2026-11-18 | 2027-02-18 | [commands](https://code.claude.com/docs/en/commands.md), [changelog](https://code.claude.com/docs/en/whats-new/2026-w27) |
| Datawrapper dual-axis stance (edited July 2026) | 2026-11-18 | 2027-05-18 | [A17](https://www.datawrapper.de/blog/dualaxis) |
| Mermaid diagram list and beta flags (32 entries, 8 beta) | 2026-11-18 | 2027-02-18 | [A29](https://mermaid.js.org/intro/syntax-reference.html) |
| Skill listing cap 1,536 characters; budget 1% of context; SKILL.md under 500 lines; spec description 1,024 characters | 2026-11-18 | 2027-02-18 | [A30](https://code.claude.com/docs/en/skills.md) |
| AntV CKB 1.1.4 (about 5 years old) and chart-advisor 2.0.4 (about 4 years old) are unmaintained as far as seen | 2026-11-18 | 2027-05-18 | [npm registry](https://registry.npmjs.org/@antv/knowledge) |
| Install counts and stars for surveyed skills | 2026-11-18 | 2027-02-18 | skills.sh and GitHub pages cited in track B |
| Dissent against the marks-and-channels model (arXiv 2608.07834, BELIV 2026) | 2026-11-18 | 2027-05-18 | [A5](https://arxiv.org/abs/2608.07834) |
| LLM chart-judgement studies tested only older or non-Claude models (2024, 2026) | 2026-11-18 | 2027-05-18 | A10, A11 |

## Report claims checked
| Report claim | Result |
|---|---|
| FT nine categories | Confirmed (A1). Note the FT copyright; reuse as taxonomy only. |
| Cleveland-McGill order | Confirmed (A2, A3); Mackinlay per-type order not checked in primary text. |
| Draco 2: 86% on 100 pairs; 18 of 147 | Confirmed (A9). Add: a second query used 40 of 147, so "small subset" is query-dependent. |
| DracoGPT: 63.54%, 23.09%, over 92% "Chart 1" | Confirmed for GPT4-Turbo 63.54% and 23.09%; the 92% figure applies to GPT4 (92.71%) and GPT3.5-Turbo (96.53%), not GPT4-Turbo (37.59%). Models are three OpenAI models from 2024. |
| LIDA VER 3.5%, summary beats schema | Confirmed in paper text (A12). "n=2,280" and "GPT-3.5" not confirmed; baseline "over 10%" is from the README only. |
| AntV CKB reusable, MIT | MIT confirmed; stale and charts-only (A13). Reusable as schema ideas, not as content. |
| AntV mcp-server-chart / skill sends data to Alipay-hosted service | Confirmed for the `chart-visualization` skill: it posts to antv-studio.alipay.com (Track B). Did not re-check the separate mcp-server-chart README. |
| Anthropic data-visualization skill is 305 lines, Python-focused, no table-versus-chart rule | Confirmed (Track B). Installs now 15.0K. The report did not mention the built-in `/dataviz`. |
| Pie over 5 slices, near-equal slices | "Five max" is Datawrapper's convention; AVA's limit is 6; research (A20) does not support a blanket ban. |
| Truncated baseline, dual axis, spaghetti >5 | Baseline confirmed with nuance (line exception conditional). Dual axis softened in 2026. Spaghetti: practitioner range 4-7; no standard number. |
| Node limits 25-30 (Mermaid), sequence at most 8 participants | Not found in any source. Practitioner range is 7-20. Mark 25-30 as unsupported and treat 8 as inferred. |
| Mermaid C4 "still experimental" | Not found on the current docs (A29); C4 has unsupported features. Report claim unverified. |
| Skill listing 1,536 chars, 1% budget | Confirmed (A30). |
| Router row: "Funnel shape: avoid; use bar with step conversion" | Consistent with channel ranking (area/width is low) but no direct source; inferred. |
| Pie, 3D and gauges as lintable | Mechanically checkable per VizLinter and AVA, but linting is out of scope for VIZ. |

## Open questions for the user
1. Overlap with built-in `/dataviz`: it already "picks the chart form for the data". Suggestion: keep VIZ but narrow its identity to the first gate (chart or not), diagrams, review of a choice and the one-line output, and state in the kit that colour, palette and chart craft go to `/dataviz`. Update the profile's overlap note, which says only "colour and layout craft".
2. Numeric thresholds are mostly assumptions: 1-4 numbers, pie at most 5, line series at most 5, diagram nodes 15 (hard stop 25), top-N above 15 items. Suggestion: ship them as labelled defaults in `rules.yaml` with the label and source on each, and let a declaration block override them.
3. Dual axes: flag or enforce? Suggestion: flag only, with the audience field deciding (trained audience allowed), matching the July 2026 vendor stance.
4. Pie: the scope enforces "pie only for few parts". Research does not support a ban. Suggestion: keep it SHOULD, not MUST, and word the reason as readability and labelling, not accuracy.
5. Seam format: the one-line choice plus encoding hints. Suggestion: fix the field names now (purpose, visual, why, avoid, plus field-to-channel, sort, zero baseline, aggregation) and mark the seam v0, no schema yet, as the scope says.
6. Scripts: `profile` is supported by A12 only as indirect evidence (a code-generation study). Suggestion: build `profile` first (low risk, stdlib) and `recommend` only after the rule table is stable; keep both optional.
7. Which medium and audience values to support? Suggestion: medium = app, doc, slide, print; audience = exec, engineer, general; skip video until a consumer exists.
8. Organisation catalogue and local skills (`living-architecture`, `codebase-explainer`, `dataviz-selector`, `qwen dataviz references`) were not read. Suggestion: if overlap matters, read them in the kit-design phase rather than now.

## Addendum (2026-11-18, after kit design and validation)

This addendum supersedes the "Draft rules" table above and the statement in track B that the built-in dataviz reference files were not read.

### Sources added after the first brief

| Code | Work | Link | Label |
|---|---|---|---|
| S1 | Assertion-evidence slide structure: a sentence headline backed by visual evidence | https://writing.engr.psu.edu/research.html | practitioner research |
| S2 | Information-seeking mantra: overview first, zoom and filter, then details on demand (1996) | https://www.cs.umd.edu/~ben/papers/Shneiderman1996eyes.pdf | standard |
| S3 | Hypothetical outcome plots compared with error bars and violin plots (PLOS ONE, 2015) | https://pmc.ncbi.nlm.nih.gov/articles/PMC4646698/ | study |
| S4 | Fundamentals of data visualization, chapter 16, visualizing uncertainty | https://clauswilke.com/dataviz/visualizing-uncertainty.html | practitioner text |

### Entry D: the built-in dataviz skill (Claude Code bundled, version 2.1.327 at the time)

- Read in full by the orchestrator at the user's request: the skill body, `choosing-a-form.md` and `anti-patterns.md`; `marks-and-anatomy.md` was read by the adversarial reviewer. `color-formula.md` was not read (palette work, out of scope).
- Licence: no licence file ships with the bundled folder; treated as proprietary. Ideas only, restated in our own words. No text or table layout is copied.
- Ideas adopted into `choose`: the "is it even a chart" gate, emphasis as a form, part-to-whole chosen by what the reader must do, a count-to-treatment ladder for series, rating scales as diverging stacked bars, before and after as a dumbbell, heatmap for two categorical dimensions, and the form anti-patterns.
- Ideas not adopted: dual axis as "never" (kept as a flag), and all colour, mark, interaction and component material (implementation).
- The rules citing only D are labelled assumptions in the catalogue, because the brief has no independent source for them. Replace the label when one is found.
- Aging fact: the skill is bundled and changes with Claude Code releases. Recheck by 2027-02-18.

## Addendum (2026-12-01, review of unusual chart types)

Prompted by a practitioner article on ten unusual charts. The article is not cited as evidence: it is one author's opinion with self-assigned scores. Independent sources were read for the claims below; a first pass by a research agent was re-checked by fetching each page.

### Sources added (S5 to S13, listed in `rules.md`)

| Code | Label | What was checked |
|---|---|---|
| S5 | standard (journal article, abstract) | Tornado diagrams summarise the impact of many independent variables; spiderplots show more about fewer variables; the two are complementary |
| S6 | practitioner (forum contributors, not Tufte) | Correlated inputs held fixed understate sensitivity; p50 of inputs is wrong on skewed distributions |
| S7 | practitioner | Coloured density contours only work for two or three clearly separated groups |
| S8 | practitioner | Overplotting workarounds listed: dot size, transparency, 2D density, sampling, highlighting, grouping, faceting, jittering, 3D, marginal distribution. The page gives no priority order |
| S9 | practitioner | Sunburst: angles are hard to read; outer slices look larger for the same value; labels are hard |
| S10 | research (a design proposal, not a user study) | Mirroring the density adds little statistically; raincloud can confuse with extreme numbers of points; bars may suffice for counts and proportions; kernel smoothing is adjustable |
| S11 | vendor | Streamgraph: no negative values, no readable y axis, best as an interactive exploratory tool (attributed to Andy Kirk) |
| S12 | vendor | seaborn: `cut=0` limits the violin to the range of the data; violins can be split |
| S13 | research | Common graphs are less memorable than unique visualization types; the abstract does not address comprehension |

### Not verified, so not cited as support

- Stasko et al. 2000 (sunburst as good as or better than a treemap on first use) and Thudt et al. 2016 (streamgraph value comparison): abstract-level claims only, PDFs not read. The sunburst exception in `avoid.md` is therefore an assumption.
- "A table may beat a tornado for few inputs": not seen in S6; the fallback in VIZ:FRM-13 is an assumption.
- Reading cost of unfamiliar chart forms: no study found that measures it. VIZ:DEC-05 is an assumption.
- Marginal totals on a heatmap: no study found; inferred from the accuracy ranking in A2.

### Skipped on purpose

Waffle chart (no study; the pie threshold and stat tile already cover a single share) and the treemap bar (packs several takeaways into one visual, against VIZ:MED-04).
