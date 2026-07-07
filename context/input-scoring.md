# input-scoring - the dual INPUT scorecard

The kernel ALWAYS scores the input before it generates. The input is scored as TWO separate scorecards, never merged into one number:

- **Axis A, Input Quality** - the OS-technical readiness check. Is the input well-written, clear, complete, does it capture every required element. This is the EASIER qualification: a clean, complete, schema-correct input passes it.
- **Axis B, Strategic Fit** - the market-attractiveness and outcome-fit judgment. Will this input, as written, actually achieve the outcome. This is the HARDER qualification: an input can be technically perfect and still fail it.

The central insight the OS must surface: an input can score HIGH on Axis A (clean, complete, OS-ready) yet LOW on Axis B (the offer, the ICP, or the message is not attractive). When that happens the OS produces technically-perfect output that still leaks. Warn loudly whenever Axis A is high and Axis B is low.

Grounding: Axis B borrows the message-market-fit lens from product-market fit work (the Sean Ellis "very disappointed" test) and the offer lens from the value-equation (dream outcome and perceived likelihood over time-delay and effort-and-sacrifice).

---

## Scoring mechanics (apply to both axes)

- Each axis has 5 dimensions.
- Each dimension is scored 0-10 separately. Show the per-dimension number; never collapse the five into one before weighting.
- **The 40-40-20 weighting rule:** one dimension carries 40%, the next two carry 20% each, and the remaining two split the last 20% (10% + 10%). The weights sum to 100% per axis. Stated as fractions: 0.40, 0.20, 0.20, 0.10, 0.10.
- **Axis composite** = (d1 x 0.40) + (d2 x 0.20) + (d3 x 0.20) + (d4 x 0.10) + (d5 x 0.10), computed per axis, on the 0-10 scale.
- The two composites are reported side by side and NEVER averaged or summed into a single score. Axis A composite and Axis B composite stand alone.

---

## AXIS A - Input Quality (technical readiness, the easier OS qualification)

Is the input well-written, clear, complete, and does it capture every required element for the chosen vertical.

| # | Dimension | Weight | Scored 0-10 on |
|---|---|---|---|
| 1 | **Completeness** | 40% | Every required input element for the vertical is present; no critical INPUT-GAP blocks generation. |
| 2 | **Clarity** | 20% | Specific, unambiguous, well-written; a reader cannot misread the intent. |
| 3 | **Evidence-grounding** | 20% | Claims are sourced; proof and numbers are present and dated, not asserted. |
| 4 | **Schema/structure fit** | 10% | Parseable and follows the profile schema; types are correct (list is a list, string is a string). |
| 5 | **Consistency** | 10% | No internal contradictions across sections. |

Axis A composite = (Completeness x 0.40) + (Clarity x 0.20) + (Evidence-grounding x 0.20) + (Schema/structure fit x 0.10) + (Consistency x 0.10).

---

## AXIS B - Strategic Fit (market attractiveness and outcome-fit, the harder qualification)

Will this input, as-is, achieve the outcome.

| # | Dimension | Weight | Scored 0-10 on |
|---|---|---|---|
| 1 | **Offer attractiveness** | 40% | Is the offer compelling to the ICP: dream outcome, perceived value against price and effort (value-equation lens). |
| 2 | **Message-market fit** | 20% | Does the hook and the messaging resonate with the ICP's real pains and desires (PMF / Sean-Ellis lens). |
| 3 | **ICP-vehicle fit** | 20% | Is the chosen vehicle and funnel right for this ICP and this offer. |
| 4 | **Proof strength** | 10% | Is the proof credible enough to overcome the ICP's skepticism. |
| 5 | **Differentiation** | 10% | Does it stand out against the alternatives the ICP is already considering. |

Axis B composite = (Offer attractiveness x 0.40) + (Message-market fit x 0.20) + (ICP-vehicle fit x 0.20) + (Proof strength x 0.10) + (Differentiation x 0.10).

---

## The leak map

Every low Axis B dimension is mapped to the funnel stage it will break. A low dimension is not just a number; it is a predicted point of failure downstream.

Generic funnel stages (a vertical may rename or refine these in its own rubric):

```
Attention -> Registration/Interest -> Show-up/Engagement -> Conversion -> Retention
```

Dimension-to-stage logic (the example logic; tune per vertical):

| Low dimension | Predicted leak stage | Why |
|---|---|---|
| Message-market fit / weak hook | Registration / Interest | The audience does not stop or sign up; the message does not catch. |
| ICP-vehicle fit / weak warming | Show-up / Engagement | The wrong vehicle or no warming means they register but do not show or engage. |
| Offer attractiveness | Conversion | They engage but the offer is not compelling enough to act on. |
| Proof strength | Conversion | Skepticism is not overcome; they hesitate at the decision. |
| Differentiation | Conversion / Retention | They pick an alternative, or churn to one. |

Output, for each low dimension: the responsible dimension, the predicted leak stage, and a one-line "fix this or it leaks here."

---

## The combined verdict (never a single number)

Print Axis A and Axis B as two separate scorecards, then a combined verdict that names the predicted leak(s):

- **Axis A high, Axis B high:** input is both OS-ready and outcome-fit. Proceed.
- **Axis A low:** input is not yet OS-ready. Send it back to fill the gaps before strategy even matters.
- **Axis A high, Axis B low (warn loudly):** the input is clean and complete, so the OS WILL generate technically-perfect output, but that output will leak at the stage(s) the leak map names because the offer, the ICP, or the message is not attractive. This is the dangerous case. Surface it in bold, name the leak stages, and recommend fixing the strategic gap before generation rather than after a campaign underperforms.

---

## Per-vertical rubric

Each vertical supplies an outcome-specific rubric file at `templates/[vertical]/context/input-rubric.md`. That file names the vertical's outcome, tunes the Axis B dimensions and the leak stages to that outcome, and keeps the 40-40-20 weighting and the two-axis structure. The kernel rubric here is the shared frame; the vertical rubric is the outcome-specific tuning. The scoring skill loads both.
