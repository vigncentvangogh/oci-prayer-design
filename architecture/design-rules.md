# Design Rules — OCI Prayer App

**Version:** 2 · 2026-12-27 · passed through the unslop method
**Owner:** Uriel (approval) · Anna (architecture)
**Audience:** OpenCode (builder) and any designer on the project.

**Source of truth, in order:**
1. This file.
2. `architecture/design-checklist.md` (scope).
3. `architecture/userflows.md` (navigation and flows).
4. `architecture/design-direction.md` (aesthetic).
5. `architecture/oca-prayer-app-plan-v3.md` (architecture and stack).

Where two sources disagree, the higher file wins. Where a rule is marked **OPEN**, stop and ask. Do not guess.

Rules added or changed by the unslop pass carry the tag **(unslop)**. Credit, and the unslop rules that do not transfer, are in Part 15.

---

## Part 0 — How to use these rules

- **0.1** Treat every rule as MUST, unless it says SHOULD or OPEN.
- **0.2** Read this file before writing UI code. Do not start from a blank Material 3 theme.
- **0.3** Cite the rule id in the commit message for each screen. Example: `feat(home): hub layout (R6.2, R5.4)`.
- **0.4** If a screen needs a decision this file does not cover, stop and ask. Do not invent a pattern.
- **0.5** Do not add a screen, tab, field, setting, or animation that is not in the plan.
- **0.6** If a rule blocks a build, report the rule id and the blocker. Do not silently drop the rule.
- **0.7** When in doubt between two options, choose the quieter one.
- **0.8** **(unslop)** Judge the rendered screen, not the code. Screenshot it, then audit it.
- **0.9** **(unslop)** Run the template test on every screen: swap the product name for a meditation app or a notes app. If the screen still fits, it is a template. Push the direction harder.
- **0.10** **(unslop)** Chrome stays quiet. Richness goes into one or two moments of content, never into backgrounds, buttons, borders, or labels.

---

## Part 0A — Direction (unslop, five lines)

These five lines govern every pass. A screen that contradicts them is wrong, even if it follows every other rule.

- **D1 · Product.** A prayer book, a Jesus Prayer counter, and the church's daily cycle, for an Orthodox diocese, on a phone, offline.
- **D2 · Character.** Still, exact, a little warm. Banned words: clean, modern, sleek, minimal, premium.
- **D3 · World.** A church interior at candlelight: warm plaster, ink on paper, one gold leaf. This sets the neutral tint, the accent, and the one ornament.
- **D4 · Moments.** Two only. The counter screen, and the reading page. These carry the weight, the size, and the one expressive motion.
- **D5 · Signature.** **OPEN.** Proposal: the date line, set in the serif as `30th Sunday after Pentecost · Tone 5`, with the tone as a small gold numeral. It repeats on Home and on the day view, and no other app would have it. Alternative: a small woven knot mark that carries the fasting level. Uriel to choose.
- **D6** **(unslop)** One signature, in one place. Do not add a second.

---

## Part 1 — Product invariants (never negotiate)

- **1.1** The app is text-first. No photos, no illustration, no audio, no video.
- **1.2** No streaks, goals, badges, levels, history, or progress bars. Anywhere.
- **1.3** The Jesus Prayer counter is session-only. It is discarded on close. Never persist it.
- **1.4** No engagement bait. No "come back", no nudges, no unread counts, no red dots for content.
- **1.5** No third-party analytics, no ad SDK, no tracking pixel, no attribution SDK.
- **1.6** Prayer content, counter values, wall names, and reading position never leave the device.
- **1.7** Permissions are notifications only. No contacts, location, camera, or photo access.
- **1.8** English only in v1. Do not build an i18n layer.
- **1.9** Portrait only. Do not build a landscape layout.
- **1.10** Guest mode is the default. Sign-in appears only when the user posts to the wall.
- **1.11** Text-only means the reading experience is the product. Every other surface defers to it.
- **1.12** **(unslop)** No greeting headline. No "Welcome back". The title names the context, which here is the date.
- **1.13** **(unslop)** No `PRO`, `New`, or `Beta` badge. No badge of any kind.

