import Cocoa

extension AppDelegate {
    func startSnowballChaseSketch() {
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
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 60), bounds.maxX - 380)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)
        savedLocationBeforeSnowball = frame.origin

        duckView.facingRight = false
        snowballChasePhase = .snowballApproaching
        snowballChaseTicks = 0
        duckView.showSnowball = true
        duckView.duckInsideSnowball = false
        duckView.snowballX = 500
        duckView.snowballRollAngle = 0
        duckView.snowClumpParticles = []
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "Is that... a GIANT SNOWBALL?!"
        duckView.needsDisplay = true
    }

    func cancelSnowballChaseIfNeeded() {
        guard snowballChasePhase != .none else { return }
        snowballChasePhase = .none
        snowballChaseTicks = 0
        duckView.showSnowball = false
        duckView.duckInsideSnowball = false
        duckView.snowballX = 400
        duckView.snowballRollAngle = 0
        duckView.snowClumpParticles = []
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = nil
        window.alphaValue = 1.0
    }

    func updateSnowballChaseSketch() {
        guard let screen = NSScreen.main else { return }
        snowballChaseTicks += 1

        switch snowballChasePhase {
        case .none:
            break

        case .snowballApproaching:
            duckView.snowballX = max(280, 500 - CGFloat(snowballChaseTicks) * 5.5)
            duckView.snowballRollAngle -= 0.12
            if snowballChaseTicks >= 40 {
                snowballChasePhase = .runningAway
                snowballChaseTicks = 0
                duckView.speechText = "RUN! RUN! RUN!"
            }

        case .runningAway:
            duckView.snowballX = max(163, 280 - CGFloat(snowballChaseTicks) * 3.9)
            duckView.snowballRollAngle -= 0.18
            duckView.step += 1
            if snowballChaseTicks % 2 == 0 {
                var origin = window.frame.origin
                origin.x -= 4
                window.setFrameOrigin(origin)
            }
            if snowballChaseTicks >= 30 {
                snowballChasePhase = .sweptUp
                snowballChaseTicks = 0
                duckView.duckInsideSnowball = true
                duckView.snowballX = 163
                duckView.speechText = "NOT THE DUCK! NOT THE DUCK!"
            }

        case .sweptUp:
            duckView.snowballRollAngle -= 0.20
            if snowballChaseTicks >= 15 {
                snowballChasePhase = .rollingOffScreen
                snowballChaseTicks = 0
                duckView.speechText = nil
            }

        case .rollingOffScreen:
            duckView.snowballRollAngle -= 0.22
            var origin = window.frame.origin
            origin.x += 10
            window.setFrameOrigin(origin)
            if origin.x > screen.frame.maxX + 20 || snowballChaseTicks >= 50 {
                snowballChasePhase = .returning
                snowballChaseTicks = 0
                duckView.showSnowball = false
                duckView.duckInsideSnowball = false
                duckView.snowballX = 400
                duckView.snowballRollAngle = 0

                let returnX = screen.visibleFrame.minX - 280
                let returnY = min(max(savedLocationBeforeSnowball.y,
                                      screen.visibleFrame.minY + 20),
                                   screen.visibleFrame.maxY - 235)
                window.setFrameOrigin(NSPoint(x: returnX, y: returnY))
                window.alphaValue = 1.0
                duckView.facingRight = true

                var clumps: [SnowDuckParticle] = []
                for _ in 0..<12 {
                    clumps.append(SnowDuckParticle(
                        x: CGFloat.random(in: 118...198),
                        y: CGFloat.random(in: 24...70),
                        vx: 0, vy: 0,
                        size: CGFloat.random(in: 5.0...12.0)
                    ))
                }
                duckView.snowClumpParticles = clumps
                duckView.speechText = "*quack* ...Never. Again."
            }

        case .returning:
            duckView.step += 1
            var origin = window.frame.origin
            origin.x += 5
            window.setFrameOrigin(origin)
            let targetX = min(max(savedLocationBeforeSnowball.x,
                                   screen.visibleFrame.minX + 20),
                               screen.visibleFrame.maxX - 340)
            if origin.x >= targetX || snowballChaseTicks >= 50 {
                window.setFrameOrigin(NSPoint(x: targetX, y: window.frame.origin.y))
                snowballChasePhase = .shakingOff
                snowballChaseTicks = 0
                duckView.speechText = "BRRRR! Cold snow everywhere!"
                let cx: CGFloat = 160
                for idx in duckView.snowClumpParticles.indices {
                    let dx = duckView.snowClumpParticles[idx].x - cx
                    let dy = duckView.snowClumpParticles[idx].y - 42
                    let dist = max(1, sqrt(dx * dx + dy * dy))
                    let speed = CGFloat.random(in: 4.0...9.5)
                    duckView.snowClumpParticles[idx].vx = (dx / dist) * speed
                    duckView.snowClumpParticles[idx].vy = (dy / dist) * speed
                }
            }

        case .shakingOff:
            duckView.duckSpinAngle = sin(CGFloat(snowballChaseTicks) * 1.6) * 18.0
            for idx in duckView.snowClumpParticles.indices {
                duckView.snowClumpParticles[idx].x += duckView.snowClumpParticles[idx].vx
                duckView.snowClumpParticles[idx].y += duckView.snowClumpParticles[idx].vy
                duckView.snowClumpParticles[idx].vy -= 0.42
                duckView.snowClumpParticles[idx].vx *= 0.91
            }
            if snowballChaseTicks >= 22 {
                cancelSnowballChaseIfNeeded()
                duckView.speechText = "BRRRR! Cold snow everywhere!"
                scheduleBubbleHide(after: 3.0)
            }
        }

        duckView.needsDisplay = true
    }
}
