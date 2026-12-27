# Architecture Overview — The Three-Layer Mental Model

> Keep this as the high-level map while building the app.
> Source of truth: `code/database/schema.sql` · full plan: `architecture/oca-prayer-app-plan-v3.md`

**The one idea that matters:** the SQL schema is *only the server half* of the app. Everything
sensitive stays on the phone; only what's social/public goes to Supabase. That division *is* the
privacy-first architecture, made concrete in six tables.

---

## The core split

| Surface | Where it lives | In the schema? |
|---|---|---|
| Prayer book, Akathist | **On-device** | ❌ (never touches server) |
| Jesus Prayer counter, prayer rule | **On-device** | ❌ (private) |
| UI prefs (font, theme) | **On-device** | ❌ (private) |
| Readings, Synaxarion, Psalter, Calendar, Quotes | Server → cached locally | ✅ |
| Prayer wall | **Server** (online only) | ✅ `wall_posts` |
| Common Prayer Time | Server → cached locally | ✅ `common_prayer` |

---

## The three layers

```
┌─ LAYER 1 · On-device (private, offline, no account, works with NO network) ─┐
│  Prayer book · Akathist · Jesus Prayer counter · Prayer rule · UI settings  │
│  consumer: "I use this every day, I never even sign in."                    │
│  → NOT in schema. Design first.                                             │
├─ LAYER 2 · Hosted + cached (server source of truth, cached on-device) ──────┤
│  Readings · Synaxarion · Psalter · Calendar/fasting · Quotes                │
│  consumer: "I open the app, it shows today's content."                      │
│  → tables: readings, feast_cal, psalter, quotes, content_ver                │
├─ LAYER 3 · Live server (social — needs network) ────────────────────────────┤
│  Prayer wall (named, direct-publish, admin removes) · Common Prayer Time    │
│  consumer: "I post, I see the community, I get notified."                   │
│  → tables: wall_posts, users, common_prayer                                 │
└─────────────────────────────────────────────────────────────────────────────┘
```

**Build bottom-up, in this order (Layer 1 → 3).**

---

## Schema → app mapping

| Table | Powers | Consumer layer | Online needed? |
|---|---|---|---|
| `users` | Login + display name | 3 | Yes |
| `wall_posts` | Prayer wall (direct-publish; admin sets `removed`) | 3 | Yes |
| `common_prayer` | Common Prayer Time singleton (Priest-set) | 3 | Sync only |
| `content_ver` | Version manifest for hosted content | 2 | Update only |
| `readings` | Typika Epistle + Gospel (day-basis) | 2 | Pull only |
| `psalter` | Psalter (Septuagint, 150 psalms in 20 kathismata) | 2 | Pull only |
| `feast_cal` | Feast / fasting calendar (fasting_level: 0=no fast, 1=fish/oil/wine, 2=dairy/eggs, 3=strict fast) + synaxarion link | 2 | Pull only |
| `quotes` | Church Fathers quotes | 2 | Pull only |

*(On-device tables — counter, book, pravilo, prefs — don't exist in the schema by design.)*

---

## Build order (recommended)

1. Supabase project + apply `schema.sql` ✅ (done)
2. Seed a little content (1 reading, 1 feast, 1 quote) so screens have real data
3. **Design Layer 1** in Flutter via OpenCode (counter, prayer book) — settles the **design system**; gated by an Agent-Native Plans `/visual-plan` review
4. Design Layer 2 (daily screen) and Layer 3 (wall, common prayer time) — design language exists, Supabase is live

---

## Cross-cutting (applies to all layers)

- **Privacy:** local-first personal data, minimal permissions. **No prayer content, counter values, wall posts, names, or identity ever leaves the device.**
- **Telemetry (default-on, disclosed, toggleable):** minimal OTel client SDK — crash reports, anonymous install ID, app lifecycle, content-sync health, push delivery. Disclosed in the privacy statement; user can disable in Settings.
- **Observability (server only):** OpenTelemetry SDK in Supabase Edge Functions + content
  pipeline → self-hosted backend. Ops telemetry about infrastructure, never user/device data.
- **Design language:** Material Expressive (M3) — Flutter native Material 3 + custom tokens, dressed
  in the warm-minimalism aesthetic (see `design-direction.md`).
- **Notifications:** local (timed reminders) + remote push (FCM/APNs) via default methods.
- **Content:** off-line bundle (book, akathist) + hosted (everything else); text-only, minimal footprint.
- **Auth:** required only for Layer 3 posting (name). Optional everywhere else.
