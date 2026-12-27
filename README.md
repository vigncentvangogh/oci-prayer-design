# OCI Prayer App — Design Pack

The design and architecture documentation for a privacy-first Orthodox prayer app for a diocese.
Flutter and Supabase. Text-only. Local-first.

**Status:** planning. No application code is written yet.
**Owner:** Uriel (content and liturgics) · Anna (architecture and review).

This repository is documentation only. It exists so a builder or a designer can read one source
of truth, and so the design rules can be cited by id in a commit.

---

## Start here

| File | What it is |
|---|---|
| `architecture/design-rules.md` | **The build contract.** 15 parts of numbered rules, plus the five-line direction and the nine review passes. Read this first. |
| `architecture/oca-prayer-app-plan-v3.md` | Architecture and plan: stack, decisions, data model, 17 build tasks. |
| `architecture/overview-three-layers.md` | The three-layer model: on-device, hosted and cached, live server. |
| `architecture/userflows.md` | Navigation model and every core flow. |
| `architecture/design-checklist.md` | Scope checklist for a designer, foundation to per-page UI. |
| `architecture/design-direction.md` | Aesthetic: warm minimalism, gold accent, type-first. |
| `architecture/content-sources.md` | Every content source and its copyright status. |
| `architecture/synaxarion-content-spec.md` | How the daily saint lives are built. |
| `architecture/psalter-content-spec.md` | Psalter text, numbering, and the 20 kathismata. |
| `architecture/ochrid-prologue-acquisition.md` | Acquisition path for the Prologue as synaxarion. |
| `architecture/agent-native-design-setup.md` | The visual-plan review workflow before code. |
| `glossary/Glossary.md` | Formal terms. |
| `reference/rea-design-research.md` | How to study other apps for the counter gesture. |
| `reference/session-notes.md` | Dated session log. |
| `code/database/schema.sql` | Server schema. Portable Postgres. |
| `code/phase1_scaffold.prompt` | The OpenCode scaffold prompt. |
| `README-project.md` | The project status board, as it stood in the private repo. |
| `CHANGELOG.md` | Phase by phase. |

---

## The product in five lines

- **Product.** A prayer book, a Jesus Prayer counter, and the church's daily cycle, on a phone, offline.
- **Character.** Still, exact, a little warm.
- **World.** A church interior at candlelight: warm plaster, ink on paper, one gold leaf.
- **Moments.** Two only: the counter screen and the reading page.
- **Signature.** Open. Proposed: the date line, `30th Sunday after Pentecost · Tone 5`.

---

## The non-negotiables

- Text only. No photos, no audio, no video.
- No streaks, goals, badges, history, or progress bars.
- The counter is session-only. Nothing is stored.
- No third-party analytics. No ad SDK.
- Prayer content, counter values, wall names, and reading position stay on the device.
- Portrait only. English only.
- Guest mode everywhere. Sign-in only to post on the wall.

---

## How to use this with a coding agent

Give the agent this line:

> Read `architecture/design-rules.md` and follow it as the build contract. Stop on any rule marked OPEN.

The rules are numbered, so a commit can cite them: `feat(counter): full-screen count (R6.24, R8.3)`.

---

## Open decisions

The build stops at these. They are listed as O1 to O10 in Part 13 of the design rules.

| # | Decision |
|---|---|
| O1 | Warm minimalism or pure brutalist |
| O2 | Accent: gold, deep blue, deep red, or quiet green |
| O3 | Serif family for liturgical text |
| O4 | Logo mark: candle, cross, or prayer-rope knot |
| O5 | Home hero: carousel or vertical stack |
| O6 | Wall auth: name only, or name plus email |
| O7 | Home grid open slots, pending the Priest |
| O8 | UI options beyond font size and theme |
| O9 | Signature: date line or fasting knot |
| O10 | Home hero lead entry, and grid rhythm |

Two source contradictions are also recorded: telemetry default (C1) and counter persistence (C2).

---

## Credit

The design method in `architecture/design-rules.md` is unslop, by Damir Sokolovsky
(`heydamir/unslop`, commit `896748a`), licensed CC BY 4.0. See `CREDITS.md`.
