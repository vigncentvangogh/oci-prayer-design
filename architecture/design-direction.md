# Design Direction — OCI Prayer App

> **Status:** DRAFT — high-level direction, **pending Uriel's approval**.
> **Owner:** Uriel + Anna. Full design walkthrough (type scale, exact palette, spacing,
> per-screen) is a separate session to be run after this direction is approved.
> Related: `architecture/overview-three-layers.md` (the app's structural model).

---

## 1. North Star

> **"A still point, not a feed."**

The app should feel like a quiet corner of a church — calm, unhurried, intentional.
It is the antidote to the busy-ness it competes with. Not a productivity app, not a
social feed. A place to slow down.

Everything in the design serves this: restraint, generosity of space, respect for the text.

---

## 2. Aesthetic: Warm Minimalism

Your stated preference is **brutalist / minimalist / utility-first**. We keep that skeleton —
clean grids, generous whitespace, no decorative flourish, high legibility — but temper it
with warmth, because a raw brutalist palette (harsh black/white, stark red) reads cold for prayer.

- **Restraint + utility first** (your lean), with
- **Warm neutrals** — soft off-whites, warm grays (never pure hospital-white)
- **One meaningful accent** drawn from Orthodox tradition

### Design language: Material Expressive

The implementation baseline is **Material Expressive** (Material 3 Expressive), which Flutter
supports natively — plus custom tokens. It gives us dynamic color, expressive shape tokens, and
calm motion for free, and it is accessible out of the box — which the design checklist requires
(WCAG AA, touch targets, dynamic type). We **dress it in this warm-minimalism aesthetic**: the M3
baseline is the engine, the warm-minimal palette and restrained motion are the voice. Do not let
the default M3 "bubbly" look win — the expressive shapes and motion stay understated to serve the
still-point north star. See `design-checklist.md` (Part A tokens, Part E accessibility).

### Accent color
**Gold / burnished amber** — the liturgical color; resonates with icons and candlelight.
Deliberate alternative to generic brand-blue. *(Pending Uriel's approval — alt options:
deep Theotokos blue, deep red, quiet green.)*

---

## 3. Type-First

Text *is* the product (prayer book, akathist, readings, quotes). Typography is therefore
the design system's core element.

- **Serif** for liturgical / long-reading text → carries gravitas and a reading rhythm.
- **Clean sans** for UI chrome, labels, navigation.
- **Large, comfortable, user-scalable** type (font-size setting is a hard requirement).
- **Generous line-height**, strong but quiet hierarchy.

---

## 4. Dark + Light, Both First-Class

User-adjustable (light / dark / auto) is a hard requirement, so both are designed properly:

- **Light** = default, warm off-white base.
- **Dark** = a considered alternative — easier on eyes for night prayer; dark + gold is the
  strongest expression of the aesthetic. (Real dark, not inverted-light.)

---

## 5. Layers Reinforce Structure

The three-layer architecture (see `overview-three-layers.md`) maps directly to visual separation:

| Layer | Mood | Intent |
|---|---|---|
| **1 · On-device** (counter, book, rule) | Calmest, most austere, contemplative | The **counter** is the most beautiful object in the app — treated with reverence (deliberate gesture, haptic). |
| **2 · Hosted/cached** (daily content) | Clean "daily column," lightly scrolled | Date, feast, fasting level, reading, quote. Editorial but calm. |
| **3 · Live server** (wall, common prayer) | Visible but restrained | The wall reads as a gentle **list of names**, never loud. |

---

## 6. Privacy as a Visual Value

Nothing phones home; the design should *feel* private too.

- No ads-shaped clutter, no "trending," no engagement bait.
- **Subtle "on device only" marker** on private items (small lock / leaf glyph) reinforces the
  local-first trust story.
- Calm microcopy, no urgency patterns.

---

## 7. Icons & Logo

- **Icons:** minimal line icons, functional only, few.
- **Logo:** a single simple mark — think a **candle**, a **cross**, or a **prayer-rope knot**.
  Calm, scalable, works at app-icon size and inline.

---

## 8. Open design decisions (for the walkthrough session)

- [ ] Approve **warm minimalism** vs. a more austere/pure-brutalist expression.
- [ ] Approve **accent = gold/amber** (vs. deep blue / deep red / quiet green).
- [ ] Serif choice for liturgical text (which family — e.g. a humanist serif vs. a more
      liturgical-dressage serif).
- [ ] Date / feast header hierarchy on the daily screen.
- [ ] Counter interaction design (gesture + haptic language).
- [ ] Dark theme depth and the gold treatment under both modes.
- [ ] Logo mark direction (candle / cross / knot).

---

> **Next:** run the design walkthrough (type scale, exact palette tokens, spacing scale,
> per-screen wireframes for Layers 1→3) in a fresh session, following this approved direction.
