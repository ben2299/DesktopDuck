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

        leafPilePhase = .spotting
        leafPileTicks = 0
        leafPilePopCount = 0
        duckView.showLeafPile = true
        duckView.leafRustleTick = 0
        duckView.resetLeafParticles(centerX: 160, baseY: 16)
        duckView.strayLeaves = []
        duckView.leafPileHidingProgress = 0
        duckView.leafPileDispersal = 0
        duckView.leafOnHeadProgress = 0
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "LEAVES!!"
        duckView.needsDisplay = true
    }

    func cancelLeafPileIfNeeded() {
        guard leafPilePhase != .none else { return }
        leafPilePhase = .none
        leafPileTicks = 0
        leafPilePopCount = 0
        duckView.showLeafPile = false
        duckView.leafRustleTick = 0
        duckView.leafParticles.removeAll()
        duckView.strayLeaves.removeAll()
        duckView.leafPileHidingProgress = 0
        duckView.leafPileDispersal = 0
        duckView.leafOnHeadProgress = 0
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = nil
    }

    func updateLeafPileSketch() {
        leafPileTicks += 1

        switch leafPilePhase {
        case .none:
            break

        case .spotting:
            let prog = CGFloat(leafPileTicks) / 20.0
            duckView.duckLiftY = sin(prog * .pi * 3.0) * 10.0
            duckView.duckSpinAngle = sin(prog * .pi * 6.0) * 8.0

            if leafPileTicks == 10 {
                duckView.speechText = "LEAVES!!"
            }

            if leafPileTicks >= 20 {
                leafPilePhase = .jumping
                leafPileTicks = 0
                duckView.speechText = nil
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
            }

        case .jumping:
            // Accelerating run for first 12 ticks
            if leafPileTicks <= 12 {
                guard let screen = NSScreen.main else { break }
                let bounds = screen.visibleFrame
                var origin = window.frame.origin
                let speed: CGFloat = 1.8 + CGFloat(leafPileTicks) * 0.22
                let runDir: CGFloat = duckView.facingRight ? speed : -speed
                origin.x = min(max(origin.x + runDir, bounds.minX + 10), bounds.maxX - 330)
                window.setFrameOrigin(origin)
                duckView.step += 1
            }

            let arcProg = min(CGFloat(leafPileTicks) / 24.0, 1.0)
            duckView.duckLiftY = sin(arcProg * .pi) * 42.0
            duckView.duckSpinAngle = sin(arcProg * .pi * 2.0) * 28.0

            if leafPileTicks >= 24 {
                leafPilePhase = .scattering
                leafPileTicks = 0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                launchStrayLeaves()
            }

        case .scattering:
            duckView.leafPileHidingProgress = min(CGFloat(leafPileTicks) / 14.0, 1.0)

            updateStrayLeaves()

            let energy = max(0, 1.0 - CGFloat(leafPileTicks) / 20.0)
            for idx in duckView.leafParticles.indices {
                let jx = sin(CGFloat(leafPileTicks * 2 + idx)) * 2.0 * energy
                let jy = cos(CGFloat(leafPileTicks * 2 + idx * 3)) * 1.5 * energy
                duckView.leafParticles[idx].xOffset += jx
                duckView.leafParticles[idx].yOffset = max(1.0, duckView.leafParticles[idx].yOffset + jy)
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel * 0.4 * energy
            }

            if leafPileTicks >= 20 {
                leafPilePhase = .hiding
                leafPileTicks = 0
                duckView.leafPileHidingProgress = 1.0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
            }

        case .hiding:
            duckView.leafRustleTick += 1
            updateStrayLeaves()

            for idx in duckView.leafParticles.indices {
                duckView.leafParticles[idx].xOffset += sin(CGFloat(leafPileTicks + idx * 2)) * 0.35
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel * 0.05
            }

            if leafPileTicks == 14 {
                duckView.speechText = "Perfect hiding spot."
            }
            if leafPileTicks == 24 {
                duckView.speechText = nil
            }

            if leafPileTicks >= 26 {
                leafPilePhase = .poppingUp
                leafPileTicks = 0
                duckView.speechText = nil
            }

        case .poppingUp:
            duckView.leafRustleTick += 1
            // Head rises smoothly above the pile surface and returns
            let prog = CGFloat(leafPileTicks) / 20.0
            duckView.duckLiftY = sin(prog * .pi) * 32.0

            let surfaceEnergy = max(0, 1.0 - CGFloat(leafPileTicks) / 14.0)
            for idx in duckView.leafParticles.indices where duckView.leafParticles[idx].isFront {
                duckView.leafParticles[idx].xOffset += sin(CGFloat(leafPileTicks + idx)) * 1.0 * surfaceEnergy
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel * 0.15 * surfaceEnergy
            }
            updateStrayLeaves()

            if leafPileTicks == 10 && leafPilePopCount == 0 {
                duckView.speechText = "..."
            }

            if leafPileTicks >= 20 {
                leafPilePhase = .divingBack
                leafPileTicks = 0
                duckView.speechText = nil
                duckView.duckLiftY = 0
            }

        case .divingBack:
            duckView.leafRustleTick += 1
            // Duck plunges back; pile shakes; pile gradually shrinks
            let prog = CGFloat(leafPileTicks) / 18.0
            duckView.duckLiftY = -sin(prog * .pi * 0.5) * 8.0

            if leafPileTicks == 1 {
                let dir: CGFloat = duckView.facingRight ? 1.0 : -1.0
                scatterSomeLeaves(direction: dir)
            }

            duckView.leafPileDispersal = min(0.78, duckView.leafPileDispersal + (1.0 / 64.0))

            let shakeEnergy = max(0, 1.0 - CGFloat(leafPileTicks) / 10.0)
            for idx in duckView.leafParticles.indices {
                duckView.leafParticles[idx].xOffset += sin(CGFloat(leafPileTicks * 3 + idx)) * 1.4 * shakeEnergy
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel * 0.28 * shakeEnergy
            }
            updateStrayLeaves()

            if leafPileTicks >= 18 {
                leafPilePopCount += 1
                duckView.duckLiftY = 0
                leafPileTicks = 0
                leafPilePhase = leafPilePopCount < 2 ? .poppingUp : .emerging
            }

        case .emerging:
            let prog = CGFloat(leafPileTicks) / 24.0
            duckView.leafPileHidingProgress = max(0.0, 1.0 - prog * 1.6)
            duckView.duckLiftY = sin(prog * .pi) * 42.0
            duckView.duckSpinAngle = sin(prog * .pi * 2.0) * 20.0

            if leafPileTicks == 1 {
                let dir: CGFloat = duckView.facingRight ? 1.0 : -1.0
                for idx in duckView.leafParticles.indices where duckView.leafParticles[idx].isFront {
                    if CGFloat.random(in: 0...1) < 0.65 {
                        duckView.leafParticles[idx].vx = CGFloat.random(in: 2.0...6.5) * dir + CGFloat.random(in: -2...2)
                        duckView.leafParticles[idx].vy = CGFloat.random(in: 3.5...8.5)
                        duckView.leafParticles[idx].angularVel = CGFloat.random(in: -20.0...20.0)
                    }
                }
                scatterSomeLeaves(direction: dir)
                duckView.leafPileDispersal = 1.0
            }

            // Leaf sticks to head at jump peak
            if leafPileTicks == 11 {
                duckView.leafOnHeadProgress = 1.0
            }
            if duckView.leafOnHeadProgress > 0 && leafPileTicks > 11 {
                duckView.leafOnHeadProgress = max(0, duckView.leafOnHeadProgress - 0.075)
            }

            let gravity: CGFloat = 0.52
            for idx in duckView.leafParticles.indices {
                guard duckView.leafParticles[idx].vy != 0 || duckView.leafParticles[idx].vx != 0 else { continue }
                duckView.leafParticles[idx].xOffset += duckView.leafParticles[idx].vx
                duckView.leafParticles[idx].yOffset += duckView.leafParticles[idx].vy
                duckView.leafParticles[idx].vy -= gravity
                duckView.leafParticles[idx].vx *= 0.94
                duckView.leafParticles[idx].angleDeg += duckView.leafParticles[idx].angularVel
                if duckView.leafParticles[idx].yOffset <= 1.0 {
                    duckView.leafParticles[idx].yOffset = 1.0
                    duckView.leafParticles[idx].vy = 0
                    duckView.leafParticles[idx].vx = 0
                    duckView.leafParticles[idx].angularVel = 0
                }
            }
            updateStrayLeaves()

            if leafPileTicks >= 24 {
                cancelLeafPileIfNeeded()
                return
            }
        }

        duckView.needsDisplay = true
    }

    private func launchStrayLeaves() {
        let palette = [
            NSColor(calibratedRed: 0.85, green: 0.33, blue: 0.08, alpha: 0.95),
            NSColor(calibratedRed: 0.93, green: 0.62, blue: 0.10, alpha: 0.95),
            NSColor(calibratedRed: 0.68, green: 0.22, blue: 0.07, alpha: 0.95),
            NSColor(calibratedRed: 0.75, green: 0.18, blue: 0.05, alpha: 0.97),
            NSColor(calibratedRed: 0.96, green: 0.70, blue: 0.12, alpha: 0.98)
        ]
        var strays: [LeafParticle] = []
        let strayCount = 10
        for i in 0..<strayCount {
            let sign: CGFloat = i % 2 == 0 ? 1.0 : -1.0
            let launchSpeed = CGFloat.random(in: 3.2...6.5)
            strays.append(LeafParticle(
                xOffset: CGFloat.random(in: -16...16),
                yOffset: CGFloat.random(in: 6...14),
                vx: sign * launchSpeed + CGFloat.random(in: -1.5...1.5),
                vy: CGFloat.random(in: 6.0...11.0),
                angleDeg: CGFloat.random(in: -45...45),
                angularVel: CGFloat.random(in: -18.0...18.0),
                width: CGFloat.random(in: 10.0...16.0),
                height: CGFloat.random(in: 6.0...10.0),
                color: palette[i % palette.count],
                isFront: true
            ))
        }
        duckView.strayLeaves = strays
    }

    private func scatterSomeLeaves(direction: CGFloat) {
        let palette = [
            NSColor(calibratedRed: 0.85, green: 0.33, blue: 0.08, alpha: 0.95),
            NSColor(calibratedRed: 0.93, green: 0.62, blue: 0.10, alpha: 0.95),
            NSColor(calibratedRed: 0.68, green: 0.22, blue: 0.07, alpha: 0.95),
            NSColor(calibratedRed: 0.75, green: 0.18, blue: 0.05, alpha: 0.97)
        ]
        let count = 5
        for i in 0..<count {
            let sign: CGFloat = i % 2 == 0 ? 1.0 : -1.0
            duckView.strayLeaves.append(LeafParticle(
                xOffset: CGFloat.random(in: -22...22),
                yOffset: CGFloat.random(in: 12...22),
                vx: sign * CGFloat.random(in: 2.5...6.0) + direction * 1.2,
                vy: CGFloat.random(in: 5.0...9.5),
                angleDeg: CGFloat.random(in: -40...40),
                angularVel: CGFloat.random(in: -18.0...18.0),
                width: CGFloat.random(in: 10.0...15.0),
                height: CGFloat.random(in: 6.0...9.0),
                color: palette[i % palette.count],
                isFront: true
            ))
        }
    }

    private func updateStrayLeaves() {
        let gravity: CGFloat = 0.52
        let floorY: CGFloat = 1.0
        for idx in duckView.strayLeaves.indices {
            duckView.strayLeaves[idx].xOffset += duckView.strayLeaves[idx].vx
            duckView.strayLeaves[idx].yOffset += duckView.strayLeaves[idx].vy
            duckView.strayLeaves[idx].vy -= gravity
            duckView.strayLeaves[idx].vx *= 0.97
            duckView.strayLeaves[idx].angleDeg += duckView.strayLeaves[idx].angularVel

            if duckView.strayLeaves[idx].yOffset <= floorY {
                duckView.strayLeaves[idx].yOffset = floorY
                if abs(duckView.strayLeaves[idx].vy) > 1.2 {
                    duckView.strayLeaves[idx].vy = abs(duckView.strayLeaves[idx].vy) * 0.4
                    duckView.strayLeaves[idx].vx *= 0.78
                    duckView.strayLeaves[idx].angularVel *= 0.6
                } else {
                    duckView.strayLeaves[idx].vy = 0
                    duckView.strayLeaves[idx].vx = 0
                    duckView.strayLeaves[idx].angularVel = 0
                }
            }
        }
    }
}
