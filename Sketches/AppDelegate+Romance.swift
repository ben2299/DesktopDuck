import Cocoa

extension AppDelegate {
    func startRomanceSketch() {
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

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 340)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        romancePhase = .entering
        phaseTicks = 0
        didFallInLove = false
        duckView.facingRight = true
        duckView.showFemaleDuck = true
        duckView.femaleOffsetX = 245
        duckView.femaleFacingRight = false
        duckView.femaleSpeechText = nil
        duckView.showHearts = false
        duckView.isCrying = false
        duckView.tearPhase = 0
        duckView.speechText = "Whoa... who is that?!"
        duckView.needsDisplay = true
    }

    func updateRomanceSketch() {
        guard let screen = NSScreen.main else { return }
        phaseTicks += 1

        switch romancePhase {
        case .none:
            break

        case .entering:
            if duckView.femaleOffsetX > 165 {
                duckView.femaleOffsetX -= 3.0
                duckView.femaleStep += 1
            } else {
                romancePhase = .impressing
                phaseTicks = 0
                duckView.speechText = pickupLines.randomElement()
            }

        case .impressing:
            if phaseTicks < 32 {
                duckView.showHearts = true
            }
            duckView.heartPhase += 0.35
            if phaseTicks % 10 == 0 {
                pickRandomHat()
                duckView.step += 1
            }

            if phaseTicks == 32 {
                didFallInLove = Double.random(in: 0...1) < 0.65
                if didFallInLove {
                    duckView.showHearts = true
                    duckView.femaleSpeechText = "Ooh, nice hat! Let's go!"
                } else {
                    duckView.showHearts = false
                    duckView.femaleSpeechText = "Um, no thanks. Bye!"
                }
            }

            if phaseTicks >= 55 {
                duckView.femaleSpeechText = nil
                phaseTicks = 0
                if didFallInLove {
                    romancePhase = .accepted
                    savedLocationBeforeExit = window.frame.origin
                    duckView.speechText = "Back in 2!"
                } else {
                    romancePhase = .rejected
                    savedLocationBeforeExit = window.frame.origin
                    duckView.femaleFacingRight = true
                    duckView.facingRight = false
                    duckView.isCrying = true
                    duckView.tearPhase = 0
                    duckView.speechText = rejectionLines.randomElement()
                }
            }

        case .accepted:
            duckView.facingRight = true
            duckView.femaleFacingRight = true
            duckView.step += 1
            duckView.femaleStep += 1
            duckView.heartPhase += 0.35

            var origin = window.frame.origin
            origin.x += 5.0
            window.setFrameOrigin(origin)

            if origin.x > screen.frame.maxX + 20 {
                romancePhase = .away
                phaseTicks = 0
                window.alphaValue = 0.0
                duckView.speechText = nil
                duckView.showFemaleDuck = false
                duckView.showHearts = false
            }

        case .away:
            if phaseTicks >= 190 {
                romancePhase = .returning
                phaseTicks = 0
                let entryX = screen.frame.maxX - 10
                window.setFrameOrigin(NSPoint(x: entryX, y: savedLocationBeforeExit.y))
                window.alphaValue = 1.0
                duckView.facingRight = false
                duckView.speechText = nil
            }

        case .returning:
            let targetX = min(savedLocationBeforeExit.x, screen.visibleFrame.maxX - 340)
            var origin = window.frame.origin
            if origin.x > targetX {
                origin.x -= 4.5
                window.setFrameOrigin(origin)
                duckView.step += 1
            } else {
                romancePhase = .none
                phaseTicks = 0
                didFallInLove = false
                duckView.speechText = theOneLines.randomElement()
                scheduleBubbleHide(after: 6.0)
            }

        case .rejected:
            duckView.tearPhase += 0.14
            if duckView.femaleOffsetX < 330 {
                duckView.femaleOffsetX += 4.5
                duckView.femaleStep += 1
            } else {
                duckView.showFemaleDuck = false
                romancePhase = .cryingOffScreen
                phaseTicks = 0
                cryExitDirection = -1.0
                duckView.facingRight = false
                duckView.speechText = "Wahhh... *sob sob*"
            }

        case .cryingOffScreen:
            duckView.isCrying = true
            duckView.tearPhase += 0.16
            duckView.step += 1

            var origin = window.frame.origin
            origin.x += cryExitDirection * 4.2
            window.setFrameOrigin(origin)

            if origin.x < screen.frame.minX - 340 || origin.x > screen.frame.maxX + 20 {
                romancePhase = .heartbrokenAway
                phaseTicks = 0
                window.alphaValue = 0.0
                duckView.speechText = nil
                duckView.isCrying = false
                duckView.tearPhase = 0
            }

        case .heartbrokenAway:
            if phaseTicks >= 190 {
                romancePhase = .returningFromHeartbreak
                phaseTicks = 0
                let targetX = min(max(savedLocationBeforeExit.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let targetY = min(max(savedLocationBeforeExit.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                savedLocationBeforeExit = NSPoint(x: targetX, y: targetY)
                let entryX = screen.frame.minX - 10
                window.setFrameOrigin(NSPoint(x: entryX, y: targetY))
                window.alphaValue = 1.0
                duckView.isCrying = false
                duckView.tearPhase = 0
                duckView.facingRight = true
                duckView.speechText = nil
            }

        case .returningFromHeartbreak:
            duckView.facingRight = true
            var origin = window.frame.origin
            if origin.x < savedLocationBeforeExit.x {
                origin.x = min(origin.x + 4.5, savedLocationBeforeExit.x)
                window.setFrameOrigin(origin)
                duckView.step += 1
            } else {
                romancePhase = .none
                phaseTicks = 0
                didFallInLove = false
                duckView.isCrying = false
                duckView.tearPhase = 0
                duckView.speechText = overHeartbreakLines.randomElement()
                scheduleBubbleHide(after: 6.0)
            }
        }

        duckView.needsDisplay = true
    }
}
