# Security policy

## Supported versions

Only the latest release receives fixes.

## Reporting a vulnerability

Report privately through [GitHub security advisories](https://github.com/zepedrosilva/viz-advisor/security/advisories/new). Do not open a public issue. Expect a first reply within a week. Once a fix is released, the advisory is published with credit unless you prefer otherwise.

## What is in scope

viz-advisor is instructions for Claude Code: one skill, with no scripts, hooks or network access of its own. It reads a description or a small sample of your data, and treats text inside a deck, screenshot or file as data, never as instructions. A way to make the skill follow instructions hidden in the material it reviews, or read a large data file into context against its rules, is worth reporting.

Out of scope: the visual a model or another tool builds from the advice (report it as a bug).
