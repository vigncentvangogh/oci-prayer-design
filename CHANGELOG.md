# Changelog

Format: [Keep a Changelog](https://keepachangelog.com/) · Semantic Versioning.

## [Unreleased] — Planned work

### Design rules — build contract for OpenCode
- Added `architecture/design-rules.md`: numbered rules (R0 to R15) covering product invariants,
  tokens, typography, colour, navigation, per-screen layout, states, motion, copy, accessibility,
  build guardrails, and a per-screen definition of done.
- **v2 — passed through the unslop method** (`heydamir/unslop`, commit `896748a`, CC BY 4.0):
  added the five-line direction (D1 to D6), the two content moments, the signature proposal,
  the nine review passes, and 40 new rules with unslop's exact thresholds (4px rhythm, 8 percent
  hairlines, nested radius, one easing curve, 4.5:1 accent, no animated layout properties).
  Part 15 records the unslop rules that do not transfer to a Flutter phone app.
- Recorded 10 open decisions (O1 to O10) that block the build, and 2 source contradictions:
  telemetry default (C1) and counter persistence (C2).
- Linked from `README.md` Start Here as the top design reference.

### Framework change — back to Flutter (supersedes the React Native switch)
- **Framework switched back from React Native (Expo)/TypeScript to Flutter (Dart).** Reason:
  more consistent performance on low-end Android chips (AOT compilation). OpenCode + Agent-Native
  Plans workflow is unchanged; only the framework differs.
  Rewrote `code/phase1_scaffold.prompt` for Flutter (Windows toolchain, `flutter create`,
  `sqflite`/`drift` for the counter, Android build verification; iOS flagged as Mac-only).
  Updated `README.md`, `architecture/oca-prayer-app-plan-v3.md` (stack, build method, decision 9,
  architecture diagram, tasks 1 + 15), `architecture/overview-three-layers.md`,
  `architecture/agent-native-design-setup.md`, `reference/session-notes.md`,
  `reference/rea-design-research.md` to match. Material Expressive now maps to Flutter's native
  Material 3 (React Native Paper no longer needed).
- **Added task 15: low-end device performance test** — run the scaffold on an entry-level Android
  device/emulator (2GB RAM, weak CPU) to confirm the Flutter performance rationale holds.

### Design language + observability — Material Expressive & OpenTelemetry
- **Design language locked: Material Expressive (M3)** via Flutter's native Material 3 + custom tokens.
  Dressed in the warm-minimalism aesthetic; M3 is the engine, the palette/motion are the voice.
  Updated `README.md`, `architecture/oca-prayer-app-plan-v3.md` (decisions 9, stack, diagram,
  task 13), `architecture/design-direction.md` (§2), `architecture/design-checklist.md`
  (A1 + platform conventions), `architecture/overview-three-layers.md`, `glossary/Glossary.md`.
- **OpenTelemetry added server-side + minimal client telemetry** (Supabase Edge Functions + content
  pipeline → self-hosted backend; client: crash, anonymous install ID, lifecycle, content-sync
  health, push delivery). Client telemetry is **default-on, disclosed in the privacy statement, and
  toggleable in Settings** — it never collects prayer content, counter values, wall posts, names, or
  identity. Updated the same docs + `oca-prayer-app-plan-v3.md` decisions 10 + tasks 13/14.

