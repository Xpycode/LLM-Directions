# 196 — Bottom-anchored terminal history without flex overflow

**Tags:** CSS, Safari, WebKit, terminal, overflow, absolute positioning, animation, Playwright

**Extracted from:** PresentationLLMwork (2026-12-10)

## Problem

A presentation simulates a terminal by appending commands and revealing output lines.
The newest command must stay visible above the footer while older history leaves
through the top of the panel. In the user's Safari, navigation advanced but the
terminal retained old output at the top and clipped new output below the panel.

The original viewport used a column flexbox with `justify-content: flex-end` and
`overflow: hidden`. Setting its children to `flex: 0 0 auto` did not resolve the
reported problem. Chrome-only visual checks missed it. Do not treat this observation
as proof that all Safari versions have the same flexbox defect.

## Pattern

Separate the bounded clipping viewport from a natural-height output layer. Anchor
that layer to the viewport's bottom. As content grows, its top moves upward without
depending on flex overflow alignment or JavaScript scroll-position updates.

```html
<div id="terminal"><div id="terminal-output"></div></div>
<style>
  #terminal {
    position: relative;
    height: 70vh;
    overflow: hidden;
    background: #081336;
    color: white;
  }
  #terminal-output {
    position: absolute;
    left: 3vw;
    right: 3vw;
    bottom: 3vh;
    display: flow-root;
  }
  .command { margin-bottom: 1em; }
  .command:last-child { margin-bottom: 0; }
  .line { white-space: pre; min-height: 1.5em; }
  .line.hidden { display: none; }
</style>
<script>
  const output = document.getElementById('terminal-output');
  // Append, clear, and query history on output, not on the outer viewport.
  function appendCommand(command) { output.appendChild(command); }
</script>
```

Keep the outer viewport's height constrained. Leave the inner layer's height and
top unset; `display: flow-root` contains child margins. Apply panel backgrounds,
fades and clipping to the viewport, and append/remove operations to the inner
layer. Keep a bounded history for DOM size independently of its visual placement.

This is a live presentation tail, not a scrollback reader: older content is
deliberately clipped. A current command taller than the viewport still needs a
separate policy (shorter content, scrolling, or smaller type). Horizontal wrapping
is also a separate choice.

## Verification

- Exercise actual forward/back keyboard navigation and animated line reveals, not
  only direct calls that render a completed step.
- At overflow-heavy steps, compare the newest prompt's bounding rectangle with
  the viewport's: its top and bottom must remain inside the panel.
- Repeat at narrow and short window sizes, including the reported dimensions.
- Check the affected browser, or its engine with a clearly stated limitation;
  Chromium success alone does not establish Safari acceptance.

In the source project, headless WebKit passed the 18 main steps and backward
navigation at 1920×969, 1200×900 and 1440×720. Delays were shortened for those
checks; they were not a timed rehearsal. Atlas Chrome supplied visual evidence,
and the user confirmed the replacement worked in Safari on December 10, 2026.

## Working source

- `~/ProgrammingProjects/4-Other/PresentationLLMwork/terminal/index.html`
  — `#term`, `#term-output`, and the rendering target.
- `~/ProgrammingProjects/4-Other/PresentationLLMwork/terminal/dw-theme.css`
  — viewport insets and output margins.
- `~/ProgrammingProjects/4-Other/PresentationLLMwork/docs/sessions/2026-12-10.md`
  — failed first fix, validation scope and user acceptance.
