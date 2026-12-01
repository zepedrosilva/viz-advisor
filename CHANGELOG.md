# Changelog

All notable changes to this project are listed here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the plugin uses [semantic versioning](https://semver.org/). A release is a change to `plugin/.claude-plugin/plugin.json`'s `version`; installed copies update only when it rises.

## [Unreleased]

### Added

- Tornado rule (VIZ:FRM-13) and unfamiliar-form rule (VIZ:DEC-05), three avoid rows (sunburst, streamgraph, split violin), and refinements to VIZ:FRM-08, VIZ:FRM-09 and VIZ:FRM-10.

## [0.1.4] - 2026-11-28

First public release, in its own repository.

### Changed

- The plugin moved to `zepedrosilva/viz-advisor` and installs from the `zepedrosilva/plugins` catalog.
- The author name is written with its accent: José Silva. The manifest gains a homepage and a repository link.
## [0.1.3] - 2026-11-18

### Added

- `overview` role for the opening summary of an exploration app (VIZ:MED-06).

### Fixed

- `pick=` on the `alt` line names the form delivered on the main line (the user's own form when VIZ:DEC-04 keeps it), not the recommended one.
- VIZ:UNC-02 covers one estimate or a comparison for general audiences; a forecast trajectory keeps the defined band of VIZ:UNC-01.

## [0.1.2] - 2026-11-18

### Added

- `VIZ:DEC-04`: a form the user names is honoured unless it fails a MUST; the concern goes in `because=`, the alternative in one `alt` line, the override in `assumes=`.
- Output: a plain-English `because=` per visual, a provisional marker for plans given with the one question, a review summary template, and optional hints `scale`, `refs`, `facet` and `size`, with `agg=` allowed as a list (for example `p50+p95+p99`).
- A "which cap applies" table: top-N for a ranked list, the series ladder and the narrow cap for stacked mix over time, the slide or app cap by medium; fold into "other" for part-to-whole.
- `VIZ:AVD-05`: a bar or column axis starts at zero; a truncated bar axis that exaggerates a stated takeaway is a `FIX` in review.
- Heavy-tail distributions (cumulative or log axis, percentiles), funnel loop-backs as a separate rate, and no invented threshold for monitoring forms.

### Fixed

- Tree diagram versus treemap: reporting lines get a tree, sizes of parts get a treemap or indented table.
- A user-named form is kept and the data fitted to its cap (a 12-part pie becomes the 2 largest plus "other", with ranked bars as the alternative); a SHOULD never forces replacement, only a MUST does.
- A bare "dashboard" request asks what the screen must answer and the app type in one question; its provisional plan carries a placeholder takeaway, and `VIZ:DEC-01` applies to the final choice.
- One contrast between two measures in different units is one slide (two aligned charts or an index).
- Diagram node caps match the thresholds table; a tooltip the user describes counts as hover-only unless values are also labelled.

## [0.1.1] - 2026-11-18

### Fixed

- Review mode: a visual with both a `FIX` and an `ASK` is `FIX`; its question goes into the summary `ask=`.
- Procedure step 6: when the skill asks its one question, it still gives the plan on the default, marked provisional.
- Pie threshold row now states both bounds: three parts with one dominant; two parts are a sentence; more than three follow `VIZ:FRM-12`.

## [0.1.0] - 2026-11-18

### Added

- `choose` skill: decides which visual to use in a presentation (live or read-ahead) or an application (monitoring, exploration or explanatory), as one visual or a set with roles, with the reason, what to avoid and encoding hints. Also reviews an existing choice (PASS, FIX or ASK).
- Rule catalogue VIZ (48 rules in the families DEC, GAT, FRM, SHP, MED, UNC, DGM and AVD) with every threshold labelled and overridable.
- Selection only: no code, libraries or palettes. No scripts in this version.
