# OCI Prayer App — Architecture & Plan (v3)

**Owner:** Uriel (content/liturgics domain) · Anna (architecture)
**Version:** 3 · 2026-08-05

**Goal:** A cross-platform (iOS + Android) privacy-first prayer app for an Eastern Orthodox Diocese:
off-line prayer book + one constant akathist + Jesus Prayer counter; hosted daily lectionary,
feast/fasting calendar, Synaxarion, Psalter (Septuagint), and seasonal quotes; a **named** community
prayer wall; and a **common prayer time** set by the Priest. Zero analytics, minimal content footprint.

**Stack (locked):** **Flutter** (Dart) — written by **OpenCode**, gated by Agent-Native Plans `/visual-plan` review ·
Supabase backend (portable schema, clean VPS migration later).
**Design language:** **Material Expressive** (Material 3 Expressive) — Flutter's native Material 3
support + custom tokens: dynamic color, expressive shape, calm motion; dressed in the warm-minimalism
aesthetic (see `design-direction.md`).
**Observability:** **OpenTelemetry on the server** (Supabase Edge Functions + content pipeline) **and minimal client telemetry** (crash reports, anonymous install ID, app lifecycle, content-sync health, push delivery). Client telemetry is **default-on, disclosed in the privacy statement, and toggleable in Settings**; it never includes prayer content, counter values, wall posts, names, or identity.
**Distribution:** TestFlight / sideload for Priest approval → App Store + Play Store.
**Application id:** `org.orthodoxindia.oci_prayer_app` (reverse-DNS prefix `org.orthodoxindia`).
**Build method:** OpenCode writes the Flutter/Dart from an approved Agent-Native Plans visual-plan
(design system + scope from `design-checklist.md` / `design-direction.md`). Flutter for the native build; Supabase for backend;
git in `code/`. See `architecture/agent-native-design-setup.md`.

---

## 1. Decisions Confirmed

| # | Decision | Consequence |
|---|---|---|
| 1 | Notifications use **default methods** (local + Supabase push → FCM/APNs) | Standard, low-maintenance. |
| 2 | Prayer wall requires **real names** (know who we pray for) + **direct-publish** (posts go live immediately; admin removes violations after the fact) | Named + open; personal data still local. |
| 3 | **Common prayer time** set by the Priest (polled outside the app if needed) → admin-set server value pushed to all | Option 2: one authoritative time for everyone, locally cached after first sync. |
| 4 | Content split: **off-line** (approved book, one constant akathist) + **hosted** (Typika, Synaxarion, calendar, quotes) | Tiny off-line bundle. |
| 5 | **Text-only** (icons OK); no audio/video | No media licensing. |
| 6 | **English only**; UI options font size + theme + misc | No i18n infra now. |
| 7 | **No cloud backup**; personal data minimal | Stays on device. |
| 8 | Distribution: TestFlight/sideload → App Store + Play | Test build first. |
| 9 | **Design language = Material Expressive** (M3 Expressive, Flutter native Material 3 + tokens) | Coherent, accessible UI baseline; dressed in warm minimalism. |
| 10 | **OpenTelemetry = server + minimal client telemetry** (crash, anonymous install ID, lifecycle, content-sync health, push delivery); **default-on, disclosed, toggleable** | Ops + crash coverage without exposing prayer content or identity. |

### Content licensing
No audio/video → no media licensing. Prayer book already approved; akathist constant/fixed.
Hosted textual content compiled from standard public sources — **one sign-off pending** (confirm the
hosted-source texts are clear to publish).

---

## 2. Feature Decomposition

### 2.1 Off-line (bundled, zero network, zero tracking)
- **Approved prayer book** (full text, browsable, searchable)
- **One constant akathist**
- **Jesus Prayer counter** (local-first, komboskini-style)

