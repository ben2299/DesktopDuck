import Cocoa

extension AppDelegate {
    func startLeafPileSketch() {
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

        leafPilePhase = .leaping
        leafPileTicks = 0
        duckView.showLeafPile = true
        duckView.leafRustleTick = 0
        duckView.resetLeafParticles(centerX: 160, baseY: 16)
        duckView.duckLiftY = 18
        duckView.duckSpinAngle = -14
        duckView.speechText = "Wheeeeeeeee!"
        duckView.needsDisplay = true
    }

    func cancelLeafPileIfNeeded() {
        guard leafPilePhase != .none else { return }
        leafPilePhase = .none
        leafPileTicks = 0
        duckView.showLeafPile = false
        duckView.leafRustleTick = 0
        duckView.leafParticles.removeAll()
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
    }

    func updateLeafPileSketch() {
        leafPileTicks += 1

        switch leafPilePhase {
        case .none:
            break

        case .leaping:
            let progress = min(CGFloat(leafPileTicks) / 10.0, 1.0)
            duckView.duckLiftY = sin(progress * .pi) * 26.0
            duckView.duckSpinAngle = sin(progress * .pi * 2.0) * 18.0
            duckView.leafRustleTick = leafPileTicks

            for idx in duckView.leafParticles.indices {
                duckView.leafParticles[idx].angleDeg += sin(CGFloat(leafPileTicks + idx) * 0.6) * 2.5
                duckView.leafParticles[idx].yOffset = max(
                    1.0,
                    duckView.leafParticles[idx].yOffset + sin(CGFloat(leafPileTicks + idx * 2) * 0.5) * 0.8
                )
            }

            if leafPileTicks >= 10 {
                leafPilePhase = .rustling
                leafPileTicks = 0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
            }

        case .rustling:
            duckView.leafRustleTick += 1
            duckView.duckLiftY = sin(CGFloat(leafPileTicks) * 0.9) * 3.5
            duckView.duckSpinAngle = cos(CGFloat(leafPileTicks) * 0.8) * 6.0
            if leafPileTicks % 3 == 0 {
                duckView.step += 1
            }

            for idx in duckView.leafParticles.indices {
                let jitterX = sin(CGFloat(leafPileTicks * 2 + idx)) * 1.4
                let jitterY = cos(CGFloat(leafPileTicks * 2 + idx * 3)) * 1.2
                duckView.leafParticles[idx].xOffset += jitterX
                duckView.leafParticles[idx].yOffset = max(1.0, duckView.leafParticles[idx].yOffset + jitterY)
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel * 0.35
            }

            if leafPileTicks >= 28 {
                leafPilePhase = .exiting
                leafPileTicks = 0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                duckView.speechText = nil
                let dirSign: CGFloat = duckView.facingRight ? 1.0 : -1.0
                for idx in duckView.leafParticles.indices {
                    duckView.leafParticles[idx].vx = CGFloat.random(in: -2.0...5.5) * dirSign + CGFloat.random(in: -1.5...1.5)
                    duckView.leafParticles[idx].vy = CGFloat.random(in: 2.2...6.8)
                    duckView.leafParticles[idx].angularVel = CGFloat.random(in: -14.0...14.0)
                }
            }

        case .exiting:
            duckView.leafRustleTick += 1
            var origin = window.frame.origin
            origin.x += (duckView.facingRight ? 3.5 : -3.5)
            window.setFrameOrigin(origin)
            duckView.step += 1

            let gravity: CGFloat = 0.55
            let floorY: CGFloat = 1.0
            for idx in duckView.leafParticles.indices {
                duckView.leafParticles[idx].xOffset += duckView.leafParticles[idx].vx
                duckView.leafParticles[idx].yOffset += duckView.leafParticles[idx].vy
                duckView.leafParticles[idx].vy -= gravity
                duckView.leafParticles[idx].vx *= 0.96
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel

                if duckView.leafParticles[idx].yOffset <= floorY {
                    duckView.leafParticles[idx].yOffset = floorY
                    if abs(duckView.leafParticles[idx].vy) > 1.0 {
                        duckView.leafParticles[idx].vy = abs(duckView.leafParticles[idx].vy) * 0.45
                        duckView.leafParticles[idx].vx *= 0.75
                        duckView.leafParticles[idx].angularVel *= 0.65
                    } else {
                        duckView.leafParticles[idx].vy = 0
                        duckView.leafParticles[idx].vx = 0
                        duckView.leafParticles[idx].angularVel = 0
                    }
                }
            }

            if leafPileTicks >= 16 {
                cancelLeafPileIfNeeded()
            }
        }

        duckView.needsDisplay = true
    }
}
