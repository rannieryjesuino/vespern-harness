# UI review checklist

Compare with the approved screen. Use the project's target resolutions, languages and acceptance thresholds.

## Readability

- [ ] Check that actionable icons and categories have visible names. Verify that compact status indicators reveal their names on inspection.
- [ ] Measure the smallest rendered text at normal scaling against the legibility target.
- [ ] Measure contrast for text and meaningful indicators on the least favorable real backgrounds.
- [ ] Inspect in grayscale. Confirm that shape, icon, sign or text still distinguishes important states.

## Interaction

- [ ] Try blocked actions. Verify that they stay visible with a reason and cannot execute.
- [ ] Preview an action and check its cost, target, outcome and warnings. Verify that opening or canceling the preview preserves resources and state. Test execution separately.
- [ ] Count the steps from the visible interface to its deepest details, including nested tooltips.
- [ ] Measure actual hit boxes. Click near their edges at both target sizes and check adjacent controls.

## Stress states and coverage

- [ ] Exercise the same flows at the smaller resolution with many options, many effects and the longest localized labels, reasons and tooltips. Look for clipping, overlap and unreachable controls.
- [ ] Measure UI coverage in matched captures of the resting and busiest states. Confirm that the player can still see the relevant game area.

## Information rules

- [ ] Check semantic colors across the game view and open panels. Each color should retain its assigned meaning.
- [ ] Verify that every surface follows the same disclosure rules, including previews, tooltips, logs and animations.

Record the build or mockup, resolution, language, state and evidence for each finding. Mark interaction checks as untested when only static screens are available.
