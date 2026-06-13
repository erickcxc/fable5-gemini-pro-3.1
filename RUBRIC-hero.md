# RUBRIC — world-class studio landing-page hero (AI by Erick)

Judge the rendered hero screenshot. Score each axis 0-10; PASS only if total >= 85/100
and no axis scores below 5 (a sub-5 on any axis is a critical failure).

1. **Hierarchy & focal point** — the headline owns the page; eye lands there first, then sub-copy, then the pills. No competing focal points.
2. **Typography** — Inter renders crisp; weights/sizes feel intentional; tight tracking on the display headline; no orphans or awkward wraps.
3. **Whitespace & rhythm** — generous, confident negative space; consistent vertical rhythm; nothing cramped or floating.
4. **Brand coherence** — reads as one refined, premium studio. `AI by Erick(R)` + asterisk mark legible. Clean-white aesthetic holds; deep-green (#1C2E1E) accents feel deliberate.
5. **Color & contrast** — restrained palette (white / near-black / deep green / muted sage). Text passes contrast. No muddy or accidental colors.
6. **Component polish** — pills are evenly sized, rounded, aligned; active vs inactive states clearly distinct; the inquiry banner sits cleanly.
7. **Motion readiness** — layout looks composed (we judge a still); no obvious reflow gaps where motion/canvas will sit.
8. **Composition** — alignment to the max-w grid; left-edge discipline; balanced top (nav) to body.
9. **Readability** — sub-copy line-length comfortable (max-w-2xl); body color (#5A635A) readable, not too light.
10. **"Agency-grade" gut check** — would a stranger believe a real premium studio shipped this? Any single tell of a generic template caps this axis at 4.

Return ONLY minified JSON:
{"pass":bool,"score":0-100,"axes":{"hierarchy":n,...},"top_fix":"single highest-impact change","notes":["..."]}
