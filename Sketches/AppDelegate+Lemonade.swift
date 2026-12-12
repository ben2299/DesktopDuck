import Cocoa

extension AppDelegate {
    func dismissLemonadeWindow() {
        lemonadeWindow?.orderOut(nil)
        lemonadeWindow = nil
        lemonadeView = nil
    }

    func cancelLemonadeStandIfNeeded() {
        guard lemonadePhase != .none else { return }
        lemonadePhase = .none
        lemonadeTicks = 0
        dismissLemonadeWindow()
    }

    func startLemonadeStandSketch() {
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

        dismissLemonadeWindow()

        let bounds = screen.visibleFrame
        let standWidth: CGFloat = 210
        let standHeight: CGFloat = 210
        let standX = min(max(window.frame.origin.x + 215, bounds.minX + 260), bounds.maxX - standWidth - 20)
        let standY = min(max(window.frame.origin.y, bounds.minY + 20), bounds.maxY - standHeight - 15)

        let approachX = max(bounds.minX + 20, standX - 220)
        let startDuckX = max(bounds.minX + 10, approachX - 85)
        window.setFrame(NSRect(x: startDuckX, y: standY, width: 320, height: 220), display: true)

        let lWin = NSWindow(
            contentRect: NSRect(x: standX, y: standY, width: standWidth, height: standHeight),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        lWin.isOpaque = false
        lWin.backgroundColor = .clear
        lWin.hasShadow = false
        lWin.level = .floating
        lWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        lWin.ignoresMouseEvents = true

        let lView = LemonadeStandView(frame: NSRect(x: 0, y: 0, width: standWidth, height: standHeight))
        lView.speechText = nil
        lWin.contentView = lView
        lWin.orderFront(nil)

        lemonadeWindow = lWin
        lemonadeView = lView
        lemonadeTargetX = approachX
        lemonadePhase = .waddlingToStand
        lemonadeTicks = 0
        duckView.facingRight = true
        duckView.speechText = nil
        duckView.needsDisplay = true
    }

    func updateLemonadeStandSketch() {
        guard let screen = NSScreen.main else { return }
        lemonadeTicks += 1

        switch lemonadePhase {
        case .none:
            break

        case .waddlingToStand:
            duckView.facingRight = true
            var origin = window.frame.origin
            if origin.x < lemonadeTargetX {
                origin.x = min(origin.x + 3.5, lemonadeTargetX)
                window.setFrameOrigin(origin)
                duckView.step += 1
            } else {
                lemonadePhase = .askingGrapes
                lemonadeTicks = 0
                duckView.speechText = "Got any grapes?"
            }

        case .askingGrapes:
            if lemonadeTicks >= 28 {
                lemonadePhase = .standReply
                lemonadeTicks = 0
                duckView.speechText = nil
                lemonadeView?.speechText = "No, we just sell lemonade. Can I get you a glass?"
                lemonadeView?.needsDisplay = true
            }

        case .standReply:
            if lemonadeTicks >= 42 {
                lemonadeView?.speechText = nil
                lemonadeView?.needsDisplay = true
                lemonadePhase = .waddlingAway
                lemonadeTicks = 0
                duckView.facingRight = false
                duckView.speechText = "I'll pass."
            }

        case .waddlingAway:
            if lemonadeTicks > 14 {
                duckView.speechText = nil
            }
            duckView.facingRight = false
            var origin = window.frame.origin
            origin.x -= 3.5
            window.setFrameOrigin(origin)
            duckView.step += 1

            if origin.x < screen.visibleFrame.minX - 180 || lemonadeTicks >= 95 {
                let clampedX = min(max(origin.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let clampedY = min(max(origin.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                window.setFrameOrigin(NSPoint(x: clampedX, y: clampedY))
                cancelLemonadeStandIfNeeded()
            }
        }

        duckView.needsDisplay = true
    }
}