### 2.2 Hosted (pulled on demand, cached)
- **Sunday Typika readings** (day-basis lectionary)
- **Synaxarion** (saint of the day)
- **Psalter** (Septuagint, 150 psalms in the 20 kathismata)
- **Feast/fasting calendar** + daily tone/hypakoi
- **Seasonal quotes** (Church Fathers, feast/season-hooked)
- Future liturgical texts / other content

Keep footprint small — no heavy content beyond the approved book + constant akathist.

### 2.3 Common Prayer Time (RESOLVED: option 2)
- One server-side value: the standard daily prayer time, **set by the Priest**.
- Client syncs it once and schedules a local notification; re-syncs on change.
- Admin/Edge Function updates the value; push notifies devices of the change.
- No per-device setting, no in-app vote (Priest decides, polls elsewhere if needed).

### 2.4 Community / server surface
- **Named prayer wall, direct-publish** — name required; posts go live immediately; **admin removes violations after the fact** (status → `removed` / soft-delete via Edge Function). No in-app moderation queue.
- **Prayer notifications** (wall activity, feast/fast alerts, common prayer time).

### 2.5 Cross-cutting
- **Privacy:** no analytics SDKs, no telemetry, local-first personal data, minimal permissions.
- **UI options:** font size, theme (light/dark/auto), misc — on-device.
- **Notifications:** local timed + remote push via default methods.

---

## 3. Privacy-First Design

- **Local-first (never uploaded):** Jesus Prayer counter, prayer rule/prostrations, reading progress, UI prefs.
- **Wall is named and direct-published** but: no analytics, no tracking, minimal fields (name, body, parish optional),
  admin removes violations after the fact, hard-delete erasure path.
- **No telemetry defaults:** no Firebase Analytics, no Crashlytics auto-telemetry, no pixels.
  Crash = local log + opt-in manual report.
- **Client telemetry (default-on, disclosed, toggleable):** minimal OTel SDK collecting crash
  reports, anonymous install ID, app lifecycle, content-sync health, and push delivery. Never
  prayer content, counter values, wall posts, names, or identity. Disclosed in the privacy
  statement; user can disable in Settings.
- **Server-only OpenTelemetry:** Edge Functions + content pipeline emit OTel traces/metrics to a
  self-hosted backend (e.g. SigNoz/Grafana). Ops observability only — no user data, no PII, no device data.
- **Minimal permissions:** notifications only; no contacts/location/photos in v1.
- **Portable schema:** plain Postgres, thin repository layer, env-driven config for clean self-host swap.

---

## 4. Architecture

```
Flutter App (offline-first, text-only, Material Expressive UI)
├─ Off-line bundle    → approved book + constant akathist (+ counter)
├─ Local layer        → SQLite (via sqflite/drift) (counter, pravilo, progress, UI prefs, prayer time cache)
├─ Hosted content     → Supabase Storage/Edge (readings, synaxarion, calendar, quotes)
├─ Prayer Wall        → named posts, moderated queue, Supabase Realtime
├─ Notifications      → local (timed) + Supabase push → FCM/APNs
├─ Auth               → required for wall posting (name); optional otherwise
└─ Telemetry          → minimal OTel client SDK (crash, install ID, lifecycle, sync health, push)
          │
          ▼
Supabase (managed MVP; portable schema)
├─ Postgres (portable)
├─ Auth
├─ Realtime (wall only)
├─ Edge Functions (content sync, moderation, common-prayer-time, notification dispatch)
├─ Storage (hosted content bundles)
└─ Observability → OpenTelemetry SDK in Edge Functions + content pipeline → OTel backend (self-hosted)
```

### Data model (portable sketch)
```
users          (auth ref, name, created_at)
wall_posts     (id, user_id, name, body, status: pending|approved|rejected, created_at, deleted_at)
common_prayer  (id, time, updated_by, updated_at)          -- single authoritative row
content_ver    (id, slug, version, hash, published_at)
readings       (day_slug, epistle_ref, gospel_ref, ...)    -- hosted content
feast_cal      (date, name, fasting_level, synaxarion_id)
psalter        (psalm_no, kathisma, title, body, source)   -- hosted content
quotes         (id, source, text, feast_hook)
device_prefs   (device_id, font_scale, theme, ...)         -- local, no cloud
```