---

## Part 2 — Design language and tokens

- **2.1** Baseline is Material 3 Expressive via Flutter. Set `useMaterial3: true`.
- **2.2** Dress M3 in warm minimalism. Restraint first, warmth second, decoration never.
- **2.3** M3 default shapes, motion, and color roles are a starting point, not the design. Override them.
- **2.4** All visual values live in one token file. No hex literal, no magic number in a widget.
- **2.5** Expose custom tokens through `ThemeExtension`. Do not read raw colors in widgets.
- **2.6** Spacing scale is 4-based: 4, 8, 12, 16, 20, 24, 32, 40, 48, 64. No other spacing values.
- **2.7** Screen gutter is 20 on phone. Content column is full width minus gutter.
- **2.8** Corner radius scale: 4 for a keycap or tag, 8 for a control, 12 for a card, 16 for a sheet, 20 for a full-height panel. Nothing rounder.
- **2.9** Elevation is tonal, not shadowed. Use surface tints. One soft shadow maximum.
- **2.10** No gradients, no glow, no glassmorphism, no blurred backgrounds. This is stricter than unslop, which allows a tone shift inside one neutral. We allow none.
- **2.11** No decorative borders. A rule (1px hairline) is allowed to separate sections.
- **2.12** Motion tokens: 150ms for state change, 220ms for screen transition, ease-out.
- **2.13** No spring, bounce, or overshoot, except the counter tick (R8.3).
- **2.14** Icons are line icons from one set, 1.5 stroke. Functional only.
- **2.15** Icon inventory is capped. If an icon is not in the inventory, use a text label.
- **2.16** The only ornament allowed is the cross on Home. It is identity, not decoration.
- **2.17** **(unslop)** Hairlines are the text colour at 8 percent opacity. Use one value, not a range.
- **2.18** **(unslop)** Nested radius equals the outer radius minus the padding, with a floor of 4. A 16 card with 8 padding holds an 8 inner surface.
- **2.19** **(unslop)** Icon size is 20 in rows and 24 in the bottom bar, from the same set. This is the mobile counterpart of unslop's 16 and 18, and it keeps the 48dp target.
- **2.20** **(unslop)** One accent, used on a few percent of the screen. If accent appears on three elements, two are wrong.
- **2.21** **(unslop)** Shadows are neutral, soft, and small: `0 1px 2px rgba(0,0,0,0.05)` on light. Dark depth comes from surface steps, not shadows.
- **2.22** **(unslop)** Depth has three levels only: page, card, raised. A fourth level means the layout is doing too much.

---

## Part 3 — Typography

- **3.1** Two families only: one serif for liturgical and long reading text, one sans for UI.
- **3.2** The serif family is **OPEN**. Bundle a candidate and make it a one-line swap.
- **3.3** Bundle fonts as assets. Never fetch a font at runtime. Never use a webfont.
- **3.4** Type scale in logical pixels: 12, 14, 16, 20, 24, 32, 40, 56.
- **3.5** Body reading size is 17 at scale 1.0. UI body is 15. Minimum is 15 after any scaling.
- **3.6** Line height is 1.6 for reading text, 1.35 for UI text, 1.2 for headings.
- **3.7** Reading measure is 66 characters maximum. Set a max content width, not a percentage.
- **3.8** Reading text is left aligned, ragged right. Justification is off by default.
- **3.9** Never centre a paragraph. Centre only single-line labels and the counter number.
- **3.10** Paragraph spacing is 1em. Do not indent paragraphs. Do not use drop caps.
- **3.11** Headings are sans, weight 500, sentence case. No all caps except a 12px section label.
- **3.12** The counter numeral is 56, tabular. This is the only place the scale is exceeded, because the counter is a moment.
- **3.13** Scripture references use the pattern `Book Chapter:Verse`, sans, 14, muted.
- **3.14** Quote attribution is a separate line, sans, 14, muted, preceded by a hairline, not a dash.
- **3.15** User font size is a hard requirement. Provide 5 steps from 0.85 to 1.6.
- **3.16** Font size scales the reading text and the UI labels. It never breaks layout.
- **3.17** At the largest step, reading text must still fit 66 characters per line without clipping.
- **3.18** Do not use italics for emphasis in UI. Use weight or a colour step.
- **3.19** **(unslop)** Weights are 400 and 500. Use 600 rarely, for the counter label only. Never 700 or heavier.
- **3.20** **(unslop)** Letter spacing is 0 below 16px, minus 0.02em from 40px. Never tighten small text.
- **3.21** **(unslop)** Hierarchy comes from size and colour, not weight. If two headings differ only in weight, one is redundant.
- **3.22** **(unslop)** Numbers use tabular figures and one format across the app. No 7 beside 07.

