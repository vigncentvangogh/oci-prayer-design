# OCI Prayer App

> **Status:** Planning (v2 blueprint complete). No application code written yet.
> **Owner:** Uriel (content/liturgics domain) · Anna (architecture)

A cross-platform (iOS + Android) privacy-first prayer app for an Eastern Orthodox Diocese. Off-line prayer book + akathist + Jesus Prayer counter; hosted daily lectionary, feasts/fasting calendar, Synaxarion, Psalter (Septuagint), and seasonal quotes; a **named** community prayer wall; and a common prayer time set by the Priest.

**No analytics. No audio/video.** Text-first with minimal icons.

## Build Approach (locked — OpenCode + Agent-Native Plans)

Flutter (Dart) code is written by **OpenCode** on Uriel's machine, gated by an
**Agent-Native Plans** `/visual-plan` review. An agent first produces a visual
plan (wireframes of the screens, architecture diagrams, annotated code), Uriel
approves it, then OpenCode builds the app from the approved plan.
Supabase backend (portable schema). Full source lands in `code/` (this repo).
See `architecture/agent-native-design-setup.md` for the Plans workflow.

---

## Phase Progress

| Phase | Status |
|---|---|
| 0 · Product & architecture planning | ✅ Complete |
| 1 · Project scaffold (Flutter) | ⬜ Pending |
| 2 · Off-line content (book, akathist, counter) | ⬜ Pending |
| 3 · Client features | ⬜ Pending |
| 4 · Backend (Supabase, portable schema) | ⬜ Pending |
| 5 · Privacy audit + TestFlight/sideload | ⬜ Pending |
| 6 · App Store + Play release | ⬜ Pending |

## Stack

`Flutter (Dart)` · `Supabase` (managed, portable schema) · Supabase push → FCM/APNs · local notifications · **Material Expressive (M3)** UI baseline · **OpenTelemetry** (server + minimal client telemetry; default-on, disclosed, toggleable).

## Key Decisions (v2)

- **Named prayer wall** (real names so we know who we're praying for), **direct-publish** (live immediately; admin removes after).
- **Common prayer time** set by the Priest → admin-set server-side value pushed to all devices.
- **Tiny off-line footprint** — approved prayer book + one constant akathist + counter. Everything else hosted.
- **Text-only.** English only (future Indian languages, years out).
- **Default notification methods.** No custom push plumbing.
- **Local-first personal data**, no cloud backup. **Minimal client telemetry** (crash, anonymous install ID, lifecycle, sync health, push) — default-on, disclosed, toggleable; never prayer content or identity.
- **Flutter over React Native** — chosen for more consistent performance on low-end Android chips (AOT compilation).

## Start Here

- **Mental model:** [`architecture/overview-three-layers.md`](architecture/overview-three-layers.md) — the three-layer map of how the app is built bottom-up.
- **Design rules (build contract for OpenCode):** [`architecture/design-rules.md`](architecture/design-rules.md) — numbered, testable rules for tokens, type, colour, screens, copy, motion, accessibility, and build guardrails.
- **Design direction (draft, pending approval):** [`architecture/design-direction.md`](architecture/design-direction.md) — north star + aesthetic; full walkthrough is a separate session.
- **Design checklist (designer handoff):** [`architecture/design-checklist.md`](architecture/design-checklist.md) — everything the UI/UX designer needs, foundation → components → pages → interactions.
- **Userflows:** [`architecture/userflows.md`](architecture/userflows.md) — navigation model + flows for the designer (drafted with Uriel).
- **Database:** [`code/database/schema.sql`](code/database/schema.sql) — server schema (applied to Supabase).
- **Content sources (copyright status):** [`architecture/content-sources.md`](architecture/content-sources.md) — every source for the Synaxarion and Psalter, with licensing.
- **Synaxarion spec:** [`architecture/synaxarion-content-spec.md`](architecture/synaxarion-content-spec.md).
- **Psalter spec:** [`architecture/psalter-content-spec.md`](architecture/psalter-content-spec.md).
- **Full plan:** [`architecture/oca-prayer-app-plan-v3.md`](architecture/oca-prayer-app-plan-v3.md).
- **Design research (REA):** [`reference/rea-design-research.md`](reference/rea-design-research.md) — how we study other apps for inspiration (esp. the Jesus Prayer counter animation).

## Repo Layout

```
OCI Prayer App/
├── README.md          ← this status board
├── CHANGELOG.md       ← phase-by-phase + planned
├── glossary/          ← formal term definitions (wikilinked)
├── architecture/      ← plan + module/data-flow docs
├── code/              ← Flutter/Dart source (phases 1+)
└── reference/         ← external links, session notes
```
