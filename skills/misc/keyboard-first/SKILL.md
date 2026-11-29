---
name: keyboard-first
description: Verify accessibility on a real web or native flow. Use when changing interactive controls, forms, navigation, overlays, async status, or when reviewing keyboard, focus, screen reader or reduced-motion behavior.
---

# Keyboard First

I want accessible behavior that holds up during use and respects the platform's own controls.

1. Reach and activate the primary path without a pointer. Verify logical focus order, visible focus, expected key commands and the ability to leave each region. When dismissing an overlay, return focus to its trigger or a sensible successor.
2. Prefer native semantics. Check names, roles, headings, input labels, error associations and status announcements. Ensure loading and failure can be understood without color alone. A meaningful control stays reachable on small screens and with larger text.
3. Preserve native focus behavior and system preferences. Exercise reduced motion and ensure the static or simpler path conveys the same information. Check contrast against the rendered background in the states people use.
4. Report the input methods and actual environments tested. Claim screen reader or hardware coverage only after testing it.

**Example.** Open a settings dialog using the keyboard, traverse the fields, trigger validation, close with Escape and verify return focus and the error announcement.

## Failure modes

- Removing the focus ring or forcing focus on a secondary action that steals the native default.
- Shipping clickable layout elements without name, role or keyboard handling.
- Treating an automated scan or screenshot as proof of assistive-technology behavior.
