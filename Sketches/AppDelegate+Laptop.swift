import Cocoa

extension AppDelegate {
    func startLaptopSketch() {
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

        laptopPhase = .typing
        laptopTicks = 0
        duckView.speechText = nil
        duckView.isTypingLaptop = true
        duckView.typingTick = 0
        duckView.needsDisplay = true
    }

    func updateLaptopSketch() {
        guard laptopPhase == .typing else { return }
        laptopTicks += 1
        duckView.typingTick = laptopTicks

        if laptopTicks >= laptopDurationTicks {
            cancelLaptopIfNeeded()
        }

        duckView.needsDisplay = true
    }
}
