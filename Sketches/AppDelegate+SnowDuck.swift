import Cocoa

extension AppDelegate {
    func startSnowDuckSketch() {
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

        duckView.facingRight = true
        snowDuckPhase = .hutAppearing
        snowDuckTicks = 0
        duckView.showHut = true
        duckView.hutSlideX = 150
        duckView.snowPileHeight = 0
        duckView.showSnowmanFeatures = false
        duckView.snowDuckParticles = []
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "Hm... that hut looks really snowy!"
        duckView.needsDisplay = true
    }

    func cancelSnowDuckIfNeeded() {
        guard snowDuckPhase != .none else { return }
        snowDuckPhase = .none
        snowDuckTicks = 0
        duckView.showHut = false
        duckView.hutSlideX = 150
        duckView.snowPileHeight = 0
        duckView.showSnowmanFeatures = false
        duckView.snowDuckParticles = []
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = nil
    }

    func updateSnowDuckSketch() {
        snowDuckTicks += 1

        switch snowDuckPhase {
        case .none:
            break

        case .hutAppearing:
            duckView.hutSlideX = max(0, duckView.hutSlideX - 10)
            if snowDuckTicks >= 20 {
                snowDuckPhase = .snowFalling
                snowDuckTicks = 0
                duckView.speechText = "Oh no... that snow looks VERY unstable!"
                var particles: [SnowDuckParticle] = []
                for _ in 0..<30 {
                    particles.append(SnowDuckParticle(
                        x: CGFloat.random(in: 195...265),
                        y: CGFloat.random(in: 90...130),
                        vx: CGFloat.random(in: -3.0...(-0.3)),
                        vy: 0,
                        size: CGFloat.random(in: 4.0...10.0)
                    ))
                }
                duckView.snowDuckParticles = particles
            }

        case .snowFalling:
            for idx in duckView.snowDuckParticles.indices {
                duckView.snowDuckParticles[idx].vy -= 0.42
                duckView.snowDuckParticles[idx].x += duckView.snowDuckParticles[idx].vx
                duckView.snowDuckParticles[idx].y += duckView.snowDuckParticles[idx].vy
                if duckView.snowDuckParticles[idx].y < 8 {
                    duckView.snowDuckParticles[idx].y = 8
                    duckView.snowDuckParticles[idx].vy = 0
                    duckView.snowDuckParticles[idx].vx = 0
                }
            }
            duckView.snowPileHeight = min(65, CGFloat(snowDuckTicks) * 1.85)

            if snowDuckTicks >= 36 {
                snowDuckPhase = .snowmanHead
                snowDuckTicks = 0
                duckView.snowDuckParticles = []
                duckView.snowPileHeight = 65
                duckView.showSnowmanFeatures = true
                duckView.duckLiftY = 0
                duckView.speechText = "Am I... a snowman?? *muffled quack*"
            }

        case .snowmanHead:
            if snowDuckTicks <= 10 {
                duckView.duckLiftY = min(CGFloat(snowDuckTicks) * 2.2, 22)
            }
            if snowDuckTicks >= 42 {
                snowDuckPhase = .shakeOff
                snowDuckTicks = 0
                duckView.speechText = nil
                var particles: [SnowDuckParticle] = []
                for _ in 0..<40 {
                    let angle = CGFloat.random(in: 0.1...3.0)
                    let speed = CGFloat.random(in: 3.5...9.5)
                    particles.append(SnowDuckParticle(
                        x: CGFloat.random(in: 120...200),
                        y: CGFloat.random(in: 10...42),
                        vx: cos(angle) * speed,
                        vy: sin(angle) * speed,
                        size: CGFloat.random(in: 4.0...9.0)
                    ))
                }
                duckView.snowDuckParticles = particles
            }

        case .shakeOff:
            duckView.duckSpinAngle = sin(CGFloat(snowDuckTicks) * 1.5) * 20.0
            duckView.snowPileHeight = max(0, 65 - CGFloat(snowDuckTicks) * 3.0)
            duckView.showSnowmanFeatures = snowDuckTicks < 8

            for idx in duckView.snowDuckParticles.indices {
                duckView.snowDuckParticles[idx].x += duckView.snowDuckParticles[idx].vx
                duckView.snowDuckParticles[idx].y += duckView.snowDuckParticles[idx].vy
                duckView.snowDuckParticles[idx].vy -= 0.48
                duckView.snowDuckParticles[idx].vx *= 0.93
            }

            if snowDuckTicks >= 26 {
                cancelSnowDuckIfNeeded()
                duckView.speechText = "BRRRR! Never walking near huts again!"
                scheduleBubbleHide(after: 3.5)
            }
        }

        duckView.needsDisplay = true
    }
}
