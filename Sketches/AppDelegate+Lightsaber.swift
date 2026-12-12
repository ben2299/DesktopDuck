import Cocoa

extension AppDelegate {
    func startLightsaberSketch() {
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

        lightsaberPhase = .entering
        duelTicks = 0
        duckView.facingRight = true
        duckView.showVader = true
        duckView.vaderOffsetX = 245
        duckView.vaderFacingRight = false
        duckView.vaderSpeechText = "Come to the dark side..."
        duckView.duckSaberAngle = -0.55
        duckView.vaderSaberAngle = 2.55
        duckView.showClashSpark = false
        duckView.speechText = "En garde, Vader!"
        duckView.needsDisplay = true
    }

    func updateLightsaberSketch() {
        duelTicks += 1

        switch lightsaberPhase {
        case .none:
            break

        case .entering:
            if duckView.vaderOffsetX > 162 {
                duckView.vaderOffsetX -= 3.5
                duckView.vaderStep += 1
            } else {
                lightsaberPhase = .dueling
                duelTicks = 0
                duckView.vaderSpeechText = nil
                duckView.speechText = "Feel my blue quack!"
            }

        case .dueling:
            let swingPhase = CGFloat(duelTicks) * 0.45
            let isSwinging = sin(swingPhase) > 0.15

            if isSwinging {
                duckView.duckSaberAngle = 0.25
                duckView.vaderSaberAngle = 2.85
                duckView.showClashSpark = (duelTicks % 3 != 0)
                duckView.clashSparkCenter = NSPoint(x: 158, y: 56)
                duckView.step += 1
                duckView.vaderStep += 1
            } else {
                duckView.duckSaberAngle = -0.65
                duckView.vaderSaberAngle = 2.25
                duckView.showClashSpark = false
            }

            if duelTicks == 24 {
                duckView.vaderSpeechText = "Impressive..."
                duckView.speechText = nil
            }

            if duelTicks >= 48 {
                lightsaberPhase = .finishing
                duelTicks = 0
                duckView.showClashSpark = false
                duckView.vaderFacingRight = true
                duckView.vaderSpeechText = "I will return!"
            }

        case .finishing:
            if duckView.vaderOffsetX < 330 {
                duckView.vaderOffsetX += 5.0
                duckView.vaderStep += 1
            } else {
                duckView.showVader = false
                duckView.vaderSpeechText = nil
                lightsaberPhase = .none
                duelTicks = 0
                duckView.speechText = duelVictoryLines.randomElement()
                scheduleBubbleHide(after: 5.5)
            }
        }

        duckView.needsDisplay = true
    }
}
