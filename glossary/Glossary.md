# Glossary

Formal terms used across OCI Prayer App docs. Wikilinked where useful.

## A
- **Akathist** — A devotional hymn (e.g. to the Theotokos) consisting of 24 stanzas. The app ships one constant akathist off-line.
- **Application id** — The globally-unique app identifier on Apple/Google, `org.orthodoxindia.oci_prayer_app` in reverse-DNS form. Permanent once published.
- **App Store / Play Store** — Public distribution channels for iOS and Android respectively; target release after Priest approval.

## C
- **Common Prayer Time** — The single daily time the Diocese prays together, **set by the Priest**, pushed to all devices.
- **Content footprint** — The amount of content shipped/required on the client. Deliberately kept small.

## F
- **Fasting / Feast calendar** — Daily liturgical calendar marking fast/no-fast days and feasts, with a fasting level: `0` = no fast, `1` = fish, oil, wine allowed, `2` = dairy, eggs allowed, `3` = strict fast (vegan/xerophagy).

## J
- **Jesus Prayer counter** — Local-first, komboskini-style counter for the Jesus Prayer. Personal data, never uploaded.

## L
- **Lectionary** — The day-basis scripture readings (Epistle + Gospel). Hosted, pulled on demand (e.g. Sunday Typika).
- **Local-first** — Personal data stored on-device only; never leaves the device.

## D
- **Direct-publish** — Prayer wall posts go **live immediately** on submission (no approval gate). Admin removes any post that violates policy after the fact.

## M
- **Material Expressive** — Google's Material 3 Expressive design language: dynamic color, expressive shape tokens, and motion. The app's UI baseline via Flutter's native Material 3 + custom tokens, dressed in the warm-minimalism aesthetic. Client-side only; never telemetry.
- **Moderation (direct-publish model)** — No pre-publication queue. Posts appear at once; an admin/Edge Function sets a post to `removed` (hidden) if it violates policy.

## N
- **Named prayer wall** — Community wall where contributors post under their **real name** (so we know who we pray for). Posts publish directly; admin removes violations after the fact.

## O
- **OpenTelemetry** — Open standard for observability (traces, metrics, logs). Used in two places: **server-side** (Supabase Edge Functions + content pipeline → self-hosted backend) and **minimal client telemetry** (crash, anonymous install ID, lifecycle, content-sync health, push delivery). Client telemetry is default-on, disclosed, and toggleable; it never collects prayer content or identity.

## P
- **Pravilo (prayer rule)** — A personal rule of prayer (morning/evening checklist). Local-only.
- **Privacy-first** — Zero analytics, zero telemetry, minimal permission surface, local-first personal data.

## S
- **Supabase** — Managed backend (Postgres, Auth, Realtime, Storage, Edge Functions). Used with a portable schema for clean self-hosting later.
- **Synaxarion** — The life/commemoration of the saint of the day.

## T
- **Typika** — The Sunday Typika readings: day-basis scripture used by the app (hosted).
- **TestFlight** — Apple's test distribution channel; used for Priest review before public release.
