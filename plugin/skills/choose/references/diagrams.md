# Diagrams

Type selection only; drawing and generation are left to other plugins. Rule rows are in `rules.md` (DGM). Sources in `docs/provenance/viz-research.md`.

## First: is a diagram needed?

Use a diagram only for what is hard to say in words, and give a one-sentence text equivalent (brief A27). A linear fact of three steps is a sentence or a numbered list. A diagram that only repeats the prose is removed.

## Diagram type by question (VIZ:DGM-01)

| The reader asks | Diagram type | Slides | Apps |
|---|---|---|---|
| What are the parts of the system and what talks to what? | System or container diagram (boxes and labelled arrows) | Overview level only | Zoomable, with filter by part |
| What happens, in order, between parts for one request? | Sequence or interaction diagram | One flow per slide | Step-through or highlight per step |
| What states can a thing be in, and what moves it? | State or lifecycle diagram | Main states only | Current state highlighted |
| How is the data structured and related? | Entity-relationship or data-model diagram | Core entities only | Searchable, collapsible |
| What steps and decisions make up the process? | Flowchart or process diagram; swimlanes when owners matter | Happy path, exceptions in the appendix | Live status per step |
| When does what happen, and what depends on what? | Timeline or plan (bars over time) | Milestones only | Filter by owner or stream |
| Who reports to whom; how is it organised, top to bottom? | Tree diagram (org chart); indented list for exact reading. Sizes of the parts are a treemap instead (VIZ:SHP-04) | Two or three levels; people-level detail split per department or put in the appendix | Expand and collapse |
| How are many things connected? | Network graph | Rarely; prefer a ranked list of key links | Zoom, filter and search |
| How does quantity flow between stages? | Ordered bars with step rates; branching flow diagram only when paths split (VIZ:FRM-11) | Bars | Bars, with drill-down |

The mapping is practitioner convention (brief A26, A28), not a standard.

## Size caps by medium (VIZ:DGM-02)

| Medium | Node cap | Label |
|---|---|---|
| Live slide | 7 to 9 | assumption |
| Read-ahead deck | 12 to 15 | assumption |
| App with zoom and filter | 30 visible at once; more only behind filter, collapse or search | assumption |

Practitioner sources range from 7 to 20 nodes (brief A28); no source supports a single number, so these are defaults to override. The app cap counts nodes on screen at one time, not nodes in the whole graph.

## Over the cap: split or layer

- One level of abstraction per diagram: an overview, then one view per part (brief A28).
- One concern per diagram: structure and runtime order are two diagrams.
- On slides, a sequence of diagrams, each with its own takeaway (`presentation.md`).
- In apps, an overview with drill-down into parts.
- Many crossing arrows suggest the wrong type or a missing split (brief A28, practitioner).

## Output

Use the standard line; `form` names the diagram type and its scope, and `hints` carries the node count and the split: `hints: nodes=8 split=overview+one-per-service colour=categorical` (values without spaces, so the fields parse). Fields that do not apply are `n/a`.
