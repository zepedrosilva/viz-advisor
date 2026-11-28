# Foundry profile: viz-advisor

## Domain
Decides which visual to use in a presentation or an application: chart, diagram, table, KPI, sentence or a set. Selection and recommendation only; building the visual is left to Claude Code or other plugins.

## Core
- Core skill: `choose` (core-version 0.1.0)

## Kit registry
| Kit | Code | Archetypes | Skills | Agents | Owner | Status |
|---|---|---|---|---|---|---|
| Visual selection | VIZ | workflow, review | choose | none planned | José Silva | drafted |

## Rule families in use
| Prefix | Meaning | Kits using it |
|---|---|---|
| DEC | Declaration: the takeaway, medium, audience and data are stated before choosing | VIZ |
| GAT | Gate: is a chart the right tool at all | VIZ |
| FRM | Form by the reader's task | VIZ |
| SHP | Data-shape effects on the form | VIZ |
| MED | Medium: presentation and application effects | VIZ |
| UNC | Uncertainty and forecasts | VIZ |
| DGM | Diagram type selection | VIZ |
| AVD | Avoid: selection anti-patterns | VIZ |

## Overlap and ownership notes
- Built-in `dataviz` (Claude Code bundled): its selection ideas are absorbed here in our own words; this kit does not depend on it.
- Diagram drawing and generation: other plugins; this kit only picks the type.
- Page layout and theming: `frontend-design`.

## Policies
- Model and effort: framework default.
- Safety: read-only on any user data; never read large raw data into context, ask for a description or a small sample.
- Output format: one line per visual, or a set with roles; encoding hints, no library names, no hues.
- Thresholds: every number is labelled standard, vendor, practitioner or assumption, and is an overridable default.

## Conventions
- Naming: plugin `viz-advisor`, core skill `choose`.
- Docs: `docs/`; provenance in `docs/provenance/`.
- Scripts: none in v1.
- Language and style: sentence capitalisation; no company names, tenant ids or internal URLs in any shipped file.

## Versioning
- Plugin version in `.claude-plugin/plugin.json`; bump proposed with reasoning and confirmed before commit.
