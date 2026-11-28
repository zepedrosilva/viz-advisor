# Project guide

Guidance for Claude Code in this repo. Keep it short: only what Claude cannot work out from the files.

## Purpose

`viz-advisor`, a Claude Code plugin that decides which visual to use in a presentation or an application (chart, diagram, table, KPI tile, sentence or a set) and reviews visuals already chosen, citing numbered `VIZ:` rules. Selection only: it never builds the visual, names libraries, hues or palettes.

The repository is public. Treat every file as public: no credentials, internal URLs, company names or personal data in any file, commit message or lesson.

## Layout

- `plugin/` is what users install. Everything else is the project around it: docs, site, CI. The site is published by the catalog repo (`zepedrosilva/plugins`), which runs `scripts/build-site.sh`; this repo has no Pages workflow and no `marketplace.json`. Never make the plugin read a file outside `plugin/`.
- `plugin/docs/provenance/` holds the research behind the rules; skills cite it by that path.
- `plugin/FOUNDRY-PROFILE.md` is the skill-foundry profile used to extend the plugin.

## Commands

- Validate: `claude plugin validate ./plugin`
- Try the plugin locally: `claude --plugin-dir ./plugin`
- Check the version bump: `sh scripts/check-version.sh origin/main`

## Rules

- Raise `version` in `plugin/.claude-plugin/plugin.json` whenever a file under `plugin/` changes, except documentation in `plugin/docs/`; installed copies update only then. Skill, agent, reference and template text is what the model follows, so a wording change there is a patch. Propose the bump with a reason and wait for a yes, and add a line under `Unreleased` in `CHANGELOG.md`.
- Rule IDs (`VIZ:FRM-01`) are permanent: never renumber or reuse one. Every threshold carries a label (standard, vendor, practitioner or assumption) and stays an overridable default.
- Sentence capitalisation in all prose: first word and proper nouns only.
- Every question you ask the user carries your recommended answer and a one-line reason.
