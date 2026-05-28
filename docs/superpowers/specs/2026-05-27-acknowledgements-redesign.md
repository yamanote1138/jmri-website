# Acknowledgements Page Redesign

**Date:** 2026-05-27
**File:** `JMRI/help/en/Acknowledgements.shtml` (in the JMRI/JMRI code repo, not jmri-website)
**Branch:** `site-facelift` worktree at `JMRI/.claude/worktrees/site-facelift`

---

## Goal

Bring `Acknowledgements.shtml` in line with the homepage's visual theme: purple/gold palette, Tailwind CDN, rounded card aesthetics, and clean typography — while improving the page's readability and content structure.

---

## Design Decisions

### Layout
- **Two-column contributor rows**: name (+ optional GitHub link) on the left (~160px), full description on the right. Not a card grid — a styled two-column list. Descriptions are shown in full; no truncation.
- **Bold purple letter dividers** (`A`, `B`, `C`…) visually separate alphabetical sections.
- **Purple gradient hero banner** at the top of the content area, matching the homepage's `from-[#554FA0] to-[#3c3880]` gradient. Includes page title, one-line description, and two CTA buttons: "Copyright & licensing →" and "Make a donation" (gold, matching homepage).
- **Sticky A–Z pill nav bar** sits below the hero, sticks to the top of the content area on scroll. Active letter shown in solid purple; inactive letters in light purple (`#f1f0fa`).

### Navigation
- The **existing `AcknowledgementsSidebar.shtml`** is preserved as-is. Its A–Z links remain in the sidebar — they continue to work as anchor links.
- The **sticky pill nav** is a second, more prominent A–Z strip within the main content. Having both is fine; the sidebar serves at-a-glance navigation, the sticky bar serves scrolling users.

### Implementation
- **Tailwind CDN** added to the page `<head>`: `<script src="https://cdn.tailwindcss.com"></script>` — consistent with how `index.shtml` (homepage) is built.
- All Tailwind utility classes used inline on elements. No separate stylesheet.
- The page continues to use the existing SSI includes: `Style.shtml`, `Header.shtml`, `AcknowledgementsSidebar.shtml`, `Footer.shtml`.
- **Sticky pill nav caveat:** `default.css` sets `#mainContent` to `position: fixed; overflow: auto` — the scroll container is `#mainContent`, not `<body>`. CSS `position: sticky` is relative to the nearest scrolling ancestor, so the pill nav must be placed as a direct child of `#mainContent` (above the scrolling content wrapper) and styled with `position: sticky; top: 0` — this works correctly when the element is inside the scroll container. Verify in the Docker dev server before considering done.

### Content cleanup
The existing HTML has significant markup issues to fix during implementation:
- Many unclosed `<li>` tags (items that should be `</li>` are missing it)
- Inline HTML comments used as GitHub handle annotations (`<!-- username -->`) — keep these, they're harmless and informative
- A handful of contributors have GitHub profile search links (`<a href="https://github.com/JMRI/JMRI/pulls?q=author%3A...">Name</a>`) — surface these as a small "GitHub →" sub-link under the name in the left column
- Fix the `<li style="list-style: none"><a id="A"></a></li>` anchor pattern — replace with `<div id="A">` letter dividers

### GitHub links
Where a contributor entry already wraps the name in a GitHub pulls search link, that link moves to a small secondary line under the name: `<a class="contrib-gh" href="...">GitHub →</a>`. Entries without GitHub links show name only.

### Visualizations section
The "Visualizations of JMRI Development Activity" section at the bottom is preserved and restyled with the same section heading treatment as the homepage (`text-sm font-semibold text-[#554FA0]` with a bottom border).

---

## Color / Design Tokens

Matches the homepage exactly:

| Token | Value |
|---|---|
| Primary purple | `#554FA0` |
| Dark purple | `#3c3880` |
| Gold | `#FFD700` |
| Slate | `#778899` |
| Body text | `#374151` |
| Border | `#e2e8f0` |
| Light purple (pill bg) | `#f1f0fa` |

---

## Files Changed

| Repo | File | Change |
|---|---|---|
| JMRI/JMRI | `help/en/Acknowledgements.shtml` | Rewrite of page structure, head, and styling — all ~400 contributor entries preserved verbatim |

No other files are changed. `AcknowledgementsSidebar.shtml`, `Style.shtml`, `Header.shtml`, and `Footer.shtml` are untouched.

---

## Out of Scope

- No changes to other help pages
- No changes to `default.css`
- No categorization of contributors (e.g. by role/area)
- No "featured contributor" highlighting
- No filtering or search
