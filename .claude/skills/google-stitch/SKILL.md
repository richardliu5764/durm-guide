---
name: google-stitch
description: >-
  Use Google Stitch (stitch.withgoogle.com) to generate high-quality UI/UX
  designs from natural-language prompts, sketches, or screenshots, then export
  clean HTML + Tailwind CSS or paste into Figma. Invoke this whenever the user
  asks to design, mock up, wireframe, prototype, or redesign anything visual —
  ESPECIALLY web design, but also app screens, landing pages, dashboards,
  marketing pages, UI components, design systems, or "make this look good."
  Use it to plan the design, write the optimal Stitch prompt, and turn the
  exported output into working front-end code in the current project.
---

# Google Stitch — AI UI/UX Design

Google Stitch is Google Labs' free AI design tool (powered by Gemini 2.5). It
turns text prompts, sketches, and screenshots into responsive, production-style
UIs and exports **clean HTML + Tailwind CSS** or a **paste-into-Figma** layout
with named layers and Auto Layout preserved. It lives at
**https://stitch.withgoogle.com** (sign in with a Google account — free, no
install, no waitlist).

Stitch has **no public API**, so this skill drives a *human-in-the-loop*
workflow: you craft the perfect Stitch prompt and plan, the user runs it in the
browser, and you turn the exported code into working front-end for their
project.

## When to use this skill

Trigger it for any design-shaped request, for example:

- "Design a landing page / homepage / hero section for …"
- "I need a UI / mockup / wireframe / prototype for …"
- "Design the dashboard / settings screen / onboarding flow for …"
- "Redesign this page" / "make this look modern" / "improve the UI"
- "Design a mobile app screen for …"
- "Build me a design system / component library look"

If the user just wants you to write CSS for an existing, well-specified layout,
you don't need Stitch — but offer it when the *visual design itself* is the
open question.

## Workflow

1. **Clarify the design brief** (only what's missing — don't over-ask):
   - Platform: **web** (default) or mobile app
   - Screen/page type and its primary goal
   - Brand/style direction: tone (minimal, playful, corporate, bold), color
     palette or brand colors, any reference sites
   - Key content/sections and primary call-to-action
2. **Write the Stitch prompt** using the template below. This is the highest-
   value part — a precise prompt is the difference between mediocre and great
   output. Hand the prompt to the user to paste into Stitch.
3. **Recommend the mode** (Standard vs Experimental — see below).
4. **Have the user iterate in Stitch**: refine via follow-up prompts, edit the
   theme/colors, generate next screens, link screens into a prototype.
5. **Export**:
   - **Code** → responsive HTML + Tailwind CSS (best for handing back to you to
     integrate).
   - **Figma** → paste the design in for further visual editing/collaboration.
6. **Integrate**: take the exported HTML/Tailwind and adapt it into the current
   project's framework, components, design tokens, and conventions — don't dump
   raw output, refactor it to match the codebase.

## Prompt template for Stitch

Give the user a filled-in version of this:

```
Design a [platform: web/mobile] [screen/page type] for [product & audience].

Goal: [the one thing the user should do on this screen].

Style: [aesthetic keywords], [color palette / brand colors], [font feel],
[light/dark], inspired by [reference sites if any].

Layout & sections (top to bottom):
- [section 1: content + purpose]
- [section 2: …]
- [primary CTA: label + placement]

Must include: [components — nav, hero, cards, form fields, footer, etc.].
Tone: [professional / friendly / energetic / luxury / etc.].
Make it responsive and accessible.
```

**Tips for stronger results**
- Be specific about hierarchy and the single primary action per screen.
- Name real content (headlines, labels) rather than "lorem ipsum" — Stitch
  designs around the meaning.
- Give 1–2 reference sites/styles; avoid a long list.
- Iterate in small steps ("make the hero full-bleed", "switch to a dark theme",
  "add a pricing comparison table") rather than rewriting the whole prompt.
- For a multi-screen flow, design one screen well, then ask Stitch to generate
  the logical next screens and link them into a prototype.

## Standard vs Experimental mode

- **Standard (Gemini 2.5 Flash)** — fast iteration, theme edits, quick layouts,
  Figma export. Default for most web work and rapid exploration.
- **Experimental (Gemini 2.5 Pro)** — higher-fidelity output and accepts
  **image input** (screenshots/sketches to match or redesign). Use when fidelity
  matters or you're working from a visual reference.

## Bringing the export into a project

When the user pastes back exported code:
- Refactor it into the project's stack (React/Vue/Svelte/plain HTML, CSS
  modules/Tailwind/etc.) and componentize repeated blocks.
- Map Stitch's inline Tailwind to the project's existing design tokens, spacing
  scale, and color variables instead of hard-coded values.
- Preserve responsive behavior and accessibility (alt text, labels, focus
  states, semantic tags) and fix anything the generator missed.
- Wire up real data, routing, and interactivity — Stitch produces static markup.

## Limitations / when not to use

- No API/automation — it's a browser tool; the user must run it.
- Output is a static visual starting point, not production code — always review
  and refactor.
- For tiny CSS tweaks or fully-specified layouts, just edit the code directly.
- Requires a Google account.

## Reference

- Tool: https://stitch.withgoogle.com
- Docs/Labs: https://labs.google
