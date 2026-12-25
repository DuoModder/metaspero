# Copilot instructions: Metaspero + 2026 Steam Controller

Goal: add support for the 2026 Steam Controller (Bluetooth LE, Triton, PID 0x1303) to this fork using the MIT-licensed **SteamControllerKit** vendored at `SteamControllerKit/` (copied unchanged from DuoModder/NX2Apple, branch `steam-controller`, commit 5eaec55).

## Rules
- Do **not** modify anything inside `SteamControllerKit/`. Keep `SteamControllerKit/LICENSE` and `SteamControllerKit/CREDITS.md` intact.
- Keep `publishExtendedGamepad = false`. Do not use the kit's virtual extended gamepad: it folds the D-pad into the left stick and cannot carry Menu, View, stick clicks or the Steam button. Use the `SteamGamepadBridge` / `addBridge` path.
- Keep the default `inputOptions` (`.standard`).
- Mapping (positional, same as iCube / ARMSX2):
  - Face buttons by position: south (bottom) = Cross, east (right) = Circle, west (left) = Square, north (top) = Triangle.
  - LB = L1, RB = R1; LT/RT = analog L2/R2.
  - Left/right stick click = L3/R3.
  - D-pad = D-pad, kept **separate** from the left stick.
  - Menu = Start (Options); View = Select (Share).
  - Steam button (guide) opens the in-game pause / "…" menu. QAM, rear grips, trackpads and gyro stay unmapped.
- Do not change existing controller paths for other pads (touch controls, `PhysicalControllerManager`, SDL gamepads) or the Android/Skip UI. Do not touch CI or release workflows.
- The Android/Skip build transpiles `frontend/swift/Sources/MetasperoUI/*.swift` and has no SteamControllerKit, so code there must not `import SteamControllerKit`.
- Credit the original authors (Metaspero / alamshafil, SteamControllerKit, SDL and EmuPC as listed in CREDITS.md).
- Work stays in the DuoModder fork. Never push, open PRs or open issues on upstream repos.