---

## 5. Implementation Tasks (bite-sized, TDD)

1. **Flutter scaffold** — org id, minimal deps, git init · verify builds + lint clean · live-test on Windows desktop (`-d windows`) + iOS Simulator on MacBook Pro (`-d ios`).
2. **Local bundle + counter** — package book + akathist; SQLite counter · verify offline persistence.
3. **Prayer book + akathist reader** — browse/search · verify no network calls.
4. **Jesus Prayer counter UI** — counter, haptic, goal, persistence · verify zero-network works.
5. **Hosted content layer** — `content_ver` manifest; pull readings/synaxarion/psalter/calendar/quotes · verify on-demand + offline fallback.
6. **Home/daily screen** — date header, feast, fasting level, Synaxarion, Psalter, Typika, seasonal quote · verify correct day, graceful offline.
7. **UI options** — font size, theme, misc toggles, persisted · verify survives restart, text scales.
8. **Auth + named wall** — name-required posting, direct-publish, admin removal (Edge Function sets `removed`), erasure · verify post is live immediately + remove path.
9. **Common Prayer Time** — server-side value, client sync + local schedule, push on change · verify schedule + re-sync.
10. **Remote notifications** — Supabase push → FCM/APNs for wall/feast · verify dev push + opt-in prompt.
11. **Content update pipeline** — `content_ver` check, atomic apply, rollback · verify clean update, offline unaffected.
12. **Privacy hardening + audit** — strip/verify no analytics dep, permission audit, zero-telemetry client · verify whitelist clean.
13. **Server observability (OTel)** — OTel SDK in Edge Functions + content pipeline → self-hosted backend; verify traces/metrics flow, no user data. 
14. **Client telemetry (OTel, minimal)** — crash, anonymous install ID, lifecycle, sync health, push delivery; default-on with Settings toggle + privacy-statement disclosure · verify no prayer content/identity collected, toggle works.
15. **Low-end device performance test** — run the scaffold on an entry-level Android device/emulator (2GB RAM, weak CPU); verify startup + scroll acceptable · this was the reason for Flutter; confirm it holds.
16. **Branding + metrics-free store metadata + TestFlight/sideload build for Priest + docs.**
17. **App Store + Play release** (after Priest approval).

---

## 6. Open Questions (minor)

1. **Hosted-content licensing status (tracking):**
   - **Synaxarion** — to be cleared with the Priest (copyright check pending).
   - **Psalter** — source confirmed public domain (Brenton LXX 1851; Coverdale CC0). See `architecture/content-sources.md`. Voice/numbering to be approved by Uriel.
   - **Readings (Epistle + Gospel)** — translation/source to be cleared with the Priest.
   - **Calendar / fasting** — source exists: the **Daily Spiritual Briefing cronjob** (already running). ✅
   - **Quotes** — likely not copyrighted (to be confirmed, but low risk).
   Non-blocking for Supabase→OpenCode wiring; gate for the content-population phase.
2. "Misc UI options" scope — anything beyond font size + theme (line spacing, justification, accent)? Keep light.
3. Org/account for App Store + Play: under the Diocese or personal? (Determines push + auth ownership.)

---

## 7. Risks & Tradeoffs

- **Named wall vs privacy-first** — reconciled: personal data local, wall named-but-moderated. Accepted by Uriel.
- **Push requires Google/Apple** — accepted (default methods).
- **Hosted content needs network** — mitigated by caching + tiny required bundle.
- **Managed Supabase = third-party residency** — portable schema is the hedge, not auto-migration.
- Small content footprint keeps builds + maintenance trivial.

---

## 8. Validation
- Unit/widget tests per task (Verify lines)
- Privacy checklist: analytics-dep scan, permission audit, offline-only test of counter/book/akathist
- Manual smoke on Android + iOS emulators
- TestFlight/sideload build reviewed by Priest before store release
