# Parallel Visual Mocks & Motion Prototypes

Reference for `layout-lab` **Parallel Mocks** when multi-model delegation is available and the user wants divergent HTML mocks or motion prototypes for a high-impact surface (hero, dashboard centerpiece, share card, modal/sheet, or landing section).

For multi-screen parallel code implementation on disjoint files, use your orchestration/fan-out workflow (`dispatch` or worktree delegation) rather than this exploration reference.

## 1. Parallel 2-Direction Mocks (Mock-to-Code)

Spawn 2 parallel read-only-on-repo design subagents (using the strongest enabled visual design model at `medium` effort unless raised) writing strictly to distinct scratch paths (`<scratch>/mock-a.html`, `<scratch>/mock-b.html`).

Include in every self-contained brief (children inherit no chat history):
- **Context & goal:** product summary, concrete UI flaws to fix, and a genuinely distinct creative angle for Direction A vs. Direction B.
- **Read-only files:** exact absolute paths to current component, data types, `DESIGN.md` / `REJECTED.md`, theme tokens, and benchmark references.
- **Output boundary:** write ONLY to `<scratch>/mock-[a|b].html` using realistic sample data matching real types; never edit app source files and never spawn subagents.
- **Craft rules:** zero AI slop (no card-in-card, pulsing pills, ALL-CAPS wide-tracked eyebrows, icon-box strips, visible image bounding boxes, or default purple/rainbow gradients), one unmistakable focal point, clean Light/Dark parity, `tabular-nums`, and no clipped descenders or truncated primary labels.
- **Return:** scratch path, 3-bullet rationale, and porting notes (responsive, edge-case, or export caveats).

### Port & harden (Coordinator)
1. Inspect both mocks visually and pick the strongest direction (or combine the best parts; note any strong rejected idea worth reusing elsewhere).
2. Port cleanly into production code using `refine-ui` rather than blindly copy-pasting mock hacks:
   - Fix real-data accuracy and worst-case stress cases (long names, unbreakable emails, `0`/`1`/`1,000+`, missing fields, `360px` & `200%` zoom).
   - Ensure deterministic PNG/image export if the view supports export (no mid-animation capture, embedded fonts/avatars).
   - Respect `prefers-reduced-motion`, keyboard navigation, and full Light/Dark contrast.

## 2. Focused Motion Prototype & Raster Variants Add-on

When adding standout motion or consistent artwork variants to an approved surface:
- **Motion prototype:** Dispatch 1 design subagent to propose **at most 3 purposeful animations** (shared-element continuity, hero data reveal, interactive micro-feedback—skip gratuitous fade-ups on every element) as a standalone HTML/JS prototype in `<scratch>/motion/`, with porting notes covering easing/springs, `prefers-reduced-motion`, SVG `transform-origin` gotchas, and deterministic static exports.
- **Artwork variants:** Never downgrade an approved raster/3D hero image into a flat CSS/React approximation—generate matching variants derived from the approved master image using an image tool.
