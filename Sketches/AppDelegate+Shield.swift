import Cocoa

extension AppDelegate {
    func dismissShieldWindow() {
        shieldWindow?.orderOut(nil)
        shieldWindow = nil
        shieldView = nil
    }

    func cancelShieldThrowIfNeeded() {
        guard shieldPhase != .none else { return }
        shieldPhase = .none
        shieldTicks = 0
        duckView.isHoldingShield = false
        duckView.shieldAngle = 0
        dismissShieldWindow()
    }

    func startShieldThrowSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              snowDuckPhase == .none,
              snowballChasePhase == .none,
              autumnLeavesPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        dismissShieldWindow()

        let bounds = screen.frame
        let sWin = NSWindow(
            contentRect: bounds,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        sWin.isOpaque = false
        sWin.backgroundColor = .clear
        sWin.hasShadow = false
        sWin.level = NSWindow.Level(rawValue: window.level.rawValue + 1)
        sWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        sWin.ignoresMouseEvents = true

        let sView = ShieldThrowView(frame: NSRect(x: 0, y: 0, width: bounds.width, height: bounds.height))
        sView.showShield = false
        sView.impactAlpha = 0
        sWin.contentView = sView
        sWin.orderFront(nil)

        let duckOrigin = window.frame.origin
        let launchScreenPt = NSPoint(
            x: duckOrigin.x + (duckView.facingRight ? 184 : 136),
            y: duckOrigin.y + 42
        )
        shieldLaunchPoint = NSPoint(
            x: launchScreenPt.x - bounds.minX,
            y: launchScreenPt.y - bounds.minY
        )
        shieldImpactPoint = NSPoint(
            x: bounds.midX - bounds.minX,
            y: bounds.midY - bounds.minY
        )

        shieldWindow = sWin
        shieldView = sView
        shieldPhase = .windingUp
        shieldTicks = 0
        duckView.isHoldingShield = true
        duckView.shieldAngle = 0
        duckView.speechText = "Heads up! Incoming shield!"
        duckView.needsDisplay = true
    }

    func updateShieldThrowSketch() {
        shieldTicks += 1

        switch shieldPhase {
        case .none:
            break

        case .windingUp:
            duckView.shieldAngle += 18
            if shieldTicks >= 16 {
                shieldPhase = .flyingTowardUser
                shieldTicks = 0
                duckView.isHoldingShield = false
                duckView.speechText = "Catch!"
                shieldView?.showShield = true
                shieldView?.shieldCenter = shieldLaunchPoint
                shieldView?.shieldRadius = 15
                shieldView?.shieldAngle = 0
                shieldView?.impactAlpha = 0
                shieldView?.needsDisplay = true
            }

        case .flyingTowardUser:
            let duration: CGFloat = 14.0
            let rawT = min(CGFloat(shieldTicks) / duration, 1.0)
            let easedT = rawT * rawT

            let curX = shieldLaunchPoint.x + (shieldImpactPoint.x - shieldLaunchPoint.x) * easedT
            let curY = shieldLaunchPoint.y + (shieldImpactPoint.y - shieldLaunchPoint.y) * easedT + sin(rawT * .pi) * 48.0
            let radius = 15.0 + easedT * 120.0

            shieldView?.showShield = true
            shieldView?.shieldCenter = NSPoint(x: curX, y: curY)
            shieldView?.shieldRadius = radius
            shieldView?.shieldAngle += 36
            shieldView?.needsDisplay = true

            if shieldTicks >= Int(duration) {
                shieldPhase = .impactFlash
                shieldTicks = 0
                duckView.speechText = "Boing!"
                shieldView?.shieldCenter = shieldImpactPoint
                shieldView?.shieldRadius = 135
                shieldView?.impactAlpha = 1.0
                shieldView?.needsDisplay = true
            }

        case .impactFlash:
            let alpha = max(0.0, 1.0 - CGFloat(shieldTicks) / 8.0)
            shieldView?.impactAlpha = alpha
            shieldView?.shieldAngle += 10
            shieldView?.needsDisplay = true

            if shieldTicks >= 8 {
                shieldPhase = .rebounding
                shieldTicks = 0
                duckView.speechText = nil
            }

        case .rebounding:
            let duration: CGFloat = 14.0
            let t = min(CGFloat(shieldTicks) / duration, 1.0)
            let curX = shieldImpactPoint.x + (shieldLaunchPoint.x - shieldImpactPoint.x) * t
            let curY = shieldImpactPoint.y + (shieldLaunchPoint.y - shieldImpactPoint.y) * t
            let radius = max(12.0, 135.0 * (1.0 - t) + 14.0 * t)

            shieldView?.showShield = true
            shieldView?.shieldCenter = NSPoint(x: curX, y: curY)
            shieldView?.shieldRadius = radius
            shieldView?.shieldAngle += 28
            shieldView?.impactAlpha = 0
            shieldView?.needsDisplay = true

            if shieldTicks >= Int(duration) {
                cancelShieldThrowIfNeeded()
            }
        }

        duckView.needsDisplay = true
    }
}