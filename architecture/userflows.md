# Userflows — OCI Prayer App

> **Purpose:** Rough userflow paths for the UI/UX designer — the bridge between features
> and experience. Drafted with Uriel; pending final confirmation + Priest feedback.
> **Context:** `architecture/overview-three-layers.md` (structure),
> `architecture/design-checklist.md` (designer scope), `architecture/design-direction.md` (aesthetic).

---

## 1. Navigation model

**Bottom toolbar — 5 tabs (centre-out order):**

```
[Prayer Book] [Jesus Prayer] [Home] [Prayer Wall] [Calendar]
   leftmost     middle-left   middle  middle-right   rightmost
```

- **Home = the hub.** Everything is reachable from Home in ≤2 taps.
- Each tab is a dedicated page (no nested tab-within-tab).

**Key scope decisions (confirmed):**
- **No progress tracking anywhere.** No prayer-rule (pravilo) checklist, no streaks, no goals,
  no history. The Jesus Prayer counter is a **session-only repetition counter** — discarded on close.
  (Privacy-positive; also a deliberate scope cut from earlier drafts.)
- **Settings:** single entry = Home grid. No top-bar gear. May change per user feedback later.
- **Auth:** guest-mode everywhere; sign-in ONLY for wall posting. Never forced,
  never upfront — always contextual.
- **Orientation:** portrait-only.

---

## 2. Home page anatomy (the hub)

```
┌───────────────────────────────────────┐
│  ☩  Golden Orthodox Cross              │
│  [OCI logo]               [Day/Date]   │  ← tap Date → Calendar page
├───────────────────────────────────────┤
│  ◀  Morning | Evening | Jesus Prayer  ►│  ← hero carousel (the daily reason to open)
├───────────────────────────────────────┤
│  "A Saint's quote…"                    │
├───────────────────────────────────────┤
│  ▫ Typika         ▫ Akathist           │
│  ▫ Synaxarion     ▫ Psalter            │
│  ▫ Calendar       ▫ Prayer Wall        │
│  ▫ Settings       ▫ + open slots       │
└───────────────────────────────────────┘
```

- **Top row:** cross (decorative/identity), OCI logo (left), day/date (right → Calendar).
- **Hero carousel:** Morning Prayers / Evening Prayers / Jesus Prayer. This is the front-and-centre
  entry to the app's core daily use.
- **Quote:** a Saint's quote beneath the carousel (today's, from hosted content).
- **Grid of buttons:** links to every page. Content *lives* in the Prayer Book section; Home
  holds the links front-and-centre.
- **Psalter** is a full book reader (like the prayer book), not a day-view item. It lives in the hosted
  content layer, pulled and cached on demand.
- **Open slots** in the grid pending the Priest's feedback (unnamed pages to be added later).

---

## 3. Core flows

### 3.1 Daily rhythm — Morning / Evening (the hero)
```
Home → hero carousel [Morning Prayers] → Prayer Book → Morning section (read)
Home → hero carousel [Evening Prayers] → Prayer Book → Evening section (read)
```
- The **links** are front-and-centre on Home.
- The **content** lives in the Prayer Book section (single source of truth for all prayers).
- No checklist, no completion tracking — just open and read/pray.

### 3.2 Jesus Prayer counter (session-only)
```
Home hero [Jesus Prayer]  OR  Jesus Prayer tab
  → counter screen
  → tap / hold → counts + haptic
  → close → discarded (NOT persisted, no history)
```
- The counter is the app's primary *gesture* moment.
- **Deliberately no storage:** repetition counter only. Drop goal/streak/history from design.

### 3.3 Prayer wall (the only auth'd flow)
```
Prayer Wall tab → scroll approved posts → tap [compose]
   ├─ not signed in → contextual light sign-in (name + email) → back to compose
   ├─ write request → Post → publishes IMMEDIATELY (direct-publish) → confirmation
   └─ my post → edit / delete own
```
- Auth is **triggered only by attempting to post** — never upfront, never pushy.
- Direct-publish: no approval gate; admin removes violations after the fact (admin path is
  separate, not a normal userflow).
- Wall is online-only; offline handled gracefully (see states).

### 3.4 Calendar & day-view (aggregation)
```
Calendar tab  OR  Home [Day/Date]  OR  feast-notification
  → Calendar page (month/grid of days)
  → tap a day → day-view (everything for that date in ONE page):
       Day · Date (Old Calendar — Moscow Patriarchate)
       Feast · Fasting level (0/1/2/3)
       Readings · Synaxarion · Quotes · Tone
       Common Prayer Time → [taps through to Prayer Wall at the set time]
```
- **Calendar-tap** → top of the Calendar page.
- **Feast-notification** → the *Feast section* of the day-view (bookmark if possible;
  fallback = day-view top — user scrolls slightly).
- **Common Prayer Time** is NOT rendered inside the day-view; it links OUT to the Prayer Wall.
- Everything else for the date aggregates on one page so users never get lost.

### 3.5 Settings
```
Home grid → Settings
   Theme (light / dark / auto) · Font size · Line spacing / justification
   Notifications · About / Privacy (no analytics)
```

### 3.6 Onboarding / first launch
```
Launch → Home/Today directly. NO forced signup, NO barrier, NO tour.
```
- Open straight to Home. "Sign in only to post on the Wall" is a calm passive note, not a modal.

### 3.7 Psalter (book reader)
```
Home grid → Psalter
  → kathisma list (1–20) → psalm list → psalm reader
  → browse by kathisma or psalm number
```
- The Psalter is a hosted full book, cached for offline reading, LXX numbering, arranged in the
  20 kathismata.
- Same reader affordances as the prayer book: font size, line spacing, theme.

---

## 4. Notification destination map

| Notification | Destination |
|---|---|
| Feast / fasting alert | Calendar day-view → **Feast section** (bookmark / fallback = day-view top) |
| Common Prayer Time (at set time) | **Prayer Wall** |
| Wall activity (e.g. own post) | **Prayer Wall** |

---

## 5. Open items (to resolve)

- [ ] **Home grid "other places"** — left open pending Priest feedback (unnamed slots).
- [ ] **Carousel vs. vertical** treatment of the hero (to resolve with designer — user+designer).
- [ ] Platform conventions (iOS HIG vs Material) — with designer.
- [ ] Auth implementation detail (email+name vs name-only) — wall compose.
- [ ] Notification bookmark/deep-link precision (feast → exact feast section) — technical check.

---

## 6. Flows mapped to the 3-layer architecture

| Flow | Layer | Online needed? |
|---|---|---|
| Morning/Evening (hero → Prayer Book) | 1 (on-device) | No |
| Jesus Prayer counter | 1 (on-device) | No |
| Settings | 1 (on-device) | No |
| Calendar day-view content | 2 (hosted, cached) | Pull only |
| Psalter (book reader) | 2 (hosted, cached) | Pull only |
| Prayer Wall + Common Prayer Time | 3 (live server) | Yes |
