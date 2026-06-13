# fable5-gemini-pro-3.1

**Cross-lab visual QC for AI-built UIs.** Claude Fable 5 builds it; Google Gemini 3.1 Pro sees it.

![Two rival labs, one self-grading line](assets/orchestration.png)

A cross-lab visual QA gate for AI-built UIs. One model builds the interface; a **multimodal model
from a rival lab** becomes its eyes. The judge screenshots the rendered page, scores it against a
world-class rubric, and returns a JSON verdict. The build model applies the highest-impact fix,
and the loop repeats until it passes.

Built live while an AI agent built a studio landing-page hero: Claude (Fable 5) wrote the
React + three.js, and Google's Gemini 3.1 Pro was the design judge. It works for any rendered UI.

## Why

**The model writing the code can't see what it shipped.** Fable 5 (Claude) is not multimodal: it
cannot look at a rendered page or hear a track. So on anything motion-driven, visual, or audio,
the builder is flying blind, with no way to perceive its own output. Pairing it with a multimodal
model closes that gap: Gemini 3.1 Pro supplies the eyes and ears, scoring the real rendered pixels
against a rubric you control. Fable 5 reasons and builds; Gemini sees and judges. The two labs'
models are complementary, not redundant, and that is the whole point: nothing generic passes
un-judged, and every fail comes back with the single highest-impact fix.

## How it works

The loop:

1. **Build.** Your build model writes or edits the UI.
2. **Capture.** Screenshot the rendered page.
3. **Judge.** `qc-hero.sh` feeds the screenshot + `RUBRIC-hero.md` to a rival-lab model
   (Gemini 3.1 Pro, run through the Google Antigravity CLI) and returns a strict JSON verdict
   `{pass, score, axes, top_fix, notes}`. PASS only if the total clears the bar and no single axis fails.
4. **Fix.** The build model applies `top_fix`, re-capture, re-judge. Repeat to PASS.
5. **Human signs off last.**

The judge runs through the **Google Antigravity CLI** on **Gemini 3.1 Pro (High)**, which
self-authenticates: **no API keys are read or handled by this tool.** (Antigravity also sidesteps
the public API quota wall on the preview model.)

## Use

```bash
# capture a screenshot of your running UI (any headless browser works), then judge it:
./qc-hero.sh shot.png
```

Swap `RUBRIC-hero.md` for your own definition of "world-class." A verdict looks like:

```json
{
  "pass": true,
  "score": 89,
  "axes": {
    "hierarchy": 9, "typography": 7, "whitespace": 9, "brand_coherence": 10,
    "color_contrast": 9, "component_polish": 8, "motion_readiness": 9,
    "composition": 10, "readability": 9, "agency_grade": 9
  },
  "top_fix": "Tighten tracking on the main display headline for a more premium, editorial feel.",
  "notes": [
    "Flawless strict left-edge alignment throughout the layout.",
    "The teal particle atmosphere looks rich and sophisticated, not cheap.",
    "Consider slightly darkening the inactive pill borders for clearer definition."
  ]
}
```

## Judged live

The same hero, before and after the judge's notes drove the fixes:

**Before** — an early pass the judge failed (fingertips overlapping, particles over the headline, flat neon glow):

![Before, flagged by the judge](assets/before.png)

**After** — `89/100` PASS, once `top_fix` notes drove the changes:

![After, 89 out of 100 PASS](assets/after.png)

## License

MIT. See [LICENSE](LICENSE).