---

## Part 4 — Color

- **4.1** Neutral base is warm: off-white and warm grey. Never pure white, never pure black.
- **4.2** Accent is burnished gold or amber. This is **OPEN** pending Uriel's approval.
- **4.3** Accent is used at most twice per screen. It marks the one action or the one state.
- **4.4** Accent is never used for body text, never for large fills, never for a background.
- **4.5** Build accent as a token pair: one for light mode, one for dark mode. Test both.
- **4.6** Semantic colors are muted: sage for success, clay for error, ochre for warning.
- **4.7** Never use pure red for an error. Never use a red dot or a red badge.
- **4.8** Fasting level uses a 4-step signal, not a traffic light:
      `0` no fast · `1` fish, oil, wine · `2` dairy, eggs · `3` strict fast
- **4.9** Fasting level is shown as a short text label plus one muted swatch. Never a colored banner.
- **4.10** Dark mode is a real dark palette, not inverted light. Base is a warm near-black.
- **4.11** Dark mode keeps the gold accent, raised in luminance and lowered in saturation.
- **4.12** Theme follows light, dark, or auto from Settings. Auto follows the system.
- **4.13** Contrast is WCAG AA minimum: 4.5:1 for text, 3:1 for large text and icons.
- **4.14** Check every fasting swatch and every accent-on-surface pair against AA before merge.
- **4.15** Surfaces step by tone, not by shadow. Three surface levels are enough.
- **4.16** Removed wall posts fade to a muted state. They do not turn red.
- **4.17** **(unslop)** Three text roles only: primary, secondary, muted. A fourth grey is a bug.
- **4.18** **(unslop)** Accent carrying text reaches 4.5:1. When gold is used as ink on light, use a darker gold.
- **4.19** **(unslop)** Surfaces stay neutral. A background that reads brown, blue, or green has gone too far.
- **4.20** **(unslop)** Semantic colour carries meaning only. Never colour a section for decoration.

---

## Part 5 — Navigation and layout

- **5.1** Bottom bar has exactly 5 destinations, in this order:
      Prayer Book · Jesus Prayer · Home · Prayer Wall · Calendar
- **5.2** Home is the centre destination and the default tab.
- **5.3** Every page is reachable from Home in 2 taps or fewer.
- **5.4** Home is a hub of links. Content lives in the Prayer Book section, never duplicated.
- **5.5** No nested tab bars. No drawer. No top-bar gear icon.
- **5.6** Settings has one entry point: the Home grid.
- **5.7** Bottom bar height respects the safe area and the gesture bar.
- **5.8** Bottom bar labels are always visible. Do not hide labels on scroll.
- **5.9** Touch targets are at least 48dp, with at least 8dp between targets.
- **5.10** Respect notches, dynamic island, and gesture insets on every screen.
- **5.11** Back navigation follows platform convention. Android back never exits mid-flow.
- **5.12** Screen titles sit in a plain app bar with no shadow and no accent fill.
- **5.13** Do not add a floating action button. Primary actions live in the content.
- **5.14** A screen has one primary action. Secondary actions are text buttons.
- **5.15** **(unslop)** Give every screen one lead element. Equal-weight repeats in a row are the template tell.
- **5.16** **(unslop)** Compose the first screen as a whole. No dead empty band above the fold.
- **5.17** **(unslop)** Mobile stacks in reading order. A dense block gets simpler, never zoomed down.

