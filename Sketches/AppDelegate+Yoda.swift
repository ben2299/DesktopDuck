import Cocoa

extension AppDelegate {
    func startYodaSketch() {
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

        dismissYodaWindow()

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 565)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        let yWin = NSWindow(
            contentRect: NSRect(x: frame.origin.x + 250, y: frame.origin.y, width: 205, height: 210),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        yWin.isOpaque = false
        yWin.backgroundColor = .clear
        yWin.hasShadow = false
        yWin.level = .floating
        yWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        yWin.ignoresMouseEvents = true

        let yView = YodaOverlayView(frame: NSRect(x: 0, y: 0, width: 205, height: 210))
        yView.speechText = "Hmm. Distracted you are."
        yView.forceActive = false
        yView.fadeAlpha = 1.0
        yWin.contentView = yView
        yWin.orderFront(nil)

        yodaWindow = yWin
        yodaView = yView

        yodaPhase = .entering
        yodaTicks = 0
        duckView.isExhausted = false
        duckView.facingRight = true
        duckView.yodaForceActive = false
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "Hey Master Yoda!"
        duckView.needsDisplay = true
    }

    func updateYodaSketch() {
        guard let screen = NSScreen.main else { return }
        yodaTicks += 1

        switch yodaPhase {
        case .none:
            break

        case .entering:
            if let yWin = yodaWindow, let yView = yWin.contentView as? YodaOverlayView {
                let targetX = window.frame.origin.x + 205
                if yWin.frame.origin.x > targetX {
                    var yOrigin = yWin.frame.origin
                    yOrigin.x = max(yOrigin.x - 3.0, targetX)
                    yWin.setFrameOrigin(yOrigin)
                    yView.step += 1
                    yView.needsDisplay = true
                } else if yodaTicks >= 24 {
                    yodaPhase = .forceGrab
                    yodaTicks = 0
                    duckView.yodaForceActive = true
                    yView.forceActive = true
                    yView.speechText = "Lift you, I will."
                    yView.needsDisplay = true
                    duckView.speechText = "Whoa—the Force?!"
                }
            }

        case .forceGrab:
            duckView.yodaForceActive = true
            duckView.duckLiftY = min(duckView.duckLiftY + 1.4, 20)
            duckView.duckSpinAngle += 6
            if yodaTicks >= 24 {
                yodaPhase = .flinging
                yodaTicks = 0
                savedLocationBeforeExit = window.frame.origin
                if let yView = yodaWindow?.contentView as? YodaOverlayView {
                    yView.speechText = "Away you go!"
                    yView.needsDisplay = true
                }
                duckView.speechText = "Quack-aaah!"
            }

        case .flinging:
            duckView.yodaForceActive = true
            duckView.duckLiftY += 2.2
            duckView.duckSpinAngle += 24
            var origin = window.frame.origin
            origin.x -= 11.0
            origin.y += 3.5
            window.setFrameOrigin(origin)

            if origin.x < screen.frame.minX - 340 || origin.y > screen.frame.maxY + 40 {
                yodaPhase = .forceVanish
                yodaTicks = 0
                window.alphaValue = 0.0
                duckView.speechText = nil
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                duckView.yodaForceActive = false
                if let yWin = yodaWindow, let yView = yWin.contentView as? YodaOverlayView {
                    let stayX = min(max(screen.visibleFrame.minX + 40, yWin.frame.origin.x), screen.visibleFrame.maxX - 220)
                    let stayY = min(max(screen.visibleFrame.minY + 40, savedLocationBeforeExit.y), screen.visibleFrame.maxY - 220)
                    yWin.setFrameOrigin(NSPoint(x: stayX, y: stayY))
                    yView.forceActive = false
                    yView.speechText = yodaGoodbyeLines.randomElement()
                    yView.needsDisplay = true
                }
            }

        case .forceVanish:
            if let yView = yodaWindow?.contentView as? YodaOverlayView {
                if yodaTicks > 12 {
                    yView.fadeAlpha = max(0.0, 1.0 - CGFloat(yodaTicks - 12) / 18.0)
                }
                yView.needsDisplay = true
            }
            if yodaTicks >= 30 {
                yodaPhase = .away
                yodaTicks = 0
                dismissYodaWindow()
            }

        case .away:
            if yodaTicks >= 750 {
                yodaPhase = .returning
                yodaTicks = 0
                let targetX = min(max(savedLocationBeforeExit.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let targetY = min(max(savedLocationBeforeExit.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                savedLocationBeforeExit = NSPoint(x: targetX, y: targetY)
                window.setFrameOrigin(NSPoint(x: screen.frame.maxX - 10, y: targetY))
                window.alphaValue = 1.0
                duckView.isExhausted = true
                duckView.facingRight = false
                duckView.speechText = nil
            }

        case .returning:
            var origin = window.frame.origin
            if origin.x > savedLocationBeforeExit.x {
                origin.x -= 3.2
                window.setFrameOrigin(origin)
                if yodaTicks % 2 == 0 {
                    duckView.step += 1
                }
            } else {
                yodaPhase = .none
                yodaTicks = 0
                duckView.speechText = yodaExhaustedLines.randomElement()
                scheduleBubbleHide(after: 7.0)
            }
        }

        duckView.needsDisplay = true
    }
}
