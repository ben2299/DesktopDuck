import Cocoa

extension AppDelegate {
    func startAutumnLeavesSketch() {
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

        let duckFrame = window.frame
        let pileW: CGFloat = 320
        let pileH: CGFloat = 160

        // Position the pile to the right of the duck; fall back left if too close to edge
        var pileX = duckFrame.maxX + 10
        if pileX + pileW > screen.visibleFrame.maxX - 10 {
            pileX = duckFrame.minX - pileW - 10
        }
        pileX = max(screen.visibleFrame.minX + 10, pileX)
        let pileY = max(screen.visibleFrame.minY + 10, duckFrame.minY)

        let pileWin = NSWindow(
            contentRect: NSRect(x: pileX, y: pileY, width: pileW, height: pileH),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        pileWin.isOpaque = false
        pileWin.backgroundColor = .clear
        pileWin.hasShadow = false
        pileWin.level = .floating
        pileWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        pileWin.isMovableByWindowBackground = false
        pileWin.ignoresMouseEvents = true

        let pileView = AutumnLeafPileView(frame: NSRect(x: 0, y: 0, width: pileW, height: pileH))
        pileView.appearAlpha = 0.0
        pileWin.contentView = pileView
        pileWin.makeKeyAndOrderFront(nil)

        autumnLeavesWindow = pileWin
        autumnLeavesView = pileView
        autumnLeavesPhase = .appearing
        autumnLeavesTicks = 0
    }

    func cancelAutumnLeavesIfNeeded() {
        guard autumnLeavesPhase != .none else { return }
        autumnLeavesPhase = .none
        autumnLeavesTicks = 0
        autumnLeavesWindow?.orderOut(nil)
        autumnLeavesWindow = nil
        autumnLeavesView = nil
    }

    func updateAutumnLeavesSketch() {
        autumnLeavesTicks += 1

        switch autumnLeavesPhase {
        case .none:
            break

        case .appearing:
            let progress = min(CGFloat(autumnLeavesTicks) / 15.0, 1.0)
            autumnLeavesView?.appearAlpha = progress
            autumnLeavesView?.needsDisplay = true
            if autumnLeavesTicks >= 15 {
                autumnLeavesPhase = .showing
                autumnLeavesTicks = 0
                autumnLeavesView?.appearAlpha = 1.0
                autumnLeavesView?.needsDisplay = true
            }

        case .showing:
            // Stage 1: pile sits on the desktop for inspection (~25 seconds)
            if autumnLeavesTicks >= 310 {
                autumnLeavesPhase = .fading
                autumnLeavesTicks = 0
            }

        case .fading:
            let progress = min(CGFloat(autumnLeavesTicks) / 20.0, 1.0)
            autumnLeavesView?.appearAlpha = 1.0 - progress
            autumnLeavesView?.needsDisplay = true
            if autumnLeavesTicks >= 20 {
                cancelAutumnLeavesIfNeeded()
            }
        }
    }
}
