# App Design Checklist — OCI Prayer App

> **Purpose:** Everything a UI/UX designer needs to have on hand before designing this project.
> Work through this left-to-right; every unchecked box is a decision to make (with Uriel/Anna),
> then hand to the designer to execute.
> **Context docs:** `architecture/overview-three-layers.md` (structure),
> `architecture/design-direction.md` (aesthetic: warm minimalism, gold accent — pending approval).

---

## PART A — FOUNDATION (the design system)

### A1. Brand & identity
- [ ] **Design language: Material Expressive (M3)** — Flutter native Material 3 + custom tokens — the implementation baseline (see `design-direction.md` §2)
- [ ] App name final: **OCI Prayer App**
- [ ] Tagline / one-line value prop
- [ ] Logo mark direction (candle / cross / prayer-rope knot — from design-direction doc)
- [ ] Logo at sizes: app icon (1024), inline, favicon
- [ ] App icon style (flat / rounded / symbol-only)
- [ ] Brand voice / microcopy tone (calm, reverent, no urgency)

### A2. Color
- [ ] **Primary/accent:** gold/burnished amber (proposed — PENDING approval)
- [ ] Neutral scale: light mode (warm off-whites, warm grays) + dark mode
- [ ] Semantic colors: success, error, warning (reverent, muted — no harsh reds)
- [ ] **Fasting level colors** (map a subtle signal to 0/1/2/3):
      `0 no fast` · `1 fish/oil/wine` · `2 dairy/eggs` · `3 strict fast`
- [ ] Text color on every background (contrast: WCAG AA minimum)
- [ ] Prayer-wall status color (approved) and removed (muted/vanish)
- [ ] Dark mode: true dark palette (not inverted light), gold treatment under both
- [ ] Colors defined as **tokens** (semantic names, not hex literals) for theming

### A3. Typography
- [ ] Serif family for liturgical / long-reading text (gravitas) — family TBD
- [ ] Sans family for UI chrome / labels / nav
- [ ] Type scale (H1→body→caption) with px/rem + line-height defined
- [ ] **User-adjustable font size** (hard requirement) — scale steps
- [ ] Scripture reference styling (book/chapter/verse)
- [ ] Quote attribution styling (source)
- [ ] Reading measures (max line width for liturgy — comfortable line length)

### A4. Spacing & layout
- [ ] Spacing scale (4px base → 8/12/16/24/32/48…)
- [ ] Grid / margins for phone (safe areas, notches, dynamic island)
- [ ] Touch target minimum (≈44–48px)
- [ ] Card / surface elevation system (calm — minimal shadows)
- [ ] Corner radius scale (subtle; not bubbly)

### A5. Iconography & imagery
- [ ] Icon set style: minimal line icons, functional only
- [ ] Icon inventory per feature (list below)
- [ ] **No photos / video** (app is text-only) — decide if *any* imagery (icons, ornament)

---

## PART B — SHARED COMPONENTS

- [ ] Navigation pattern (bottom tab bar? which destinations — see Pages)
- [ ] Top app bar / headers
- [ ] Buttons: primary / secondary / ghost / text — states (normal/pressed/disabled)
- [ ] Cards (content cards, wall post cards)
- [ ] Lists (readings list, wall list)
- [ ] Fab / primary action where needed
- [ ] Text input + form fields (wall post compose, name entry)
- [ ] Toggles / switches (settings)
- [ ] Sliders / steppers (font size)
- [ ] Segmented control (theme: light/dark/auto)
- [ ] Empty states (no posts yet, no content, offline)
- [ ] Loading states (spinner / skeleton)
- [ ] Error states (network fail, post failed)
- [ ] **Offline state** UI (banner? badge?)
- [ ] "On device only" privacy marker (lock / leaf glyph) for private items
- [ ] Toast / snackbar (post published, post removed, prayer scheduled)
- [ ] Confirmation dialogs (destructive: delete post)
- [ ] Bottom sheet (e.g., candidate common-prayer times, share)

---

## PART C — PAGES & NAVIGATION

### C0. Navigation & shell
- [ ] Bottom tab bar (5 destinations, centre-out): **Prayer Book · Jesus Prayer · Home · Prayer Wall · Calendar**
- [ ] Home = hub; everything reachable from Home in ≤2 taps
- [ ] **No progress tracking anywhere** (no streaks/goals/history; counter is session-only)
- [ ] Settings entry = Home grid (single entry; may move later)
- [ ] Portrait-only
- [ ] How the 3 layers map to tabs (see overview doc)

### C0a. Home page (hub) anatomy
- [ ] Golden Orthodox Cross (top, decorative/identity)
- [ ] Top row: OCI logo (left) + day/date (right → Calendar)
- [ ] **Hero carousel:** Morning Prayers / Evening Prayers / Jesus Prayer
- [ ] Saint's quote (below carousel)
- [ ] **Grid of page buttons:** Typika · Akathist · Synaxarion · Psalter · Calendar · Prayer Wall · Settings (+ open slots)
- [ ] Links on Home, content lives in Prayer Book section (single source of truth)

