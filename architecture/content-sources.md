# OCI Prayer App — Content Sources (copyright status)

> **Purpose:** The single source-of-truth list of every content source the app draws on, with its
> copyright status. Covers the **Synaxarion** and the **Psalter** (Septuagint). Re-verify any license
> before relying on it; Uriel reviews copyrights himself. Specs: `architecture/synaxarion-content-spec.md`,
> `architecture/psalter-content-spec.md`.

---

## Synaxarion (saint of the day)

| Role | Source | Status |
|---|---|---|
| **Calendar (structure)** — who is commemorated each day | **Synaxarion of Constantinople** (Delehaye, 1902); practical structure via **Orthodox House JSON calendar API** `https://orthodoxhouse.com/api/calendar/gregorian/YYYY-MM-DD` (`julian` variant for old-calendar) | ✅ PD (pre-1931 US publication; PD tags on archive.org / Wikimedia) |
| **Prose (substance)** — the lives | **St. Dimitri of Rostov, *Lives of the Saints*** (1684–1705) — Orthodox House English full-text | ✅ PD (17th–18th c. author) |
| **Cross-check** — shared Western saints | **Alban Butler, *Lives of the Saints*** (18th c.) | ✅ PD |
| **Hymns** — troparia/kontakia | **Ponomar Project** (ponomar.net) | ✅ Free license, credit required |

**Deliberately excluded (all copyrighted):** OCA lives (oca.org), GOARCH synaxarion, Great Synaxaristes
(Holy Apostles Convent), Makarios of Simonos Petra (Sebastian Press), Prologue of Ohrid 2018.

---

## Psalter (Septuagint)

| Role | Source | Status |
|---|---|---|
| **Primary text** | **Sir Lancelot Brenton, *The Septuagint with Apocrypha*** (1851) — Psalms from the LXX | ✅ **Public Domain** (1851; archive.org PD Mark 1.0). Mirrors: [archive.org](https://archive.org/details/septuagint-with-apocrypha.-greek-and-english-1851), [ebible.org](https://ebible.org/eng-Brenton/PSA.htm), [Wikisource](https://en.wikisource.org/wiki/Septuagint_(Brenton_1879)/Psalms) |
| **Alternative / poetic** | **Coverdale Psalter for Orthodox Worship** (ponomar.net/files/Coverdale.pdf) | ✅ **Public Domain** — explicitly released to the public domain (CC0 / public-domain dedication) |
| **Kathisma divisions (1–20)** | Standard Orthodox division of the Psalter | Structural metadata we add ourselves (not substantive text); not present in Brenton |

**Why Septuagint:** the Orthodox Church is committed to the Septuagint (the Old Testament of the
Apostles and the Church's first millennium). Brenton gives LXX numbering (Ps 9/10 combined, etc.),
which matches the Orthodox Psalter. Do **not** use Masoretic/KJV numbering.

**Excluded / verify before use:**
- **Fr. Lazarus Moore, *The Septuagint Psalms in English*** (1966/1971) — 20th c. translation, likely copyrighted; verify.
- ***The Psalter According to the Seventy*** (Holy Transfiguration Monastery, Boston, 1974) — **copyrighted**, never copy.
- **KJV-Septuagint Psalter** (ponomar.net/files/kjvsept.pdf) — modern composition, arranged in kathismata, but copyright status not stated; verify before relying.

---

## Convenience index (structure reference ONLY, never copy)

| Source | Role | Why not a content source |
|---|---|---|
| Daily Spiritual Briefing cron / Holy Trinity calendar (holytrinityorthodox.com) | Day's commemoration list, tone, fast status | A curated, compiled work with its own licensing; use to know WHICH saints fall on a day, never as prose |

---

## Notes

- **Structure vs substance** (synaxarion): the calendar tells you *which* saints fall on a day; the
  lives provide the *content*. Pull each from its own clean source; do not lift a curated work wholesale.
- **Psalter numbering:** use LXX numbering throughout. Brenton is the cleanest primary; Coverdale is a
  PD alternative if the voice is preferred.
- **Attribution:** Ponomar requires a credit line in content metadata. Keep it.
- **Final prose is authored, not scraped.** Reading a public-domain source and redrafting into clean
  modern English is the step that makes the words the project's own.