---

## Part 6 — Screens

### Home (hub)

- **6.1** Order top to bottom: cross, logo and date row, hero, quote, grid.
- **6.2** The date on the right opens the Calendar. The logo does nothing.
- **6.3** Hero has three entries: Morning Prayers, Evening Prayers, Jesus Prayer.
- **6.4** Hero treatment, carousel or vertical, is **OPEN**. Build vertical by default, keep it swappable.
- **6.5** Hero never auto-advances. No dots if there is no carousel.
- **6.6** Quote block shows one quote plus attribution. Tap does nothing in v1.
- **6.7** Grid holds: Typika, Akathist, Synaxarion, Psalter, Calendar, Prayer Wall, Settings.
- **6.8** Grid cells are equal, 2 columns, icon plus label. No badge, no count.
- **6.9** Leave open slots out of the build until the Priest names them.

### Calendar and day view

- **6.10** Calendar is the Old Calendar (Moscow Patriarchate). Show the civil date as secondary.
- **6.11** Day view aggregates one date on one page, in this order: date, feast, fasting level, readings, synaxarion, quote, tone.
- **6.12** A feast notification lands on the feast section. Fall back to the page top.
- **6.13** Common Prayer Time is not embedded in the day view. It links out to the wall.
- **6.14** Month grid uses one accent mark for a feast. No other colour coding.

### Prayer Book and Akathist

- **6.15** Prayer Book is section list to reader. Two levels maximum.
- **6.16** The reader is continuous scroll. No page flip.
- **6.17** Reader controls: font size, line height, theme. Nothing else.
- **6.18** Remember the last read position. Store it on device only.
- **6.19** Search covers the bundled book only. No server search.
- **6.20** Akathist is one fixed text in one scroll view. No chapters, no progress.

### Psalter

- **6.21** Psalter is kathisma list, psalm list, psalm reader. Three levels.
- **6.22** Use Septuagint numbering everywhere, including references and search results.
- **6.23** Psalter uses the same reader component as the Prayer Book.

### Jesus Prayer counter

- **6.24** The counter is the most considered object in the app. Give it a full screen.
- **6.25** One number, centred, largest numeral, tabular figures.
- **6.26** Tap anywhere on the surface to count. No button shape.
- **6.27** Long press is not a count. Reset is a separate, confirmed action.
- **6.28** Reset shows a confirmation. Reset also discards the count.
- **6.29** Show an "on device only" marker on this screen.
- **6.30** Leaving the screen discards the count. No restore prompt, no save.
- **6.31** No goal, no target, no ring, no progress arc, no time elapsed.

### Prayer Wall

- **6.32** Wall is a chronological list of posts. Newest first.
- **6.33** A post shows name, time, and body. Nothing else.
- **6.34** No likes, no reactions, no comment counts, no follower counts, no share.
- **6.35** Compose requires a name. Sign-in happens here, at the moment of posting.
- **6.36** Posting is direct-publish. Show a calm confirmation, not a celebration.
- **6.37** Users can edit or delete their own posts. Admin removal is not in the user UI.
- **6.38** The wall is online only. Offline shows saved posts and a disabled compose.
- **6.39** Empty state is one line and one action: be the first to pray for someone.

### Settings

- **6.40** Settings order: theme, font size, line height, notifications, privacy, about.
- **6.41** Theme is a three-way segmented control: light, dark, auto.
- **6.42** Font size is a stepper, not a slider. Five labelled steps.
- **6.43** Telemetry toggle exists, default on, with one plain sentence of explanation.
- **6.44** Privacy screen states what is collected and what never leaves the device.
- **6.45** No account management screen in v1 beyond sign out.

### Onboarding

- **6.46** Launch goes straight to Home. No welcome modal, no tour, no permission prompt.
- **6.47** Ask for notification permission only when the user enables a reminder.
- **6.48** Sign-in is never shown before the first wall post.

### Screen rules added by the unslop pass

