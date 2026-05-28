# Acknowledgements Page Redesign Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Redesign `help/en/Acknowledgements.shtml` to match the JMRI homepage's visual theme — Tailwind CDN, purple/gold palette, hero banner, sticky A–Z pill nav, and two-column contributor rows.

**Architecture:** Single-file HTML rewrite in the JMRI/JMRI repo (not jmri-website). Add Tailwind CDN to `<head>`, replace the intro section with a gradient hero + sticky pill nav, convert the `<ul>` contributor list into two-column `<div>`-based rows with bold letter dividers. All SSI includes (Header, Sidebar, Footer) stay untouched.

**Tech Stack:** HTML, Tailwind CDN (`https://cdn.tailwindcss.com`), minimal inline `<style>` block, Apache SSI

---

### Task 1: Add Tailwind CDN and custom styles to `<head>`

**Files:**
- Modify: `JMRI/.claude/worktrees/site-facelift/help/en/Acknowledgements.shtml` lines 1–10

- [ ] **Step 1: Replace the `<head>` block**

Replace lines 1–10 (everything through `</head>`) with:

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta name="generator" content="HTML Tidy for HTML5 for Apple macOS version 5.8.0">
  <title>JMRI: Acknowledgements</title>
  <meta name="author" content="Bob Jacobsen">
  <meta name="keywords" content="java model railroad JMRI decoderpro panelpro names people credits">
  <!--#include virtual="/help/en/parts/Style.shtml" -->
  <script src="https://cdn.tailwindcss.com"></script>
  <style>
    .contrib-row {
      display: grid;
      grid-template-columns: 160px 1fr;
      gap: 0;
      border-bottom: 1px solid #f1f5f9;
      padding: 9px 0;
      align-items: baseline;
    }
    .contrib-row:last-child { border-bottom: none; }
    .contrib-name {
      font-weight: 700;
      color: #554FA0;
      font-size: 0.85rem;
      padding-right: 16px;
      line-height: 1.5;
    }
    .contrib-gh {
      display: block;
      font-size: 0.7rem;
      color: #778899;
      font-weight: 400;
      text-decoration: none;
    }
    .contrib-gh:hover { text-decoration: underline; }
    .contrib-desc {
      font-size: 0.82rem;
      color: #374151;
      line-height: 1.65;
    }
    .contrib-desc a { color: #554FA0; }
    .letter-head {
      font-size: 1.4rem;
      font-weight: 800;
      color: #554FA0;
      padding: 20px 0 8px 0;
      border-bottom: 2px solid #e2e8f0;
      margin-bottom: 2px;
    }
    .pill-nav-bar {
      position: sticky;
      top: -20px; /* counteracts #mainContent's 20px top padding so nav sticks at viewport edge */
      background: white;
      border-bottom: 1px solid #e2e8f0;
      box-shadow: 0 2px 6px rgba(0,0,0,.06);
      display: flex;
      gap: 3px;
      flex-wrap: wrap;
      z-index: 10;
      margin: 0 -30px 12px -10px; /* bleed to #mainContent edges, counteracting its padding */
      padding: 8px 30px 8px 10px;
    }
    .pill {
      display: inline-block;
      padding: 3px 10px;
      border-radius: 9999px;
      font-size: 0.7rem;
      font-weight: 600;
      text-decoration: none;
      background: #f1f0fa;
      color: #554FA0;
    }
    .pill:hover, .pill.active { background: #554FA0; color: white; }
  </style>
</head>
```

- [ ] **Step 2: Commit**

```bash
cd /Users/spitfire/Projects/JMRI/.claude/worktrees/site-facelift
git add help/en/Acknowledgements.shtml
git commit -m "Add Tailwind CDN and custom styles to Acknowledgements head"
```

---

### Task 2: Replace intro section with hero banner + sticky pill nav

**Files:**
- Modify: `JMRI/.claude/worktrees/site-facelift/help/en/Acknowledgements.shtml` lines 18–37

- [ ] **Step 1: Replace heading, intro paragraphs, alphabet link paragraph, and `<ul>` opening tag**

Replace lines 18–37 (from `<h2>Acknowledgements...` through `<ul>`) with:

```html
      <!-- Hero -->
      <div class="bg-gradient-to-br from-[#554FA0] to-[#3c3880] rounded-xl p-6 mb-0 -mt-5 -mx-2">
        <h1 class="!text-xl !font-bold !text-white !m-0 !p-0 !border-0 !leading-snug">Acknowledgements</h1>
        <p class="!text-purple-200 text-xs !mt-2 !mb-0 leading-relaxed">
          A record of everyone who's given their time to JMRI — code, testing, documentation,
          translations, and more. Listed alphabetically. Every name here deserves our thanks.
        </p>
        <div class="flex gap-2 mt-3 flex-wrap">
          <a href="https://www.jmri.org/Copyright.html"
             class="bg-white/15 border border-white/30 !text-white text-xs px-3 py-1 rounded-lg !no-underline !font-medium">Copyright &amp; licensing &rarr;</a>
          <a href="https://www.jmri.org/donations.shtml"
             class="bg-[#FFD700] !text-[#3c3880] text-xs px-3 py-1 rounded-lg !no-underline !font-bold">Make a donation</a>
        </div>
      </div>

      <!-- Sticky A–Z pill nav -->
      <div class="pill-nav-bar">
        <a class="pill" href="#A">A</a><a class="pill" href="#B">B</a><a class="pill" href="#C">C</a><a class="pill" href="#D">D</a><a class="pill" href="#E">E</a><a class="pill" href="#F">F</a><a class="pill" href="#G">G</a><a class="pill" href="#H">H</a><a class="pill" href="#I">I</a><a class="pill" href="#J">J</a><a class="pill" href="#K">K</a><a class="pill" href="#L">L</a><a class="pill" href="#M">M</a><a class="pill" href="#N">N</a><a class="pill" href="#O">O</a><a class="pill" href="#P">P</a><a class="pill" href="#Q">Q</a><a class="pill" href="#R">R</a><a class="pill" href="#S">S</a><a class="pill" href="#T">T</a><a class="pill" href="#U">U</a><a class="pill" href="#V">V</a><a class="pill" href="#W">W</a><a class="pill" href="#X">X</a><a class="pill" href="#Y">Y</a><a class="pill" href="#Z">Z</a>
      </div>
```

- [ ] **Step 2: Commit**

```bash
git add help/en/Acknowledgements.shtml
git commit -m "Add hero banner and sticky pill nav to Acknowledgements"
```

---

### Task 3: Convert the contributor `<ul>` to two-column rows

**Files:**
- Modify: `JMRI/.claude/worktrees/site-facelift/help/en/Acknowledgements.shtml` — the entire former `<ul>` block (was lines 37–1236)

The `<ul>` opening is already gone from Task 2. Remove the closing `</ul>` (now near the bottom of the contributor block). Convert every `<li>` to the patterns below.

**Transformation patterns — apply to every entry:**

**Pattern 1 — Standard entry, no GitHub link:**
```html
<!-- BEFORE -->
<li>Phil Abernathy, <!-- Paelgin -->
 who updated the AnyRail export-import documentation.</li>

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name">Phil Abernathy</div>
  <div class="contrib-desc">Updated the AnyRail export-import documentation.</div>
</div>
```
Rules:
- Drop the `, who ` (or `, whose `, ` provided `, etc.) prefix from the description — capitalize the first word
- Drop HTML comments (`<!-- Paelgin -->`) — GitHub handles no longer need to be visible

**Pattern 2 — Entry with GitHub link wrapping the name:**
```html
<!-- BEFORE -->
<li><a href="https://github.com/JMRI/JMRI/pulls?q=author%3Apabender+">Paul Bender</a>,
who wrote the XpressNet throttle code, maintains the XpressNet
implementation...</li>

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name">
    Paul Bender
    <a class="contrib-gh" href="https://github.com/JMRI/JMRI/pulls?q=author%3Apabender+">GitHub &rarr;</a>
  </div>
  <div class="contrib-desc">Wrote the XpressNet throttle code, maintains the XpressNet implementation...</div>
</div>
```
Rules:
- Move the `href` to a `.contrib-gh` sub-link; the visible text is always "GitHub &rarr;"
- Strip `, who ` prefix from description; capitalize first word

**Pattern 3 — Letter anchor `<li>`:**
```html
<!-- BEFORE -->
<li style="list-style: none">
  <a id="A"></a>
</li>

<!-- AFTER -->
<div class="letter-head" id="A">A</div>
```

**Pattern 4 — Inline anchor at end of an entry (signals next letter):**
```html
<!-- BEFORE -->
<li>Ron W. Auld, whose llnmon program formed the basis for the LocoNet monitoring <a id="B"></a>
</li>

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name">Ron W. Auld</div>
  <div class="contrib-desc">Whose llnmon program formed the basis for the LocoNet monitoring.</div>
</div>
<div class="letter-head" id="B">B</div>
```
Rules:
- Extract `<a id="X">` → becomes the `.letter-head` divider placed after the current entry

**Pattern 5 — Unclosed `<li>` (no closing tag before next `<li>`):**
```html
<!-- BEFORE -->
<li>Darrin Calcutt, 
who provided the sample script for LIFX light access.
        
<li><a href="https://github.com/JMRI/JMRI/pulls?q=author%3AKenC57+">Ken Cameron</a>, <!-- KenC57 -->
who wrote the NCE fast clock support...</li>

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name">Darrin Calcutt</div>
  <div class="contrib-desc">Provided the sample script for LIFX light access.</div>
</div>
<div class="contrib-row">
  <div class="contrib-name">
    Ken Cameron
    <a class="contrib-gh" href="https://github.com/JMRI/JMRI/pulls?q=author%3AKenC57+">GitHub &rarr;</a>
  </div>
  <div class="contrib-desc">Wrote the NCE fast clock support...</div>
</div>
```

**Pattern 6 — Entry with description links (preserve them):**
```html
<!-- BEFORE -->
<li>Dan Boudreau, who created the <a href="package/jmri/jmrit/operations/Operations.shtml">operations</a> section...</li>

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name">Dan Boudreau</div>
  <div class="contrib-desc">Created the <a href="package/jmri/jmrit/operations/Operations.shtml">operations</a> section of the code...</div>
</div>
```

**Pattern 7 — Entry for an organization (not a person):**
```html
<!-- BEFORE -->
<li>The good people at <a href="https://sourceforge.net/">SourceForge</a> who provided the
original site hosting, download servers and computing resources for JMRI development
</li>

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name"><a href="https://sourceforge.net/" class="!text-[#554FA0]">SourceForge</a></div>
  <div class="contrib-desc">Provided original site hosting, download servers, and computing resources for JMRI development.</div>
</div>
```

**Pattern 8 — Entry that is just a name (no description):**
```html
<!-- BEFORE -->
<li>Ulrich Gerlach</li> <!-- uli-2016 -->
who improved multiple decoder definitions.

<!-- AFTER -->
<div class="contrib-row">
  <div class="contrib-name">Ulrich Gerlach</div>
  <div class="contrib-desc">Improved multiple decoder definitions.</div>
</div>
```
Note: The text following the `</li>` in this case is orphaned content — it belongs to Ulrich's entry. Move it into `.contrib-desc`.

- [ ] **Step 1: Remove the `</ul>` closing tag**

Find and delete the line:
```html
      </ul>
```
(near the bottom of the contributor block, just before the Visualizations `<h2>`)

- [ ] **Step 2: Convert all contributor entries A through Z**

Work top to bottom. Apply the matching pattern to every `<li>`. Scan for `<!-- ` comments and drop them. Scan for unclosed `<li>` tags (a `<li>` that is followed by another `<li>` without an intervening `</li>`).

- [ ] **Step 3: Commit**

```bash
git add help/en/Acknowledgements.shtml
git commit -m "Convert contributor list to two-column rows"
```

---

### Task 4: Style the Visualizations section

**Files:**
- Modify: `JMRI/.claude/worktrees/site-facelift/help/en/Acknowledgements.shtml` — Visualizations block near bottom

- [ ] **Step 1: Wrap the Visualizations section and replace its `<h2>`**

Replace:
```html
      <h2>Visualizations of JMRI Development Activity</h2>
```
with:
```html
      <div style="margin-top: 40px; padding-top: 20px; border-top: 2px solid #e2e8f0;">
      <h2 class="!text-sm !font-semibold !text-[#554FA0] !m-0 !mb-3 !pb-2 !border-b !border-slate-200 !border-t-0 !border-l-0 !border-r-0">Visualizations of JMRI Development Activity</h2>
```

- [ ] **Step 2: Close the wrapper div before the Footer SSI include**

Replace:
```html
      <!--#include virtual="/help/en/parts/Footer.shtml" -->
```
with:
```html
      </div><!-- /visualizations -->
      <!--#include virtual="/help/en/parts/Footer.shtml" -->
```

- [ ] **Step 3: Commit**

```bash
git add help/en/Acknowledgements.shtml
git commit -m "Style Visualizations section to match homepage heading treatment"
```

---

### Task 5: Verify in Docker dev server

**Files:**
- Modify: `jmri-website/docker-compose.yml` (temporarily, restore after verification)

The Docker dev server mounts `../JMRI/help` from the main JMRI checkout. To see the worktree changes locally, temporarily point the mount to the worktree.

- [ ] **Step 1: Update the docker-compose.yml volume mount**

In `/Users/spitfire/Projects/jmri-website/docker-compose.yml`, change:
```yaml
      - ../JMRI/help:/usr/local/apache2/htdocs/help
```
to:
```yaml
      - ../JMRI/.claude/worktrees/site-facelift/help:/usr/local/apache2/htdocs/help
```

- [ ] **Step 2: Restart the dev server**

```bash
cd /Users/spitfire/Projects/jmri-website
docker-compose down && docker-compose up -d
```

Expected output ends with something like `Started jmri-website-web-1`.

- [ ] **Step 3: Open the page and verify**

Open: http://localhost:8080/help/en/Acknowledgements.shtml

Check each item:

| Element | Pass criteria |
|---|---|
| Hero banner | Purple gradient, white "Acknowledgements" title, two CTA buttons visible |
| Pill nav | Full A–Z row of purple pills, visible below the hero |
| Sticky behavior | Scroll down — pill nav holds at top of content area while entries scroll past |
| Contributor rows | Two columns: name (bold purple, 160px) left, description (dark gray) right |
| Letter dividers | Large bold purple letters with bottom border between sections |
| GitHub links | Affected entries show small gray "GitHub →" sub-link under the name |
| Links in descriptions | Existing `<a href>` links in descriptions still work and render in purple |
| Visualizations section | Appears with small purple section heading matching homepage `h2` style |
| Sidebar | Unchanged — A–Z links and full nav still present |
| Header / Footer | Unchanged — renders as on any other help page |

- [ ] **Step 4: Fix any issues found**

Make edits in `/Users/spitfire/Projects/JMRI/.claude/worktrees/site-facelift/help/en/Acknowledgements.shtml` and reload the browser. Common things to check:

- If sticky nav doesn't stick: adjust `top:` value in `.pill-nav-bar` (try `top: 0` if `-20px` overshoots)
- If two-column grid is too narrow on the left: change `160px` in `.contrib-row` to `180px`
- If hero bleeds outside the sidebar on narrow viewports: remove `-mx-2` from the hero div

- [ ] **Step 5: Restore docker-compose.yml**

```bash
cd /Users/spitfire/Projects/jmri-website
git checkout -- docker-compose.yml
```

- [ ] **Step 6: Commit any final adjustments**

```bash
cd /Users/spitfire/Projects/JMRI/.claude/worktrees/site-facelift
git add help/en/Acknowledgements.shtml
git commit -m "Adjust Acknowledgements layout after dev server review"
```

Skip this step if no changes were needed after verification.
