# Design Research — REA (Reverse Engineer Anything)

> **Purpose:** How we study other apps for design inspiration and adapt their patterns to the OCI
> Prayer App. Uriel's standing interest: find an app with a satisfying gesture (especially a tap or
> counting motion) and study it for the Jesus Prayer counter.
> **Tool:** [REA (morluto/rea)](https://github.com/morluto/rea) — an MCP server that inspects apps
> without their source (websites, JavaScript/Electron apps, native binaries) and returns the evidence
> an agent uses to rebuild a feature.

## What REA does

- Lets the coding agent look inside other apps and understand **how** a feature works, down to the
  code, then build a version for our project.
- Analysis runs **locally** (fits the app's privacy-first stance).
- Targets: websites (browser analysis, needs Chrome-family browser), JavaScript/Electron apps,
  native binaries (Hopper/Ghidra/IDA), .NET assemblies, and more.

## Install (Windows, git bash)

```
npx rea-agents setup
```

Requires Node 22+. OpenCode is not in the setup agent list, so register the MCP server manually per
`docs/installation.md` (provider configuration / manual MCP registration).

## Mobile apps — the workaround

REA has **no dedicated mobile target**, and our stack is now **Flutter**, which compiles to native
ARM binaries. That makes REA the **least friendly** path for studying mobile apps:

- **Flutter apps** (our stack): no JS bundle to extract. Native binary analysis on the `.so`/ARM
  libs applies but is the least productive for design work.
- **Native Android (Kotlin/Java):** decompile for source, or native binary analysis on the `.so` libs.
- **React Native apps:** unzip the APK, the JS bundle lives at `assets/index.android.bundle`.
  Extract it and run REA's JavaScript analysis — still the most design-revealing mobile target, but
  no longer our stack.

**Practical consequence:** for design inspiration on the Jesus Prayer counter, prefer studying the
**gesture/feel** (screen recording) over REA's code-level analysis, since our Flutter target is the
hardest for REA to crack. See the animation caveat below.

## Animations — the honest caveat

- If the app is React Native and uses Animated/Reanimated, the animation logic (durations, easing
  curves, spring physics) is in the JS bundle, so REA can surface it and the agent can rebuild it
  with our twist. For **Flutter** apps (our stack), the animation code is compiled to native ARM, so
  REA cannot surface it — rely on screen recording for the feel instead.
- REA recovers **code, not feel**. An animation's charm is in the hand-tuned numbers and timing.
- **Best combo:** a screen recording (captures motion/feel) + REA over the bundle (captures the
  implementation). Give both to the agent, then reinterpret against the OCI design direction
  (warm minimalism, gold accent, reverent, no gaudy motion).

## Do not

- Copy assets, icons, or text wholesale. REA gives structure and behavior, not license to lift.
- Treat REA as the source of the "take." The OCI specs (design-direction, design-checklist,
  userflows) remain the source of truth for how it should feel.

## Next step (when build phase starts)

If Uriel finds an app with a satisfying tap or counting gesture, record it and study it together for
the **Jesus Prayer counter** animation (the prayer-rope feel).