import Cocoa

extension AppDelegate {
    func startAutumnLeavesSketch() {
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

        let duckFrame = window.frame
        let pileW: CGFloat = 320
        let pileH: CGFloat = 160

        // Position the pile to the right of the duck; fall back left if too close to edge
        var pileX = duckFrame.maxX + 10
        if pileX + pileW > screen.visibleFrame.maxX - 10 {
            pileX = duckFrame.minX - pileW - 10
        }
        pileX = max(screen.visibleFrame.minX + 10, pileX)
        let pileY = max(screen.visibleFrame.minY + 10, duckFrame.minY)

        let pileWin = NSWindow(
            contentRect: NSRect(x: pileX, y: pileY, width: pileW, height: pileH),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        pileWin.isOpaque = false
        pileWin.backgroundColor = .clear
        pileWin.hasShadow = false
        pileWin.level = .floating
        pileWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        pileWin.isMovableByWindowBackground = false
        pileWin.ignoresMouseEvents = true

        let pileView = AutumnLeafPileView(frame: NSRect(x: 0, y: 0, width: pileW, height: pileH))
        pileView.appearAlpha = 0.0
        pileWin.contentView = pileView
        pileWin.makeKeyAndOrderFront(nil)

        autumnLeavesWindow = pileWin
        autumnLeavesView = pileView
        autumnLeavesPhase = .appearing
        autumnLeavesTicks = 0
    }

    func cancelAutumnLeavesIfNeeded() {
        guard autumnLeavesPhase != .none else { return }
        autumnLeavesPhase = .none
        autumnLeavesTicks = 0
        autumnLeavesWindow?.orderOut(nil)
        autumnLeavesWindow = nil
        autumnLeavesView = nil
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        dx = CGFloat.random(in: -3.0 ... -1.5)
        dy = CGFloat.random(in: -1.5 ... 1.5)
    }

    func updateAutumnLeavesSketch() {
        autumnLeavesTicks += 1

        switch autumnLeavesPhase {
        case .none:
            break

        case .appearing:
            let progress = min(CGFloat(autumnLeavesTicks) / 15.0, 1.0)
            autumnLeavesView?.appearAlpha = progress
            autumnLeavesView?.needsDisplay = true
            if autumnLeavesTicks >= 15 {
                autumnLeavesView?.appearAlpha = 1.0
                autumnLeavesView?.needsDisplay = true
                autumnLeavesPhase = .noticing
                autumnLeavesTicks = 0
                dx = 0
                dy = 0
                if let pileFrame = autumnLeavesWindow?.frame {
                    duckView.facingRight = pileFrame.midX > window.frame.midX
                }
                duckView.needsDisplay = true
            }

        case .noticing:
            duckView.duckLiftY = sin(CGFloat(autumnLeavesTicks) * 0.4) * 2.5
            duckView.needsDisplay = true
            if autumnLeavesTicks >= 22 {
                autumnLeavesPhase = .excited
                autumnLeavesTicks = 0
                duckView.duckLiftY = 0
            }

        case .excited:
            duckView.duckLiftY = abs(sin(CGFloat(autumnLeavesTicks) * 0.65)) * 14.0
            duckView.duckSpinAngle = sin(CGFloat(autumnLeavesTicks) * 1.2) * 12.0
            if autumnLeavesTicks % 2 == 0 { duckView.step += 1 }
            duckView.needsDisplay = true
            if autumnLeavesTicks >= 28 {
                autumnLeavesPhase = .running
                autumnLeavesTicks = 0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
            }

        case .running:
            guard let pileFrame = autumnLeavesWindow?.frame else {
                cancelAutumnLeavesIfNeeded()
                return
            }
            let duckMidX = window.frame.midX
            let pileMidX = pileFrame.midX
            let dist = pileMidX - duckMidX
            let direction: CGFloat = dist >= 0 ? 1.0 : -1.0
            duckView.facingRight = direction > 0

            if abs(dist) <= 40 {
                duckView.duckLiftY = 0
                duckView.step += 1
                duckView.needsDisplay = true
                autumnLeavesPhase = .fading
                autumnLeavesTicks = 0
                return
            }

            let speed = 2.0 + min(CGFloat(autumnLeavesTicks) / 55.0, 1.0) * 7.0
            if let screen = NSScreen.main {
                let bounds = screen.visibleFrame
                var origin = window.frame.origin
                origin.x = min(max(origin.x + direction * speed, bounds.minX + 10), bounds.maxX - 330)
                window.setFrameOrigin(origin)
            }
            duckView.step += 1
            duckView.duckLiftY = abs(sin(CGFloat(autumnLeavesTicks) * 1.2)) * 6.0
            duckView.needsDisplay = true

            if autumnLeavesTicks >= 100 {
                autumnLeavesPhase = .fading
                autumnLeavesTicks = 0
            }

        case .fading:
            let progress = min(CGFloat(autumnLeavesTicks) / 20.0, 1.0)
            autumnLeavesView?.appearAlpha = 1.0 - progress
            autumnLeavesView?.needsDisplay = true
            if autumnLeavesTicks >= 20 {
                cancelAutumnLeavesIfNeeded()
            }
        }
    }
}
