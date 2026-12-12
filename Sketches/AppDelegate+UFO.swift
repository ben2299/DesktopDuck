import Cocoa

extension AppDelegate {
    func dismissUfoWindow() {
        ufoWindow?.orderOut(nil)
        ufoWindow = nil
        ufoView = nil
    }

    func cancelUfoIfNeeded() {
        guard ufoPhase != .none else { return }
        ufoPhase = .none
        ufoTicks = 0
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.isLimping = false
        duckView.limpPhase = 0
        dismissUfoWindow()
        window.alphaValue = 1.0
    }

    func startUfoSketch() {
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

        dismissUfoWindow()

        let bounds = screen.visibleFrame
        let targetX = min(max(window.frame.origin.x, bounds.minX + 40), bounds.maxX - 360)
        let targetY = min(max(window.frame.origin.y, bounds.minY + 30), bounds.maxY - 260)
        savedLocationBeforeUfo = NSPoint(x: targetX, y: targetY)
        window.setFrame(NSRect(x: targetX, y: targetY, width: 320, height: 220), display: true)

        let uWin = NSWindow(
            contentRect: NSRect(x: targetX, y: targetY + 65, width: 320, height: 195),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        uWin.isOpaque = false
        uWin.backgroundColor = .clear
        uWin.hasShadow = false
        uWin.level = NSWindow.Level(rawValue: window.level.rawValue + 1)
        uWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        uWin.ignoresMouseEvents = true

        let uView = UfoOverlayView(frame: NSRect(x: 0, y: 0, width: 320, height: 195))
        uView.showTractorBeam = false
        uView.ufoX = -50
        uView.ufoY = 148
        uView.fadeAlpha = 1.0
        uWin.contentView = uView
        uWin.orderFront(nil)

        ufoWindow = uWin
        ufoView = uView
        ufoPhase = .ufoArriving
        ufoTicks = 0
        duckView.isLimping = false
        duckView.limpPhase = 0
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "Wait... what's that light?"
        duckView.needsDisplay = true
    }

    func updateUfoSketch() {
        guard let screen = NSScreen.main else { return }
        ufoTicks += 1

        switch ufoPhase {
        case .none:
            break

        case .ufoArriving:
            guard let uView = ufoView else { return }
            let targetUfoX: CGFloat = 160
            if uView.ufoX < targetUfoX {
                uView.ufoX = min(uView.ufoX + 10.0, targetUfoX)
                uView.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.4) * 3.0
                uView.needsDisplay = true
            } else {
                ufoPhase = .tractorBeam
                ufoTicks = 0
                uView.showTractorBeam = true
                uView.beamPulse = 0
                uView.needsDisplay = true
                duckView.speechText = "Uh oh—tractor beam!"
            }

        case .tractorBeam:
            ufoView?.showTractorBeam = true
            ufoView?.beamPulse += 0.35
            ufoView?.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.35) * 2.5
            ufoView?.needsDisplay = true
            duckView.duckLiftY = min(duckView.duckLiftY + 1.2, 16)

            if ufoTicks >= 16 {
                ufoPhase = .ascendingIntoUfo
                ufoTicks = 0
                duckView.speechText = "Beam me—no, don't!"
            }

        case .ascendingIntoUfo:
            ufoView?.showTractorBeam = true
            ufoView?.beamPulse += 0.45
            ufoView?.needsDisplay = true
            duckView.duckLiftY += 7.5
            duckView.duckSpinAngle += 14

            if duckView.duckLiftY >= 105 {
                ufoPhase = .flyingAway
                ufoTicks = 0
                duckView.speechText = nil
                window.alphaValue = 0.0
                ufoView?.showTractorBeam = false
                ufoView?.needsDisplay = true
            }

        case .flyingAway:
            guard let uWin = ufoWindow, let uView = ufoView else { return }
            var uOrigin = uWin.frame.origin
            uOrigin.x += 15.0
            uOrigin.y += 5.5
            uWin.setFrameOrigin(uOrigin)
            uView.ufoY += 1.5
            uView.needsDisplay = true

            if uOrigin.x > screen.frame.maxX + 80 || uOrigin.y > screen.frame.maxY + 80 {
                ufoPhase = .away
                ufoTicks = 0
                dismissUfoWindow()
            }

        case .away:
            if ufoTicks >= 65 {
                ufoPhase = .ufoReturning
                ufoTicks = 0

                let entryX = min(max(savedLocationBeforeUfo.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let entryY = min(max(savedLocationBeforeUfo.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                savedLocationBeforeUfo = NSPoint(x: entryX, y: entryY)

                let uWin = NSWindow(
                    contentRect: NSRect(x: entryX, y: entryY + 65, width: 320, height: 195),
                    styleMask: [.borderless],
                    backing: .buffered,
                    defer: false
                )
                uWin.isOpaque = false
                uWin.backgroundColor = .clear
                uWin.hasShadow = false
                uWin.level = NSWindow.Level(rawValue: window.level.rawValue + 1)
                uWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
                uWin.ignoresMouseEvents = true

                let uView = UfoOverlayView(frame: NSRect(x: 0, y: 0, width: 320, height: 195))
                uView.showTractorBeam = false
                uView.ufoX = -50
                uView.ufoY = 148
                uView.fadeAlpha = 1.0
                uWin.contentView = uView
                uWin.orderFront(nil)

                ufoWindow = uWin
                ufoView = uView
            }

        case .ufoReturning:
            guard let uView = ufoView else { return }
            let targetUfoX: CGFloat = 160
            if uView.ufoX < targetUfoX {
                uView.ufoX = min(uView.ufoX + 11.0, targetUfoX)
                uView.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.4) * 3.0
                uView.needsDisplay = true
            } else {
                ufoPhase = .droppingOff
                ufoTicks = 0
                window.setFrameOrigin(savedLocationBeforeUfo)
                window.alphaValue = 1.0
                duckView.duckLiftY = 105
                duckView.duckSpinAngle = 0
                duckView.speechText = nil
                uView.showTractorBeam = true
                uView.beamPulse = 0
                uView.needsDisplay = true
            }

        case .droppingOff:
            ufoView?.showTractorBeam = true
            ufoView?.beamPulse += 0.35
            ufoView?.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.35) * 2.0
            ufoView?.needsDisplay = true

            duckView.duckLiftY = max(0, duckView.duckLiftY - 7.5)
            duckView.duckSpinAngle = sin(CGFloat(ufoTicks) * 0.5) * 8.0

            if duckView.duckLiftY <= 0 {
                ufoPhase = .returningLimping
                ufoTicks = 0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                duckView.isLimping = true
                duckView.limpPhase = 0
                duckView.speechText = ufoRefusalLines.randomElement()
                ufoView?.showTractorBeam = false
                ufoView?.needsDisplay = true
            }

        case .returningLimping:
            if let uWin = ufoWindow {
                var uOrigin = uWin.frame.origin
                uOrigin.x += 16.0
                uOrigin.y += 5.0
                uWin.setFrameOrigin(uOrigin)
                if uOrigin.x > screen.frame.maxX + 80 {
                    dismissUfoWindow()
                }
            }

            duckView.isLimping = true
            duckView.limpPhase += 0.32
            if ufoTicks % 4 == 0 {
                duckView.step += 1
            }

            if ufoTicks >= 55 {
                cancelUfoIfNeeded()
                scheduleBubbleHide(after: 4.5)
            }
        }

        duckView.needsDisplay = true
    }
}
