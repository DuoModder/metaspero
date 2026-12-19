// SPDX-License-Identifier: GPL-2.0-or-later
#if os(iOS)
import Foundation
import SteamControllerKit

extension Notification.Name {
    static let steamMetasperoTogglePauseMenu = Notification.Name("SteamMetasperoTogglePauseMenu")
}

@MainActor
final class SteamMetasperoController {
    static let shared = SteamMetasperoController()

    private let center: SteamControllerCenter
    private let adapter: SteamMetasperoBridge
    private var hasStarted = false

    private init() {
        center = SteamControllerCenter()
        adapter = SteamMetasperoBridge()
    }

    func start() {
        guard !hasStarted else { return }
        hasStarted = true
        center.publishExtendedGamepad = false
        center.addBridge(adapter)
        center.start()
    }
}

private final class SteamMetasperoBridge: SteamGamepadBridge {
    private var leftTriggerPressed = false
    private var rightTriggerPressed = false

    func setButton(_ button: SteamGamepadButton, pressed: Bool, slot: Int) {
        guard slot == 0 else { return }

        switch button {
        case .south:
            KytyBridge.setButton(.cross, pressed: pressed)
        case .east:
            KytyBridge.setButton(.circle, pressed: pressed)
        case .west:
            KytyBridge.setButton(.square, pressed: pressed)
        case .north:
            KytyBridge.setButton(.triangle, pressed: pressed)
        case .leftBumper:
            KytyBridge.setButton(.L1, pressed: pressed)
        case .rightBumper:
            KytyBridge.setButton(.R1, pressed: pressed)
        case .leftStick:
            KytyBridge.setButton(.L3, pressed: pressed)
        case .rightStick:
            KytyBridge.setButton(.R3, pressed: pressed)
        case .dpadUp:
            KytyBridge.setButton(.dpadUp, pressed: pressed)
        case .dpadDown:
            KytyBridge.setButton(.dpadDown, pressed: pressed)
        case .dpadLeft:
            KytyBridge.setButton(.dpadLeft, pressed: pressed)
        case .dpadRight:
            KytyBridge.setButton(.dpadRight, pressed: pressed)
        case .menu:
            KytyBridge.setButton(.options, pressed: pressed)
        case .view:
            KytyBridge.setButton(.share, pressed: pressed)
        case .guide:
            if pressed {
                NotificationCenter.default.post(name: .steamMetasperoTogglePauseMenu, object: nil)
            }
        case .quickAccess:
            break
        }
    }

    func setLeftStick(x: Float, y: Float, slot: Int) {
        guard slot == 0 else { return }
        KytyBridge.setLeftStickX(x, y: y)
    }

    func setRightStick(x: Float, y: Float, slot: Int) {
        guard slot == 0 else { return }
        KytyBridge.setRightStickX(x, y: y)
    }

    func setTriggers(left: Float, right: Float, slot: Int) {
        guard slot == 0 else { return }
        KytyBridge.setTriggerL2(left, r2: right)

        let nextLeftTriggerPressed = left > 0
        if nextLeftTriggerPressed != leftTriggerPressed {
            leftTriggerPressed = nextLeftTriggerPressed
            KytyBridge.setButton(.L2, pressed: nextLeftTriggerPressed)
        }

        let nextRightTriggerPressed = right > 0
        if nextRightTriggerPressed != rightTriggerPressed {
            rightTriggerPressed = nextRightTriggerPressed
            KytyBridge.setButton(.R2, pressed: nextRightTriggerPressed)
        }
    }
}
#endif
