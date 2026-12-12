import Cocoa

extension AppDelegate {
    func startFootprintTrailSketch() {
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
              !duckView.isDragging else { return }

        trailPhase = .walkingTrail
        trailFootprintsDropped = 0
        trailStepCounter = 0
        lastTrailCenter = nil
    }

    func cancelTrailIfNeeded() {
        guard trailPhase != .none else { return }
        trailPhase = .none
        trailFootprintsDropped = 0
        trailStepCounter = 0
        lastTrailCenter = nil
    }

    func dropNextTrailFootprint() {
        guard trailPhase == .walkingTrail else { return }
        guard trailFootprintsDropped < targetTrailFootprints else {
            cancelTrailIfNeeded()
            return
        }

        trailStepCounter += 1
        guard trailStepCounter % trailSpacingSteps == 0 else { return }

        let baseOrigin = window.frame.origin
        let footX = baseOrigin.x + (duckView.facingRight ? 152 : 168)
        let footY = baseOrigin.y + 12 + CGFloat((trailFootprintsDropped % 2 == 0) ? 3 : -3)
        let currentCenter = NSPoint(x: footX, y: footY)

        var vectorFromPrev: NSPoint = .zero
        if let prev = lastTrailCenter {
            vectorFromPrev = NSPoint(x: currentCenter.x - prev.x, y: currentCenter.y - prev.y)
        }
        lastTrailCenter = currentCenter

        let pad: CGFloat = 110
        let winRect = NSRect(
            x: currentCenter.x - pad,
            y: currentCenter.y - pad,
            width: pad * 2,
            height: pad * 2
        )

        let fpWin = NSWindow(
            contentRect: winRect,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        fpWin.isOpaque = false
        fpWin.backgroundColor = .clear
        fpWin.hasShadow = false
        fpWin.level = .floating
        fpWin.ignoresMouseEvents = true
        fpWin.alphaValue = 0.94
        fpWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]

        let fpView = FootprintView(frame: NSRect(x: 0, y: 0, width: pad * 2, height: pad * 2))
        fpView.facingRight = duckView.facingRight
        fpView.isLeftFoot = (trailFootprintsDropped % 2 == 0)
        fpView.trailVector = vectorFromPrev
        fpWin.contentView = fpView
        fpWin.orderFront(nil)

        activeFootprintWindows.append(fpWin)
        startFootprintFadeTimer()

        trailFootprintsDropped += 1
        if trailFootprintsDropped >= targetTrailFootprints {
            cancelTrailIfNeeded()
        }
    }

    func startFootprintFadeTimer() {
        guard footprintFadeTimer == nil else { return }
        footprintFadeTimer = Timer.scheduledTimer(withTimeInterval: 0.12, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }

            var remaining: [NSWindow] = []
            for win in self.activeFootprintWindows {
                win.alphaValue -= 0.012
                if win.alphaValue > 0.02 {
                    remaining.append(win)
                } else {
                    win.orderOut(nil)
                }
            }
            self.activeFootprintWindows = remaining

            if self.activeFootprintWindows.isEmpty {
                timer.invalidate()
                self.footprintFadeTimer = nil
            }
        }
    }

    func clearAllFootprints() {
        footprintFadeTimer?.invalidate()
        footprintFadeTimer = nil
        for win in activeFootprintWindows {
            win.orderOut(nil)
        }
        activeFootprintWindows.removeAll()
        cancelTrailIfNeeded()
    }
}