- **6.49** **(unslop, Home)** The hero needs one lead entry, larger than the other two. Three identical tiles are the template tell. This conflicts with R6.3 and is **OPEN** for Uriel.
- **6.50** **(unslop, Home)** The 7-cell grid needs rhythm: one lead cell, or two rows of unequal weight. Seven identical cells read as a template. This conflicts with R6.8 and is **OPEN**.
- **6.51** **(unslop, Home)** The date line carries the signature (D5). It is the one place Home may be distinctive.
- **6.52** **(unslop, reading pages)** The reading page is moment two. Set the text with care: measure, leading, and one quiet opening line. Everything else on the page stays plain.
- **6.53** **(unslop, counter)** The counter is moment one. It may hold the one expressive motion, one haptic, and the largest type. Nothing else on the screen competes.
- **6.54** **(unslop, wall)** The wall reads as a list of names, not a row of equal cards. A plain list is correct here. Do not vary it.

---

## Part 7 — Components and states

- **7.1** Every list has four states: loading, empty, error, offline.
- **7.2** Loading shows a skeleton after 300ms. Never a spinner on first paint.
- **7.3** Empty states are one sentence and one action. No illustration, no mascot.
- **7.4** Error copy is plain and says what to do next. No codes, no stack traces.
- **7.5** Offline shows a thin banner: "Offline. Showing saved content."
- **7.6** Offline banner is not a snackbar. It stays until the network returns.
- **7.7** Snackbars are for confirmation only. One line, no action, 3 seconds.
- **7.8** Destructive actions use a dialog with a plain verb, not "Are you sure?".
- **7.9** Inputs have a visible label, never a placeholder-only field.
- **7.10** The compose field grows with text and never scrolls inside a fixed box.
- **7.11** Cards are used only for wall posts. Everything else is a list row or a section.
- **7.12** Do not nest a card in a card. Do not put a shadow on a card.
- **7.13** Pull to refresh exists on Home content and the Wall. Nowhere else.
- **7.14** Every async action has a disabled state and a progress state.
- **7.15** **(unslop)** Active state is a small surface step plus a hairline. Not a gradient, not a glow.
- **7.16** **(unslop)** Focus is visible for keyboard and switch users. The ring stays in palette.
- **7.17** **(unslop)** Mock content looks real: a real psalm number, a real saint, a plausible name. Never `[X]` or `123,456`.
- **7.18** **(unslop)** Counts and meta are quiet text, often muted. Never a pill.

---

## Part 8 — Motion and haptics

- **8.1** Motion explains a change. It never decorates.
- **8.2** Screen transitions are a short fade or a short shared-axis slide. No zoom.
- **8.3** The counter tick is the one expressive motion: a 120ms scale of 1.0 to 0.96 and back.
- **8.4** The counter fires a light impact haptic per count. Throttle it if taps are faster than 100ms.
- **8.5** Provide a non-haptic path. Haptics are additive, never required to understand state.
- **8.6** Respect the system reduce-motion setting. Replace motion with a 0ms state change.
- **8.7** No looping animation, no shimmer, no pulse, no parallax.
- **8.8** Do not animate the bottom bar. Do not hide it on scroll.
- **8.9** **(unslop)** One easing curve for the whole app: `cubic-bezier(0.22, 1, 0.36, 1)`.
- **8.10** **(unslop)** Durations: 120 to 180ms for press, hover, and toggles. 160 to 220ms for sheets and menus. 300 to 500ms for a screen entrance.
- **8.11** **(unslop)** Animate opacity and transform only. Never animate width, height, top, left, or margins. They stutter on weak devices.
- **8.12** **(unslop)** One entrance on load. Rise 6 to 12px, stagger 40 to 60ms, six items maximum.
- **8.13** **(unslop)** Press scale is 0.97 to 0.98. Nothing moves more than a few pixels on press.

---

## Part 9 — Copy and tone

