---
name: motion-with-purpose
description: Choose and verify motion that helps explain a product or its state. Use when adding animation, scroll storytelling, 3D product reveals, transitions or motion fallbacks.
---

# Motion with Purpose

I use motion to show relationships, progress or a change the user should understand.

1. Decide what motion communicates. Pick the smallest medium: a native or CSS transition for feedback, a short recording for a fixed sequence, or interactive 3D when the viewer needs to control the view or follow stages.
2. Start with readable still states and the actual content. Make scroll-linked motion reversible. Keep controls and information available independently of the canvas. Give loading, reduced motion and unsupported renderers a useful still or text path.
3. Reuse assets and reserve layout space. Load expensive assets near use, idle when the scene stops changing and measure an actual device for smoothness and performance. Preserve platform navigation with touch and keyboard.
4. Test first render, change of direction, resize, reduced motion and the fallback. Exercise the final path on the intended device or report the remaining check.

**Example.** To show what fits inside a product, use a poster first, then a scene with closed, open, detail and overview states. Keep the contents and chapter controls usable as normal web content.

## Failure modes

- Running continuous animation after its information is already visible.
- Putting essential text or actions inside an inaccessible canvas.
- Using an emulated narrow viewport to certify physical-device smoothness.
