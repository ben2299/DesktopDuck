import Cocoa

extension AppDelegate {
    func pickRandomHat() {
        let candidates = Hat.wearables.filter { $0 != duckView.currentHat }
        duckView.currentHat = candidates.randomElement() ?? .beanie
        duckView.needsDisplay = true
    }

    func scheduleBubbleHide(after delay: TimeInterval) {
        hideBubbleTimer?.invalidate()
        hideBubbleTimer = Timer.scheduledTimer(withTimeInterval: delay, repeats: false) { [weak self] _ in
            guard let self = self, !self.duckView.isDragging else { return }
            self.duckView.speechText = nil
            self.duckView.isExhausted = false
            self.duckView.isLimping = false
            self.duckView.needsDisplay = true
        }
    }

    func deliverHurtSpeech() {
        let pool = hurtQuotes.filter { $0 != lastHurtQuote }
        let chosen = pool.randomElement() ?? hurtQuotes[0]
        lastHurtQuote = chosen
        duckView.speechText = chosen
        duckView.needsDisplay = true
        hideBubbleTimer?.invalidate()
    }

    @objc func deliverSpeech() {
        let pool = quotes.filter { $0 != lastQuote }
        let chosen = pool.randomElement() ?? quotes[0]
        lastQuote = chosen
        duckView.speechText = chosen
        duckView.needsDisplay = true
        scheduleBubbleHide(after: 7.0)
    }

    func startScheduledSketch() {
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
        let allSketches = ["romance", "lightsaber", "yoda", "laptop", "leafpile",
                           "lemonade", "footprints", "shield", "snowduck", "snowballchase", "ufo",
                           "autumnleaves"]
        let now = Date()
        let available = allSketches.filter { name in
            guard let last = lastSketchRunAt[name] else { return true }
            return now.timeIntervalSince(last) >= sketchCooldown
        }
        guard let chosen = available.randomElement() else { return }
        lastSketchRunAt[chosen] = now
        runDemoSketch(named: chosen)
    }

    func runDemoSketch(named name: String) {
        switch name.lowercased() {
        case "ufo":               startUfoSketch()
        case "shield":            startShieldThrowSketch()
        case "romance":           startRomanceSketch()
        case "lightsaber":        startLightsaberSketch()
        case "yoda":              startYodaSketch()
        case "laptop":            startLaptopSketch()
        case "leafpile":          startLeafPileSketch()
        case "lemonade":          startLemonadeStandSketch()
        case "footprints":        startFootprintTrailSketch()
        case "snowduck":          startSnowDuckSketch()
        case "snowballchase":     startSnowballChaseSketch()
        case "autumnleaves":      startAutumnLeavesSketch()
        default:                  break
        }
    }

    func updatePosition() {
        if duckView.isDragging {
            return
        }

        if duckView.paperBall != nil {
            updatePaperBall()
            duckView.needsDisplay = true
            return
        }

        if ufoPhase != .none {
            updateUfoSketch()
            return
        }

        if shieldPhase != .none {
            updateShieldThrowSketch()
            return
        }

        if romancePhase != .none {
            updateRomanceSketch()
            return
        }

        if lightsaberPhase != .none {
            updateLightsaberSketch()
            return
        }

        if yodaPhase != .none {
            updateYodaSketch()
            return
        }

        if laptopPhase != .none {
            updateLaptopSketch()
            return
        }

        if leafPilePhase != .none {
            updateLeafPileSketch()
            return
        }

        if lemonadePhase != .none {
            updateLemonadeStandSketch()
            return
        }

        if snowDuckPhase != .none {
            updateSnowDuckSketch()
            return
        }

        if snowballChasePhase != .none {
            updateSnowballChaseSketch()
            return
        }

        if autumnLeavesPhase != .none {
            updateAutumnLeavesSketch()
            switch autumnLeavesPhase {
            case .noticing, .excited, .running, .jumping, .submerging, .submerged:
                return
            default:
                break
            }
        }

        checkIdleAndLobPaperBallIfNeeded()
        if duckView.paperBall != nil {
            duckView.needsDisplay = true
            return
        }

        guard let screen = NSScreen.main else { return }
        let bounds = screen.visibleFrame
        let minX = bounds.minX + 10
        let maxX = bounds.maxX - 330
        let minY = bounds.minY + 10
        let maxY = bounds.maxY - 230

        var frame = window.frame
        var bounced = false

        if frame.origin.x < minX {
            frame.origin.x = minX
            dx = abs(dx)
            bounced = true
        } else if frame.origin.x > maxX {
            frame.origin.x = maxX
            dx = -abs(dx)
            bounced = true
        }

        if frame.origin.y < minY {
            frame.origin.y = minY
            dy = abs(dy)
            bounced = true
        } else if frame.origin.y > maxY {
            frame.origin.y = maxY
            dy = -abs(dy)
            bounced = true
        }

        if !bounced && Double.random(in: 0...1) < 0.03 {
            dx = CGFloat.random(in: -3.5...3.5)
            dy = CGFloat.random(in: -2.5...2.5)
            if abs(dx) < 0.8 { dx = (dx >= 0 ? 1 : -1) * 1.2 }
        }

        var didStep = false
        if duckView.speechText == nil && Double.random(in: 0...1) > 0.2 {
            frame.origin.x += dx
            frame.origin.y += dy
            duckView.step += 1
            didStep = true
        }

        if abs(dx) > 0.2 {
            duckView.facingRight = dx > 0
        }

        window.setFrame(frame, display: true)
        duckView.needsDisplay = true

        if didStep && trailPhase == .walkingTrail {
            dropNextTrailFootprint()
        }
    }
}
