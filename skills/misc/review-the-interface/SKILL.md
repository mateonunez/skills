---
name: review-the-interface
description: Build or review product UI against its primary task and existing design language. Use when refining a screen, checking a redesign, judging a render, or reviewing UX or visual polish.
---

# Review the Interface

I want the screen to feel like it belongs to the product and make the next action obvious.

1. Walk the current task. Read nearby screens, components, tokens and approved references. Identify the one decision a reference can settle. Inspect that reference when useful and reuse the product's visual vocabulary and native behavior.
2. Establish a visible hierarchy with placement, type, spacing and real copy. Give each panel or control a reason to exist. Keep status proportionate to the work. A routine action can use a quiet inline status, with an interrupting surface reserved for a decision that needs it.
3. Render the real implementation at the affected size and representative sizes or devices. Compare an approved target at matching dimensions after assets load. Do the primary task and one recovery path with the relevant input. Exercise the meaningful loading, empty, error and permission states.
4. Report the screen, environment, state and observation. Fix the highest-impact problems within scope and rerun the affected path. Use the platform's conventions for focus, motion and navigation.

**Example.** An existing product shows progress inline. Keep the main screen visible, verify the progress indicator at a narrow width and test the retry action with a keyboard.

## Failure modes

- Smuggling a redesign into visual polish.
- Judging a screen from source or a still image when the task requires interaction.
- Adding cards, badges, effects or prominent copy that compete with the user's action.

Inspired by [UI Taste](https://www.skills.sh/site/uizze.sh/ui-taste) and [Uizze's rendered UI checklist](https://uizze.com/coding-agent-ui-checklist).
