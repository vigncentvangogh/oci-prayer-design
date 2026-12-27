# Agent-Native Plans — Design & Review Workflow

**Owner:** Uriel (review/approval) · Anna (architecture)
**Status:** Draft for approval. No setup run yet.
**Date:** 2026-10-06
**Related:** `architecture/design-direction.md` (aesthetic, pending approval),
`architecture/design-checklist.md` (scope), `architecture/userflows.md` (flows),
`code/phase1_scaffold.prompt` (existing OpenCode prompt flow).

**Purpose:** Use **Agent-Native Plans** as the design planning and review layer
for the OCI Prayer App. The coding agent (OpenCode) produces a visual plan
before writing code; Uriel reviews and approves it as the gate; the agent
builds from the approved plan. Replaces the standalone Agent-Native Design
prototype as the primary path.

---

## 1. Why Plans instead of Design

- **Plans is visual plan mode for coding agents.** It turns an implementation
  plan into a review surface with diagrams, wireframes, annotated code
  walkthroughs, file trees, and comments pinned to exact locations.
- **Two commands, one review surface:**
  - `/visual-plan` — builds the plan *before* the agent writes code.
  - `/visual-recap` — turns a change that already happened (PR, commit,
    branch, diff) into a visual code review.
- **Free and open source**, hosted or local-files mode. Matches the app's
  privacy-first stance.
- **Closer to the Paperclip model than Design was.** Design produces static
  HTML prototypes you then translate to Flutter. Plans collapses the review
  into the coding loop: the plan is the gate, and the agent that reviews is
  the agent that builds. No separate artifact to keep in sync.

> **Design remains an optional fallback** only if the design decisions need a
> high-fidelity clickable prototype. Plans gives wireframes and interactive
> mockups inside the review surface, which is enough for a review gate.

---

## 2. Install — OpenCode (Windows desktop)

The universal CLI route works for any MCP host, including OpenCode.

### 2.1 Prerequisites

- Node.js + npm on the Windows machine (the `npx` command needs it).
- OpenCode installed and logged in (per the established OpenCode Go workflow).
- A Chromium-family browser for the Plan review UI (Chrome/Edge/Brave).
  Safari is not recommended; the localhost bridge can hang on it.

### 2.2 Install the Plan skills + connector

Open a terminal (PowerShell or CMD) and run:

```
npx @agent-native/core@latest skills add visual-plan
```

This installs three skills (`/visual-plan`, `/visual-recap`, `/visualize-repo`),
registers the hosted Plan MCP connector at `https://plan.agent-native.com/mcp`,
and runs auth for the selected local client.

Useful flags:

- `--client all` (default) or a specific client — which local agents get the
  MCP config written.
- `--mode hosted` (default) | `local-files` | `self-hosted` — hosted sharing
  vs. all-local MDX files vs. your own Plan app.
- `--no-connect` — register without authenticating now; connect later with
  `npx @agent-native/core@latest connect https://plan.agent-native.com --client all`.

### 2.3 Authenticate the connector (if not done in install)

```
npx @agent-native/core@latest connect https://plan.agent-native.com --client all
```

This runs the OAuth handshake in the browser.

### 2.4 Restart OpenCode

Restart or reload OpenCode so the new skills and MCP tools load into the
session. Then run `/visual-plan`.

### 2.5 If auth fails later

Plan tools returning `needs auth`, `Unauthorized`, or `Session terminated`
means the connector token lapsed. Re-authenticate (no reinstall needed):

```
npx -y @agent-native/core@latest reconnect https://plan.agent-native.com --client all
```

Then start a new session so the tool registry reloads.

### 2.6 Local-files privacy mode (optional)

If you want plan content to never touch the Plan database:

```
npx @agent-native/core@latest skills add visual-plan --mode local-files
```

The skills write `plans/<slug>/plan.mdx` (plus `canvas.mdx`, `prototype.mdx`,
`.plan-state.json`) and preview via a localhost bridge:

```
npx @agent-native/core@latest plan local serve --dir plans/<slug> --kind plan --open
```

Validate before the browser handoff with `npx @agent-native/core@latest plan
local check --dir plans/<slug>`.

---

## 3. Workflow

### 3.1 Before code: `/visual-plan`

Before OpenCode writes any Flutter, ask it to `/visual-plan` the build. It
inspects the codebase and produces:

- **Wireframes** of the six screens: Home, Calendar day-view, Prayer book,
  Jesus Prayer counter, Prayer wall, Settings.
- **Architecture diagrams** — data flow, dependencies, failure paths.
- **Annotated code walkthroughs** + file tree showing where each piece lands.
- **Open Questions** form for unresolved decisions.

The plan draws on `design-checklist.md`, `design-direction.md`, and
`userflows.md` for scope and aesthetic.

### 3.2 Review (Uriel) — the approval gate

- Review the visual plan in the browser or VS Code.
- Comment on text or pin feedback to a specific wireframe / code location.
- Answer the Open Questions form; sending it back starts a revision turn.
- **Approval here is the gate.** The plan is the spec OpenCode builds from.

### 3.3 Build from the approved plan

OpenCode executes the approved plan to produce the Flutter build on Uriel's
machine (per the established division of labor — Anna writes the self-contained
`.prompt` spec, Uriel runs OpenCode).

### 3.4 After a PR: `/visual-recap`

A completed change becomes a visual walkthrough of what changed and why,
reviewed instead of a raw diff.

---

## 4. Paperclip integration (deferred)

Plans already ships an MCP connector (`plan.agent-native.com/mcp`), which is
the natural seam into the Paperclip org. Same deferral logic as before: run
the design review human-in-the-loop first, wire the connector into Paperclip
once the prototype is approved and we're in the OpenCode build loop.

---

## 5. Acceptance Criteria

- [ ] Plan skills + connector installed on OpenCode (Windows desktop).
- [ ] Connector authenticated; `/visual-plan` runs.
- [ ] Visual plan produced covering the six screens + architecture.
- [ ] Uriel reviews and approves the plan (the gate).
- [ ] OpenCode builds the Flutter app from the approved plan.
- [ ] `/visual-recap` used to review completed changes.

---

## 6. Open Items

- Confirm the design-direction approvals (warm minimalism, gold accent, serif,
  logo) before or during the plan pass.
- Verify the exact OpenCode client flag at install time (`--client` accepts
  `codex`, `claude-code`, `claude-code-cli`, `cowork`, `all`; OpenCode is an
  MCP host and uses the universal route).
- Decide hosted vs. local-files mode (privacy preference).

---

## 7. Next Action

On approval: run Section 2 install on Uriel's Windows machine, then generate
a `/visual-plan` for the Home screen as a voice check before planning the
other five screens.