- **9.1** Voice is calm, plain, and reverent. Short sentences. No exclamation marks.
- **9.2** Sentence case for labels, buttons, and headings. Title case only for proper nouns.
- **9.3** No emoji anywhere in the UI.
- **9.4** No urgency. Ban: "now", "hurry", "don't miss", "last chance", "streak".
- **9.5** No filler in empty states. Ban: "Oops", "Whoops", "Uh oh".
- **9.6** Buttons use a verb: "Post", "Save", "Remove". Never "OK" or "Submit".
- **9.7** Do not address the user as "we". The app is not a community manager.
- **9.8** Say "on device" rather than "locally stored" or "offline-first".
- **9.9** Do not name a saint, feast, or fasting rule in mock copy. Use real content or a neutral label.
- **9.10** Dates show the church date first, the civil date second.
- **9.11** **(unslop)** Short strings take no trailing period. Paragraphs keep theirs.
- **9.12** **(unslop)** Ban the hype list: supercharge, seamless, unlock, magic, revolutionise, game-changing, AI-powered.
- **9.13** **(unslop)** Make no claim the app cannot show. Ask, then make it quiet and specific, or remove it.
- **9.14** **(unslop)** A number says what it compares to. "3 new since yesterday", not "3 new!".
- **9.15** **(unslop)** Labels are short: "Search", not "Search anything...".

---

## Part 10 — Accessibility

- **10.1** Every interactive element has a screen reader label. Icon-only buttons need one.
- **10.2** The counter exposes a value and a labelled increment action to the screen reader.
- **10.3** Support system dynamic type up to 200 percent without clipping.
- **10.4** Focus order follows visual order on every screen.
- **10.5** Colour is never the only signal. Pair every colour state with text or shape.
- **10.6** Minimum tap target is 48dp. Check the grid cells and the reader controls.
- **10.7** Test both themes with the largest font step before merge.
- **10.8** The wall list announces name, then time, then body.
- **10.9** **(unslop)** No text below 12. The web floor is 11, and this app does not go there.

---

## Part 11 — Build guardrails for OpenCode

- **11.1** Flutter stable, Dart, package id `org.orthodoxindia.oci_prayer_app`.
- **11.2** No dependency outside this list without asking: `flutter`, `sqflite` or `drift`, `flutter_local_notifications`, `supabase_flutter`, `intl`, `flutter_svg`.
- **11.3** No analytics, crash, or ads package. Do not add Firebase Analytics or Crashlytics.
- **11.4** Layer 1 screens make zero network calls. Prove it with a test that fails on any HTTP client use.
- **11.5** Local storage holds reading position, theme, font size, and cached content only.
- **11.6** Never write a counter value to storage, logs, or analytics.
- **11.7** All content strings for UI chrome live in one strings file. No inline literals in widgets.
- **11.8** All colours, spacing, radii, and durations come from tokens. Grep for hex before you commit.
- **11.9** Widget tests cover: tab order, font scaling at step 5, offline banner, empty wall.
- **11.10** Screenshot each screen at 390x844 in light and dark, and attach them to the PR.
- **11.11** Run the app on a 2GB Android emulator. Report startup time and scroll smoothness.
- **11.12** If a rule conflicts with the approved visual plan, the rule wins. Report the conflict.
- **11.13** **(unslop)** Do not animate on scroll. Scroll-triggered work is what janks on a 2GB device.
- **11.14** **(unslop)** Render and look before you change anything else. Budget three renders per run.
- **11.15** **(unslop)** Do not replace a removed decoration with a new one. No grain, noise, glass, or bento grid.

---

## Part 12 — Definition of done (per screen)

- [ ] Layout matches Part 6 for that screen, in order.
- [ ] No hex literal, no magic spacing, no inline string.
- [ ] Light and dark both checked at 390x844.
- [ ] Largest font step checked, nothing clips.
- [ ] Loading, empty, error, offline states present.
- [ ] Touch targets at least 48dp.
- [ ] Screen reader labels present and in visual order.
- [ ] Zero network calls on Layer 1.
- [ ] No banned pattern from Part 1.
- [ ] Template test passed: the screen does not fit a meditation app.
- [ ] One lead element per screen, and the signature appears once.
- [ ] Rule ids cited in the commit message.

---