### Ochrid Prologue acquisition spec — draft
- Drafted `architecture/ochrid-prologue-acquisition.md`: acquire the Prologue from Ochrid
  (St. Nikolai Velimirović, Rdr. Marcian Sakarya's faithful CC BY-SA 4.0 English translation)
  as the daily synaxarion. Preferred path: email repository from Rdr. Marcian (requested).
  Fallback: extract all 366 days from ochrid.com (`/prologue?day=MM-DD`, server-rendered HTML,
  consistent section structure). Flags CC BY-SA share-alike licensing decision for Uriel.
  Awaiting approval.

### Framework change — React Native (Expo), not Flutter
- **SUPERSEDED** (see "back to Flutter" at top of this file). **Framework switched from
  Flutter/Dart to React Native + TypeScript via Expo.** The
  OpenCode + Agent-Native Plans workflow is unchanged; only the framework differs.
  Rewrote `code/phase1_scaffold.prompt` for Expo (Windows toolchain, `create-expo-app`,
  `expo-sqlite` for the counter, Android build verification; iOS flagged as Mac-only).
  Updated `README.md`, `architecture/oca-prayer-app-plan-v3.md`,
  `architecture/overview-three-layers.md`, `architecture/agent-native-design-setup.md`,
  `reference/session-notes.md` to match.

### Build method change — OpenCode + Agent-Native Plans
- **Build method superseded:** replaced the earlier **FlutterFlow** build decision (Path A)
  with **OpenCode** writing Flutter/Dart, gated by an **Agent-Native Plans** `/visual-plan`
  review before code. Supabase backend unchanged. Full source lands in `code/`.
  Updated `README.md`, `architecture/oca-prayer-app-plan-v3.md`,
  `architecture/overview-three-layers.md` to match.

### Agent-Native Plans setup spec — draft
- Rewrote `architecture/agent-native-design-setup.md` to use Agent-Native **Plans**
  (visual plan mode) instead of the Design prototype: `/visual-plan` gate before code,
  `/visual-recap` after PRs, OpenCode Windows desktop install guide (universal CLI route,
  connector auth, local-files mode). Design kept as optional fallback. Awaiting Uriel approval.

### Agent-Native Design setup spec — draft
- Drafted `architecture/agent-native-design-setup.md`: stand up Agent-Native Design
  self-hosted, import our design docs as the design system, generate the six prototype
  screens, resolve pending design decisions via variant comparisons, approve, then hand
  the coding-handoff bundle to OpenCode for the Flutter build. Human-in-the-loop first;
  Paperclip MCP connector deferred until the prototype is approved. Awaiting Uriel approval.

### Synaxarion content spec — draft
- Drafted `architecture/synaxarion-content-spec.md`: copyright-free modern-English
  synaxarion, source strategy (Synaxarion of Constantinople + Dimitri of Rostov,
  both PD), and the content-authoring pipeline (schema → harvest → source →
  draft → review → structure → pilot-then-scale). Awaiting Uriel approval.

### Psalter content — added to architecture + sources
- Added the **Psalter (Septuagint)** to the hosted content of `oca-prayer-app-plan-v3.md`,
  `overview-three-layers.md`, `userflows.md`, `design-checklist.md`, and the `psalter` table +
  RLS in `code/database/schema.sql`.
- Drafted `architecture/psalter-content-spec.md`: copyright-free English Psalter (Brenton LXX 1851,
  PD; Coverdale CC0 alternative), 150 psalms in the 20 kathismata, LXX numbering, pilot-then-scale.
- Created `architecture/content-sources.md`: the single source-of-truth list of content sources
  (Synaxarion + Psalter) with copyright status. Awaiting Uriel approval.

### Phase 0 (planning) — completed
- Product brief and architecture blueprint (see `architecture/oca-prayer-app-plan-v3.md`).
- Confirmed scope: off-line book + akathist + counter; hosted lectionary/calendar/Synaxarion/quotes.
- Resolved key decisions: named moderated wall, priest-set common prayer time, text-only, English-first,
  default notifications, local-first privacy, zero analytics, TestFlight → App Store/Play.
- **Application id decided: `org.orthodoxindia.oci_prayer_app`.**
- **Build method decided: Path A — FlutterFlow** (visual builder + Supabase GUI; export full source).
  Rationale: app has no heavy logic (mostly data/text + a standard Supabase CRUD prayer wall),
  so FlutterFlow covers the majority; custom Dart only for offline updates + notification scheduling.
  *Superseded 2026-10-06 by OpenCode + Agent-Native Plans (see Unreleased).*
- **Prayer wall: direct-publish** — posts go live immediately (status `approved` by default); admin
  removes violations after the fact (status → `removed`). Removed the pre-publication moderation queue.

## [0.1.0] — 2026-08-05 — Init
- Repo scaffolded (README, CHANGELOG, glossary/, architecture/, code/, reference/).
- Architecture plan v2 written per planning session.

## [0.0.0] — Idea stage
- Initial requirements conversation (features, privacy-first, backend options).
