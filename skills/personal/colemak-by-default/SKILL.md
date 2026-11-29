---
name: colemak-by-default
description: Use Mateo's actual terminal and editor bindings. Use when proposing Neovim, Vim, tmux or terminal dashboard shortcuts for his setup, or when translating layout-sensitive instructions.
disable-model-invocation: true
---

# Colemak by Default

I use Colemak. The keys for left, down, up and right are `h n e i` on my setup.

1. Read the active program's bindings before advising on a shortcut. Prefer the running configuration or the owning dotfiles. State whether a chord is typed in a dashboard, in the editor, or after a tmux prefix.
2. Preserve the familiar navigation and avoid keys the terminal or tmux intercepts. When changing bindings, check the same motion in the adjacent modes and across layers. A public tool still needs its own documented defaults.
3. Verify the chord in the actual program or give the command that inspects the binding. Call out any local override that matters.

**Example.** For lane navigation, read the dashboard keymap and describe the active next/previous bindings. For a tmux pane change, check the active prefix and key table independently.

## Failure modes

- Translating only movement keys while handing over other default Vim chords unexamined.
- Confusing a tmux prefix with a chord inside the dashboard.
- Copying a sample binding into live config before checking conflicts.

[Dotfiles](https://github.com/mateonunez/dotfiles) · [Pitwall](https://github.com/mateonunez/pitwall).