## Part 13 — Open decisions (do not guess)

These are unresolved. OpenCode must stop and ask before building the affected surface.

| # | Decision | Current state | Blocks |
|---|---|---|---|
| O1 | Warm minimalism vs pure brutalist | Proposed, not approved | Global look |
| O2 | Accent: gold vs deep blue, deep red, quiet green | Gold proposed | Global colour |
| O3 | Serif family for liturgical text | Not chosen | Reading views |
| O4 | Logo mark: candle, cross, or prayer-rope knot | Not chosen | App icon, Home |
| O5 | Hero: carousel or vertical stack | Not chosen | Home |
| O6 | Auth detail: name only, or name plus email | Not chosen | Wall compose |
| O7 | Home grid open slots | Waiting on the Priest | Home |
| O8 | Misc UI options beyond font size and theme | Not chosen | Settings |
| O9 | Signature: date line or fasting knot | Proposed in D5 | Home, day view |
| O10 | Hero lead entry, and grid rhythm | Proposed in R6.49 and R6.50 | Home |

### Two source contradictions to settle before the build

- **C1 · Telemetry.** Plan v3 §3 says "no telemetry defaults" and then adds client telemetry that is default-on. Recommended reading: no third-party SDK, first-party client telemetry only, default-on, disclosed, toggleable, never prayer content or identity. Confirm with Uriel.
- **C2 · Counter persistence.** Plan v3 task 4 lists "goal, persistence". Userflows and this file say session-only, no goal, no storage. Recommended reading: session-only wins, because it is the later ruling. Confirm with Uriel.

---

## Part 14 — The nine passes (review order)

Run these in order on each screen. Finish one pass across the whole screen before starting the next.

1. Spacing. Every value on the 4px scale. Equal things equal. Inside a group closer than between groups.
2. Colour. One ramp, three text roles, one accent. Check 4.5:1. Hairlines at 8 percent.
3. Icons. One set, one stroke, one column, text-role colour. No emoji.
4. Copy. Plain, specific, no hype, no greeting, no trailing period.
5. Type. Size and colour carry hierarchy. Sentence case. Tabular numbers.
6. Layout. One lead element, no dead band, one primary action.
7. Details. Nested radius, quiet meta, states, focus ring.
8. Visuals. Here no images exist. The visual is the text set well, and the counter.
9. Motion. One curve, one entrance, transform and opacity only.

Why this order: spacing first, because everything reads differently once the rhythm is right. Copy before type and layout, because length decides size and position. Visuals and motion last, because they must fit a screen that already works without them.

---

## Part 15 — Credit, and what does not transfer

**Method:** unslop, by Damir Sokolovsky (`heydamir/unslop`, commit `896748a`, CC BY 4.0). The five-line direction, the nine passes, the tell list, and the numeric thresholds in this file come from that repo. This file adapts them to a Flutter phone app.

**Does not transfer, with the reason:**

- **Scene hero and generated imagery.** The app is text-only (R1.1). No images, no exceptions.
- **Desktop layout constants.** Sidebar 240 to 280, content cap 1440 to 1600, hero 96 to 128 from the nav: none apply. Design the 390 wide column first.
- **Code effects (glyphs, halftone, dither).** The repo says they broke on weak laptops. They are invisible at 390 and costly on a 2GB phone. Dropped.
- **Display and mono partners.** The repo allows a display serif plus mono on top of the interface family. We hold at two families, bundled and subset, to protect startup time.
- **Scroll-triggered entrances.** Motion stays at the interaction layer (R11.13).
- **Story video and browser snapshot flows.** Authoring tools, not product.
- **RTL and CJK files.** English only in v1 (R1.8).
- **11px floor.** It is a web rule. Our floor is 12 (R10.9).

**What matters more on this audience:** the 4px rhythm, one accent at 4.5:1, hairlines over shadows, no animated layout properties, tabular numbers, sentence case, no emoji, one primary action, no dead band. These cost nothing, and they are what makes a small screen look deliberate.

---

*Anna reviews each screen against this file before the Priest sees a build.*