### C1. Calendar day-view (Layer 2 — the everything-for-a-date page)
- [ ] Day · Date (Old Calendar — Moscow Patriarchate)
- [ ] **Feast section** (today's feast, fasting level 0/1/2/3)
- [ ] **Daily reading** (Epistle + Gospel)
- [ ] **Synaxarion** (saint of the day)
- [ ] **Seasonal quote** + tone
- [ ] Common Prayer Time call-out → links OUT to Prayer Wall (not embedded)
- [ ] Feast-notification lands on the **Feast section** (bookmark / fallback = page top)
- [ ] Navigation: full reading / full synaxarion

### C2. Prayer book + Akathist (Layer 1)
- [ ] Prayer book: chapter/section list → reading view
- [ ] Search in prayer book
- [ ] Continuous scroll vs. per-page (forward/back) reading
- [ ] Remember last-read position (bookmark/resume)
- [ ] Akathist: single fixed text, scrollable
- [ ] Reading settings (font size, line spacing, justification, theme) accessible from reader

### C2a. Psalter (Layer 2 — hosted book reader)
- [ ] Kathisma list (1–20) → psalm list → psalm reader
- [ ] Browse by kathisma or psalm number
- [ ] LXX numbering (not Masoretic/KJV) shown consistently
- [ ] Same reader affordances as prayer book (font size, line spacing, theme)
- [ ] Cached for offline reading (hosted content layer)

### C3. Jesus Prayer counter (Layer 1)
- [ ] **Counter UI** (the centerpiece — most beautiful object)
- [ ] Count display (number, prayer-rope knot representation?)
- [ ] **Interaction:** tap/hold gesture + haptic feedback
- [ ] **Session-only:** repetition counter, discarded on close — NO goal/streak/history/storage
- [ ] "On device only" marker (private, ephemeral)

### C4. Prayer wall (Layer 3)
- [ ] Compose new post (name + body, form fields)
- [ ] Post card (name, time, body)
- [ ] List of posts (chronological? newest? grouped?)
- [ ] Direct-publish feedback ("posted" — no approval gate)
- [ ] My posts (edit / delete own)
- [ ] **Admin-only** remove action (not in user UI — note separately)
- [ ] Empty state ("be the first to pray for someone")
- [ ] Wall is online-only — offline handling

### C5. Common Prayer Time (Layer 3)
- [ ] Display of the Priest-set daily time (HH:MM)
- [ ] Notification toggle (remind me)
- [ ] How the time is surfaced (on Home + here)

### C6. Settings / More
- [ ] Theme: light / dark / auto
- [ ] **Font size** slider/stepper
- [ ] **Telemetry toggle** (default ON) — "Help improve the app" / crash + usage data; disclosed in privacy statement
- [ ] Line spacing / justification options (misc UI — scope TBD)
- [ ] Notification preferences (common prayer time, wall activity, feast alerts)
- [ ] About / privacy statement (no analytics)
- [ ] Contact / feedback (if any)

### C7. Onboarding / Auth
- [ ] Onboarding flow: how much? (calm welcome, feature tour?)
- [ ] **Auth:** only needed for Layer 3 (wall posting) — email? name entry?
- [ ] **Guest mode:** ✅ DECIDED — everything works unsigned-in except the wall. Auth exists solely for wall posting (no other surface needs risk mitigation).
- [ ] First-run experience (open straight to Home/Today, no barrier)

---

## PART D — INTERACTIONS, STATES & MOTION

- [ ] Counter haptic/gesture language (the key interaction)
- [ ] Screen transitions (calm, minimal motion — no gaudy animations)
- [ ] Pull-to-refresh (Home/Today content, Wall)
- [ ] Scroll behavior (nav bar behavior on scroll)
- [ ] Push notification tap → deep link to correct screen
- [ ] Local notification interaction (common prayer time fires)
- [ ] App states: empty / loading / error / offline / signed-out
- [ ] Network loss mid-wall-post (queue or error?)

---

## PART E — ACCESSIBILITY & PLATFORM

- [ ] WCAG contrast AA (text + fasting level colors)
- [ ] Screen-reader labels (all screens, counter included)
- [ ] Touch targets ≥44px
- [ ] Dynamic type / larger font support (Android + iOS)
- [ ] Haptic + non-haptic fallback for counter
- [ ] Both themes on iOS + Android
- [ ] Safe areas / notch / dynamic island / gesture bar
- [ ] Landscape orientation? — **DECIDED: portrait-only.**
- [ ] Platform conventions (iOS HIG vs Material 3 — pick a lean) — **DECIDED: Material Expressive (M3) as the baseline** (Flutter native), dressed in warm minimalism; iOS HIG respected for platform-native feel (safe areas, back gesture) but M3 is the design engine.

---

## PART F — PRIVACY-FIRST DESIGN (non-negotiable)

- [ ] **No prayer content / counter / wall posts / names / identity leave the device** — telemetry is crash + anonymous usage only
- [ ] **Telemetry toggle in Settings (default ON)** — disclosed in privacy statement; user can disable
- [ ] Local-first visual cues ("on device only")
- [ ] Minimal permission surface (notifications only; no contacts/location/photos)
- [ ] Privacy statement / "what we collect" microcopy (crash + anonymous usage, disclosed)
- [ ] Wall: name required, no email shown, moderation = admin removal
- [ ] Design must not beg for engagement (no streaks-by-design, no urgency)

---

## Handoff statuses
- [ ] **PENDING APPROVAL (Uriel):** warm minimalism (vs pure brutalist) · gold accent (vs blue/red/green) · serif family · logo mark
- [ ] **DECIDED:** guest mode (auth wall-only) · portrait-only · 5-tab bottom bar · session-only counter (no tracking) · settings=home grid
- [ ] **TO RESOLVE WITH DESIGNER:** hero carousel treatment · platform conventions (iOS HIG vs Material) · misc UI options scope
- [ ] **PENDING PRIEST:** Home grid "other places" slots · auth impl detail · any remaining content scope

> After this checklist is filled, the designer works from `design-direction.md` (aesthetic),
> `overview-three-layers.md` (structure), and this checklist (scope) to produce the design system
> + screen designs. Anna reviews against these docs.
