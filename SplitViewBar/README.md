# SplitViewBar

Persistent bottom bar over the detail column in `NavigationSplitView`.

## Problem

The bar had to stay visible over the detail column regardless of navigation state — not just on the root screen.

## Failed attempts

- `.overlay` attached directly to the `NavigationStack` inside the detail column — bar disappeared on every push.
- Wrapping the stack in a `ZStack` instead of using `.overlay` — same result.

## Root cause

`NavigationSplitView` manages the detail column through its own transition when the `NavigationStack` inside it navigates. Anything attached directly to that stack — overlay or `ZStack` — gets swept into the same transition and animates out with the push.

## Fix

Attach the overlay one level up, to `NavigationSplitView` itself, outside the transition boundary. That keeps the bar in place across pushes.

Remaining issue: the bar then spans the full width of the split view, not just the detail column. Fixed by measuring the detail column's frame in global coordinates via `.onGeometryChange` (`SplitColumnMeasure`) and sizing/positioning the bar from that frame (`BottomDetailBar`).

## Files

- `SplitColumnMeasure.swift` — `ViewModifier` that reports the detail column's global frame via `.onGeometryChange`.
- `BottomDetailBar.swift` — `ViewModifier` that positions the overlay bar based on that frame, with padding logic to handle sidebar show/hide transitions.
- `ContentView.swift` — usage example wiring both together in a `NavigationSplitView`.
