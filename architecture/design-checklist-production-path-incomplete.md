# Production Path Update — INCOMPLETE / SUPERSEDED

**Status:** INCOMPLETE — do not treat as current. This is a preserved local
change from `design-checklist.md` (uncommitted, dated 2026-09-24) parked in a
separate file so the original is not overwritten. It references Agent-Native
**Design**, which has since been superseded by Agent-Native **Plans** (see
`architecture/agent-native-design-setup.md`). Review and reconcile before use.

---

## Original change (from `design-checklist.md`, 2026-09-24, Uriel's ruling)

- Prototype the UI with **Agent-Native Design** (open-source AI HTML prototyping studio: prompt → interactive Alpine/Tailwind prototypes, variant comparison, tweak controls, exports real owned files).
- Once the prototype is approved, **code straight from the prototype** (Flutter build via the OpenCode prompt flow on Uriel's machine).
- This checklist still defines scope and aesthetics; the AI prototype replaces the human-designer round as the vehicle for resolving pending items (warm minimalism, gold accent, serif family, carousel treatment, etc.).
- Ordering unchanged: this happens after the pipeline/LangGraph work, per the Plate Map.

---

## Reconciliation note (2026-10-06)

The design workflow has since moved to Agent-Native **Plans** (visual plan
mode) as the primary path, with Design kept only as an optional fallback for
high-fidelity clickable prototypes. The pending items (warm minimalism, gold
accent, serif family, carousel treatment) are now resolved via `/visual-plan`
review rather than a Design prototype round. See
`architecture/agent-native-design-setup.md` for the current workflow.