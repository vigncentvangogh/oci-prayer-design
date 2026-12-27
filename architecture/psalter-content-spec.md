# Psalter Content Spec — Copyright-Free Septuagint English

**Owner:** Uriel (content/liturgics domain) · Anna (architecture)
**Status:** Draft for approval. No content authored yet.
**Date:** 2026-10-06

**Purpose:** Define how we ship a **copyright-free English Psalter** for the OCI Prayer App — the full
Psalter in Septuagint (LXX) numbering, arranged in the twenty kathismata used in Orthodox worship —
and how the text is sourced, structured, and reviewed before it ships. This adds the Psalter to the
hosted content of `oca-prayer-app-plan-v3.md`. Sources live in `architecture/content-sources.md`.

---

## 1. Goal

A legally clean, complete English Psalter for the app:

- **All 150 psalms** in **Septuagint (LXX) numbering** (the Orthodox Psalter), not Masoretic/KJV.
- **Arranged in the 20 kathismata** (the weekly cycle read at Vespers and Matins).
- **English only.**
- **Fully owned by the project** — no copyrighted text moves into the app.

The Psalter is **hosted content** (not bundled), pulled on demand and cached per the v3 plan. It is a
full book reader, not a day-view item.

---

## 2. Source Strategy (copyright-clean)

| Role | Source | Status |
|---|---|---|
| **Primary text** | **Brenton, *The Septuagint with Apocrypha*** (1851) — LXX Psalms | ✅ Public Domain |
| **Alternative / poetic voice** | **Coverdale Psalter for Orthodox Worship** (ponomar.net) | ✅ Public Domain (CC0 dedication) |
| **Kathisma divisions (1–20)** | Standard Orthodox division | Structural metadata we add (not substantive text) |

**Deliberately excluded** (copyrighted or unverified): Fr. Lazarus Moore (1966), *The Psalter According
to the Seventy* (Holy Transfiguration Monastery, 1974), and the KJV-Septuagint Psalter (ponomar.net,
copyright status not stated). See `content-sources.md`.

> **Why Brenton first:** the Orthodox Church is committed to the Septuagint. Brenton (1851) is public
> domain, LXX-based, and matches Orthodox numbering. Coverdale is the PD fallback if its voice wins
> Uriel's review.

---

## 3. How the Content Spec Is Built (the pipeline)

A **content-authoring pipeline**, not a code task. Uriel owns the liturgics; Anna drafts from the
public-domain source; Uriel reviews and corrects before anything ships.

### Step 1 — Define the schema (data model) for one psalm

```json
{
  "psalm_no": 1,
  "kathisma": 1,
  "title": "Psalm 1",
  "body": "<modern English psalm text>",
  "source": "Brenton Septuagint (1851), public domain",
  "content_ver": 1
}
```

### Step 2 — Source the text

Pull the psalm text from Brenton's LXX (1851). Confirm each psalm matches the standard printed LXX
Psalter used by the Greek Orthodox Church (the Orthodox House calendar API already aligns to LXX
readings, so numbering stays consistent).

### Step 3 — Structure into kathismata

Divide the 150 psalms into the **twenty kathismata** using the standard Orthodox division. This is
structural metadata we add ourselves; it is not substantive text and carries no copyright.

### Step 4 — Draft clean presentation

Light-touch modernisation of punctuation/spelling for readability, preserving the LXX reading. No
re-translation from the Hebrew; the LXX text is the source of truth.

### Step 5 — Review (Uriel)

Uriel reviews each kathisma as the domain expert: numbering, voice, and verse/division accuracy. His
corrections are the acceptance gate.

### Step 6 — Structure the output

Approved kathismata become a JSON content bundle that Supabase serves to the app, versioned via the
`content_ver` mechanism in the v3 plan.

### Step 7 — Pilot, then scale

**Do not boil the ocean.** Author **one kathisma first** (Kathisma 1, Psalms 1–8) to lock the voice and
format, get Uriel's corrections, then scale the remaining nineteen.

---

## 4. Schema / Data Model

See `code/database/schema.sql` for the app schema. The Psalter adds a hosted table:

```
psalter (id, psalm_no UNIQUE, kathisma, title, body, source, content_ver)
```

---

## 5. Acceptance Criteria

- [ ] All 150 psalms present, LXX numbering, arranged in the 20 kathismata.
- [ ] Text derived only from public-domain sources (Brenton primary; Coverdale alternative).
- [ ] No copyrighted Psalter text appears (HTM 1974, Lazarus Moore, KJV-Sept unverified).
- [ ] Uriel has reviewed and approved the pilot kathisma.
- [ ] Output is structured JSON, versioned, servable by Supabase.

---

## 6. Open Items

- Confirm the **kathisma division mapping** (which psalms fall in each of the 20) against the standard
  Orthodox Psalter.
- Decide whether to include the **nine Odes** and **Psalm 151** (present in some Orthodox Psalters).
- Confirm **old-calendar alignment** for any day-hooked psalter reading against the app's calendar.

---

## 7. Next Action

On approval: author the **Kathisma 1 pilot** (Step 4–5), present sample psalms to Uriel for voice
review, then scale.