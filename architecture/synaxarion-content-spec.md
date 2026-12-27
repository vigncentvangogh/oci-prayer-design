# Synaxarion Content Spec — Copyright-Free Modern English

**Owner:** Uriel (content/liturgics domain) · Anna (architecture)
**Status:** Draft for approval. No content authored yet.
**Date:** 2026-10-06

**Purpose:** Define how we build a **copyright-free modern-English Synaxarion**
(saint of the day) for the OCI Prayer App, and how the content is produced,
structured, and reviewed before it ships. This resolves the "Synaxarion —
copyright check pending" open item from `oca-prayer-app-plan-v3.md`.
**Sources:** the full copyright-status list for the Synaxarion (and the Psalter)
lives in `architecture/content-sources.md`.

---

## 1. Goal

A modern-English, legally clean daily synaxarion:

- **One main saint per day** (the day's primary commemoration), with a life.
- **A one-line list of the other commemorated saints** for that day.
- **English only.**
- **Fully owned by the project** — no copyrighted text moves into the app.

The synaxarion is **hosted content** (not bundled), pulled on demand and
cached per the v3 plan.

---

## 2. Source Strategy (copyright-clean)

Two public-domain bones, split by role:

| Role | Source | Status |
|---|---|---|
| **Calendar (structure)** — who is commemorated each day | **Orthodox House JSON calendar API** (`/api/calendar/gregorian/YYYY-MM-DD`), backed by Dimitri of Rostov's Lives | ✅ Confirmed, arbitrary-date |
| **Prose (substance)** — the lives | Orthodox House *Lives of the Saints* (public-domain full text of St. Dimitri of Rostov's Cheti-Minei) | ✅ PD |
| **Hymns (troparia/kontakia)** | **Ponomar** liturgical texts (free, no copyright restrictions, credit required) | ✅ Confirmed |
| **Cross-check / supplementary lives** | Alban Butler, *Lives of the Saints* (18th c., public domain) | ✅ PD |

**Deliberately excluded** (all copyrighted): OCA lives, GOARCH synaxarion,
Great Synaxaristes (Holy Apostles Convent), Makarios of Simonos Petra,
Prologue of Ohrid 2018.

**Structure source vs. substance source:** the calendar tells us *which*
saints fall on a day; the lives provide the *content*. We rework both into
clean modern English so every word in the app is ours.

> **Note:** the Daily Spiritual Briefing cronjob (Holy Trinity calendar) is a
> convenience index, not a content source. It is a compiled, curated work with
> its own licensing, so it informs structure only and is never copied.

---

## 3. How the Content Spec Is Built (the pipeline)

This is the explicit method. It is a **content-authoring pipeline**, not a
code task. Uriel owns the liturgics; Anna drafts from the public-domain
sources; Uriel reviews and corrects before anything ships.

### Step 1 — Define the schema (data model) for one day's entry

Every day resolves to a structured record the app can render:

```json
{
  "day_slug": "2026-09-01",
  "old_calendar": "August 19",
  "feast": "Feast of the Holy Martyr Andrew Stratelates",
  "main_saint": {
    "name": "Holy Martyr Andrew Stratelates",
    "life": "<modern English life text>"
  },
  "other_saints": [
    "Martyr Timothy of Gaza",
    "Venerable Theophanes the New"
  ],
  "source": "Synaxarion of Constantinople; Dimitri of Rostov",
  "copyright": "public-domain-derived, modernized"
}
```

### Step 2 — Harvest the calendar (structure)

Query the **Orthodox House JSON calendar API** for each day:
`https://orthodoxhouse.com/api/calendar/gregorian/YYYY-MM-DD`. It returns
structured JSON per day: `feasts`, `saints` (array), `titles`, `tone`,
`fast_level`, `readings` (full passages), `service_notes`, `summary_title`.
This yields, for each day: the feast, the main commemoration, and the list of
other saints.

**Coverage:** the API serves a rolling window — verified **2026-06-25 through
2027-11-30** (HTTP 200; dates outside return 404 "no data for this day").
That window covers a full liturgical year, so we harvest September 2026
through August 2027. A `julian` variant (`/api/calendar/julian/YYYY-MM-DD`)
is also available for old-calendar alignment.

### Step 3 — Source the prose (substance)

For each day's main saint, pull the life from the Orthodox House public-domain
*Lives of the Saints* full text (Dimitri of Rostov's Cheti-Minei); Butler as
cross-check for shared Western saints.

### Step 4 — Draft modern English

Rewrite the source life into clean, readable modern English. This is the
authoring step. Each entry is condensed to a devotional length (the depth the
source supports — fuller for major saints, brief for minor ones).

### Step 5 — Review (Uriel)

Uriel reviews each entry as the domain expert on liturgics and hagiography:
voice, doctrinal accuracy, feast naming, and the saint list. His corrections
are the acceptance gate.

### Step 6 — Structure the output

Approved entries are formatted as a content bundle (JSON) that Supabase
serves to the app, versioned via the `content_ver` mechanism in the v3 plan.
Troparia/kontakia pulled from Ponomar carry an attribution credit line in the
content metadata.

### Step 7 — Pilot, then scale

**Do not boil the ocean.** Author one month first (September) to lock the
voice and format, get Uriel's corrections, then scale the remaining months.

---

## 4. Schema / Data Model

See `code/database/schema.sql` for the app schema. The synaxarion content
adds a hosted table:

```
synaxarion (day_slug PK, old_calendar, feast, main_saint_name,
            main_saint_life, other_saints JSON, source, copyright, content_ver)
```

---

## 5. Acceptance Criteria

- [ ] Every day has one main saint + a one-line list of the rest.
- [ ] All prose is modern English, derived only from public-domain sources.
- [ ] No copyrighted synaxarion text (OCA/GOARCH/Makarios/Prologue) appears.
- [ ] Uriel has reviewed and approved the pilot month.
- [ ] Output is structured JSON, versioned, servable by Supabase.

---

## 6. Open Items

- **Troparia/kontakia** (liturgical hymn texts) have a separate licensing
  history from the lives. Whether to include them in the app is a separate
  decision and source check.
- Confirm the **Old Calendar (Moscow Patriarchate)** alignment for the
  day-slug mapping against the app's calendar.

---

## 7. Next Action

On approval: author the **September pilot** (Step 4–5), present sample
entries to Uriel for voice review, then scale.