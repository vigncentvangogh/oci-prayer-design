# Reference & Session Notes

## Session 2026-10-06 — Ochrid Prologue acquisition
- Drafted `../architecture/ochrid-prologue-acquisition.md`: acquire Prologue from Ochrid
  (St. Nikolai, Rdr. Marcian Sakarya CC BY-SA 4.0 translation) as daily synaxarion. Preferred:
  email repository (requested). Fallback: extract 366 days from ochrid.com. Flags share-alike
  licensing decision. Awaiting approval.

## Session 2026-10-06 — Agent-Native Plans (rewrite)
- Rewrote `../architecture/agent-native-design-setup.md` to use Agent-Native **Plans**
  instead of the Design prototype: `/visual-plan` gate before code, `/visual-recap` after
  PRs, OpenCode Windows desktop install guide (universal CLI route, connector auth,
  local-files mode). Design kept as optional fallback. Awaiting approval.

## Session 2026-10-06 — Agent-Native Design setup spec
- Drafted `../architecture/agent-native-design-setup.md`: self-host Agent-Native Design,
  import design docs as the design system, generate six screens, resolve pending decisions
  via variants, approve, hand coding-handoff bundle to OpenCode for Flutter. Human-in-the-loop
  first; Paperclip MCP connector deferred. Awaiting approval.

## Session 2026-10-06 — Synaxarion content spec
- Drafted `../architecture/synaxarion-content-spec.md`: copyright-free modern-English
  synaxarion. Sources: Synaxarion of Constantinople (Delehaye 1902, PD) for the
  calendar; St. Dimitri of Rostov's Lives (PD) for prose; Butler as cross-check.
  Excluded copyrighted synaxaria (OCA/GOARCH/Makarios/Prologue). Pipeline:
  schema → harvest → source → draft → review (Uriel) → structure → pilot-then-scale.
  Awaiting approval.

## Session 2026-08-05 — Initial planning + repo init
- Product briefed and architecture blue-printed (see `../architecture/oca-prayer-app-plan-v3.md`).
- Key decisions locked: named moderated wall, priest-set common prayer time, text-only, English-first,
  default notifications, local-first privacy, zero analytics, TestFlight → store release.
- Repo scaffolded in Obsidian and pushed to GitHub (private).

## External links
- Flutter: https://flutter.dev
- Supabase: https://supabase.com
- Keep a Changelog: https://keepachangelog.com
- Orthodox Studio public-domain texts (content sourcing — sign-off pending): [verify]

## Open items
- **Hosted-content licensing:**
  - Synaxarion — Priest to confirm copyright.
  - Readings (Epistle/Gospel) — Priest to confirm translation/source.
  - Calendar/fasting — source = Daily Spiritual Briefing cronjob (exists). ✅
  - Quotes — likely not copyrighted (confirm).
- Store accounts (Diocese vs personal) for App Store + Play.
- Misc UI options scope.
