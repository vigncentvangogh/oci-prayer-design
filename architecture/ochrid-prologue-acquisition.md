# Ochrid.com Prologue — Acquisition & Extraction Spec

**Owner:** Uriel (content/liturgics, contact) · Anna (architecture)
**Status:** Draft for approval. Email request sent; extraction is the fallback.
**Date:** 2026-10-06
**Related:** `architecture/synaxarion-content-spec.md` (schema + pipeline),
`architecture/content-sources.md` (copyright-status list).

**Purpose:** Acquire the **Prologue from Ochrid** (St. Nikolai Velimirović,
faithful uncensored English translation by Rdr. Marcian Sakarya) as the daily
synaxarion content for the OCI Prayer App. Preferred path: Rdr. Marcian sends
the data repository by email. Fallback: extract from ochrid.com.

---

## 1. Why this source

- **A complete modern synaxarion.** All 366 days, each with Lives of the
  Saints, Hymn of Praise, Reflection, Contemplation, and Homily. Plus daily
  scripture readings, fasting info, and a calendar engine.
- **Legally usable.** Licensed **CC BY-SA 4.0** by Rdr. Marcian Sakarya and
  OCHRID.COM. Free to use, copy, and share with attribution.
- **Not the copyrighted 2018 edition.** This is a new, faithful, uncensored
  translation made directly from the Serbian original.

> **Licensing implication (decide consciously):** CC BY-SA 4.0 is **share-alike**,
> not "we own every word." Any derivative we ship must also be CC BY-SA 4.0 and
> credit Rdr. Marcian + OCHRID.COM. This differs from the original plan's
> "fully owned by the project" goal (`synaxarion-content-spec.md` §1). The
> outcome is still strong; the licensing story changes from "fully ours" to
> "ours under share-alike with attribution." This is a decision for Uriel.

---

## 2. Acquisition — Preferred: Email from Rdr. Marcian

Already requested. If he sends a data repository (source files, JSON, or a
content dump), that is the ideal outcome:

- **No scraping, no parsing.** Clean structured content.
- **Best fidelity.** The source files, not rendered HTML.
- **Fastest to integrate.** Directly maps to the synaxarion schema.

**What to ask for (if the reply invites specifics):**
- Format preference: JSON, Markdown, or the app's source data files.
- License confirmation: CC BY-SA 4.0, attribution line to use verbatim.
- Coverage: all 366 days, plus scripture readings + fasting + calendar data.
- Old/New calendar handling in the data.

---

## 3. Fallback: Extract from ochrid.com

Grounded in how the site actually serves content (verified 2026-10-06):

### 3.1 Harvest the URL list
The sitemap enumerates every day as `https://app.ochrid.com/prologue?day=MM-DD`.
Pull it once, extract the 366 `?day=` URLs. All confirmed HTTP 200.

### 3.2 Fetch each day
One request per day, save the HTML. All 366 reachable. Respect `robots.txt`
(allow all) and keep it polite with a small delay between requests.

### 3.3 Parse the HTML
The content is server-rendered HTML with a consistent section structure:
`Lives of the Saints` (numbered), `Hymn of Praise`, `Reflection`,
`Contemplation`, `Homily`. Strip tags and split on the headings to produce
structured per-day records. No JS-rendering wall; the JSON-LD blocks are site
metadata only, not content.

### 3.4 Normalize into the synaxarion schema
Map each day onto the schema from `synaxarion-content-spec.md` §3.1:

```json
{
  "day_slug": "2026-09-26",
  "old_calendar": "September 13",
  "feast": "<day's feast>",
  "main_saint": { "name": "...", "life": "<Lives section>" },
  "other_saints": [ "...", "..." ],
  "source": "Prologue from Ochrid (St. Nikolai Velimirović), Rdr. Marcian Sakarya trans.",
  "copyright": "CC BY-SA 4.0 (attribution + share-alike)"
}
```

The Prologue's Lives section maps to `main_saint.life`; the numbered list of
lives maps to `main_saint` + `other_saints`.

### 3.5 Attribution
Every record carries the CC BY-SA credit line for Rdr. Marcian and OCHRID.COM.
The app's content metadata reflects share-alike licensing.

### 3.6 Verify
- Spot-check parsed days against the live site.
- Confirm the Old/New calendar toggle matches the app's **Old Calendar
  (Moscow Patriarchate)** anchor. The day-parameter interpretation must be
  pinned down before bulk processing.

---

## 4. Calendar alignment (open item)

The site has an Old/New calendar toggle. The `?day=MM-DD` parameter's
interpretation (Julian vs. Gregorian) must be confirmed against the app's Old
Calendar anchor. Resolve during the pilot before bulk harvest.

---

## 5. Pipeline integration

This source feeds the same pipeline as `synaxarion-content-spec.md`:
**Schema → Harvest → Source → Draft → Review → Structure → Pilot-then-scale.**
The Ochrid Prologue provides both structure (which saints, which day) and
substance (the lives/homilies), so it can replace or supplement the Orthodox
House calendar + Dimitri of Rostov approach. Approved entries become a
versioned JSON content bundle served by Supabase via `content_ver`.

---

## 6. Acceptance Criteria

- [ ] Content acquired (email repository OR clean extraction).
- [ ] All 366 days present and parsed.
- [ ] Records normalized to the synaxarion schema.
- [ ] CC BY-SA 4.0 attribution present on every record.
- [ ] Old/New calendar alignment confirmed against the app's anchor.
- [ ] Uriel approves the pilot month.
- [ ] Output is structured JSON, versioned, servable by Supabase.

---

## 7. Open Items

- **Email reply from Rdr. Marcian** — determines whether we use the repository
  or the extraction fallback.
- **CC BY-SA share-alike decision** — Uriel confirms the licensing story
  (share-alike + attribution) is acceptable for the app.
- **Calendar parameter interpretation** — pin down `?day=MM-DD` semantics vs.
  the app's Old Calendar anchor.

---

## 8. Next Action

On approval: if the email arrives, integrate the repository. If not, run the
Section 3 extraction for a small pilot window (e.g. one week) to lock the
parser and calendar mapping, then scale to all 366 days.