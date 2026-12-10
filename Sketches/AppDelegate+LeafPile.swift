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
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 340)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        leafPilePhase = .pileAppearing
        leafPileTicks = 0
        leafPilePeekCount = 0
        duckView.showLeafPile = true
        duckView.leafMoundDensity = 0.0
        duckView.duckHiddenInPile = false
        duckView.leafRustleTick = 0
        duckView.resetLeafParticles(centerX: 160, baseY: 16)
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.needsDisplay = true
    }

    func cancelLeafPileIfNeeded() {
        guard leafPilePhase != .none else { return }
        leafPilePhase = .none
        leafPileTicks = 0
        leafPilePeekCount = 0
        duckView.showLeafPile = false
        duckView.leafRustleTick = 0
        duckView.leafParticles.removeAll()
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.duckHiddenInPile = false
        duckView.leafMoundDensity = 1.0
    }

    func updateLeafPileSketch() {
        leafPileTicks += 1

        switch leafPilePhase {
        case .none:
            break

        case .pileAppearing:
            duckView.leafMoundDensity = min(1.0, CGFloat(leafPileTicks) / 20.0)
            for idx in duckView.leafParticles.indices {
                duckView.leafParticles[idx].angleDeg += sin(CGFloat(leafPileTicks + idx) * 0.6) * 2.5
                duckView.leafParticles[idx].yOffset = max(
                    1.0,
                    duckView.leafParticles[idx].yOffset + sin(CGFloat(leafPileTicks + idx * 2) * 0.5) * 0.8
                )
            }
            if leafPileTicks >= 22 {
                leafPilePhase = .spotting
                leafPileTicks = 0
            }

        case .spotting:
            duckView.duckSpinAngle = sin(CGFloat(leafPileTicks) * 1.1) * 5.0
            if leafPileTicks >= 18 {
                leafPilePhase = .running
                leafPileTicks = 0
                duckView.duckSpinAngle = 0
            }

        case .running:
            if leafPileTicks % 2 == 0 { duckView.step += 1 }
            duckView.duckLiftY = sin(CGFloat(leafPileTicks) * 1.6) * 3.0
            if leafPileTicks >= 14 {
                leafPilePhase = .leaping
                leafPileTicks = 0
                duckView.duckLiftY = 0
                duckView.speechText = "Wheeeeeee!"
            }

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
                duckView.duckHiddenInPile = true
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                duckView.speechText = nil
            }

        case .rustling:
            duckView.leafRustleTick += 1
            if leafPileTicks % 3 == 0 { duckView.step += 1 }
            for idx in duckView.leafParticles.indices {
                let jitterX = sin(CGFloat(leafPileTicks * 2 + idx)) * 1.4
                let jitterY = cos(CGFloat(leafPileTicks * 2 + idx * 3)) * 1.2
                duckView.leafParticles[idx].xOffset += jitterX
                duckView.leafParticles[idx].yOffset = max(1.0, duckView.leafParticles[idx].yOffset + jitterY)
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel * 0.35
            }
            if leafPileTicks >= 30 {
                leafPilePhase = .peeking
                leafPileTicks = 0
                leafPilePeekCount = 0
            }

        case .peeking:
            let cycleLength = 22
            let cyclePos = leafPileTicks % cycleLength
            let peekTicks = 11

            if cyclePos == 0 && leafPileTicks > 0 {
                leafPilePeekCount += 1
            }
            if leafPilePeekCount >= 3 {
                leafPilePhase = .scattering
                leafPileTicks = 0
                duckView.duckHiddenInPile = true
                duckView.duckLiftY = 0
                let dirSign: CGFloat = duckView.facingRight ? 1.0 : -1.0
                for idx in duckView.leafParticles.indices {
                    duckView.leafParticles[idx].vx = CGFloat.random(in: -2.0...5.5) * dirSign + CGFloat.random(in: -1.5...1.5)
                    duckView.leafParticles[idx].vy = CGFloat.random(in: 2.2...6.8)
                    duckView.leafParticles[idx].angularVel = CGFloat.random(in: -14.0...14.0)
                }
                break
            }

            if cyclePos < peekTicks {
                duckView.duckHiddenInPile = false
                let peekProgress = CGFloat(cyclePos) / CGFloat(peekTicks)
                duckView.duckLiftY = -40.0 + 20.0 * peekProgress
            } else {
                let sinkProgress = CGFloat(cyclePos - peekTicks) / CGFloat(cycleLength - peekTicks)
                duckView.duckLiftY = -20.0 - 20.0 * sinkProgress
                if cyclePos >= cycleLength - 1 {
                    duckView.duckHiddenInPile = true
                }
            }

        case .scattering:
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
            duckView.leafMoundDensity = max(0.0, 1.0 - CGFloat(leafPileTicks) / 20.0)
            if leafPileTicks >= 22 {
                leafPilePhase = .burstingOut
                leafPileTicks = 0
                duckView.duckHiddenInPile = false
                duckView.leafMoundDensity = 0.0
                duckView.speechText = "Best pile EVER!"
                for idx in duckView.leafParticles.indices {
                    duckView.leafParticles[idx].vx = CGFloat.random(in: -4.0...4.0)
                    duckView.leafParticles[idx].vy = CGFloat.random(in: 3.0...8.0)
                    duckView.leafParticles[idx].angularVel = CGFloat.random(in: -14.0...14.0)
                }
            }

        case .burstingOut:
            let progress = min(CGFloat(leafPileTicks) / 14.0, 1.0)
            duckView.duckLiftY = sin(progress * .pi) * 25.0
            duckView.duckSpinAngle = sin(progress * .pi * 2.0) * 15.0
            duckView.step += 1
            let gravity: CGFloat = 0.4
            let floorY: CGFloat = 1.0
            for idx in duckView.leafParticles.indices {
                duckView.leafParticles[idx].xOffset += duckView.leafParticles[idx].vx
                duckView.leafParticles[idx].yOffset += duckView.leafParticles[idx].vy
                duckView.leafParticles[idx].vy -= gravity
                duckView.leafParticles[idx].vx *= 0.96
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel
                if duckView.leafParticles[idx].yOffset <= floorY {
                    duckView.leafParticles[idx].yOffset = floorY
                    if abs(duckView.leafParticles[idx].vy) > 0.8 {
                        duckView.leafParticles[idx].vy = abs(duckView.leafParticles[idx].vy) * 0.4
                        duckView.leafParticles[idx].vx *= 0.7
                        duckView.leafParticles[idx].angularVel *= 0.6
                    } else {
                        duckView.leafParticles[idx].vy = 0
                        duckView.leafParticles[idx].vx = 0
                        duckView.leafParticles[idx].angularVel = 0
                    }
                }
            }
            if leafPileTicks >= 20 {
                cancelLeafPileIfNeeded()
                scheduleBubbleHide(after: 2.5)
            }
        }

        duckView.needsDisplay = true
    }
}
