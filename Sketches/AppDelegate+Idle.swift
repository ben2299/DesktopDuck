import Cocoa

extension AppDelegate {
    func registerMouseActivityMonitors() {
        let mask: NSEvent.EventTypeMask = [
            .mouseMoved,
            .leftMouseDown,
            .rightMouseDown,
            .otherMouseDown,
            .scrollWheel
        ]

        NSEvent.addGlobalMonitorForEvents(matching: mask) { [weak self] _ in
            self?.lastMouseActivity = Date()
        }

        NSEvent.addLocalMonitorForEvents(matching: mask) { [weak self] event in
            self?.lastMouseActivity = Date()
            return event
        }
    }

    func checkIdleAndLobPaperBallIfNeeded() {
        guard !duckView.isDragging,
              romancePhase == .none,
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
              duckView.paperBall == nil,
              duckView.speechText == nil else { return }

        let now = Date()
        guard now.timeIntervalSince(lastMouseActivity) >= idleThreshold,
              now.timeIntervalSince(lastPaperBallTime) >= paperBallCooldown else { return }

        lastPaperBallTime = now
        let throwRight = Bool.random()
        duckView.facingRight = throwRight

        let startX: CGFloat = throwRight ? 185 : 135
        let startY: CGFloat = 58
        let vx: CGFloat = throwRight ? CGFloat.random(in: 7.0...10.5) : -CGFloat.random(in: 7.0...10.5)
        let vy: CGFloat = CGFloat.random(in: 3.5...6.0)

        duckView.paperBall = PaperBallState(
            position: NSPoint(x: startX, y: startY),
            velocity: NSPoint(x: vx, y: vy),
            rotation: 0,
            ticksRemaining: 28
        )
        duckView.speechText = wakeUpLines.randomElement() ?? "Wake up!"
        duckView.needsDisplay = true
        scheduleBubbleHide(after: 4.0)
    }

    func updatePaperBall() {
        guard var ball = duckView.paperBall else { return }

        if ball.ticksRemaining > 0 {
            ball.position.x += ball.velocity.x
            ball.position.y += ball.velocity.y
            ball.velocity.y -= 0.45
            if ball.position.y < 14 {
                ball.position.y = 14
                ball.velocity.y = abs(ball.velocity.y) * 0.55
                ball.velocity.x *= 0.85
            }
            ball.rotation += ball.velocity.x >= 0 ? 22 : -22
            ball.ticksRemaining -= 1
            duckView.paperBall = ball
        } else {
            duckView.paperBall = nil
        }
    }

    func cancelActiveSketchesIfNeeded() {
        cancelRomanceIfNeeded()
        cancelLightsaberIfNeeded()
        cancelYodaIfNeeded()
        cancelLaptopIfNeeded()
        cancelLeafPileIfNeeded()
        cancelTrailIfNeeded()
        cancelLemonadeStandIfNeeded()
        cancelShieldThrowIfNeeded()
        cancelUfoIfNeeded()
        cancelSnowDuckIfNeeded()
        cancelSnowballChaseIfNeeded()
        cancelAutumnLeavesIfNeeded()
    }

    func cancelRomanceIfNeeded() {
        guard romancePhase != .none else { return }
        romancePhase = .none
        phaseTicks = 0
        didFallInLove = false
        duckView.showFemaleDuck = false
        duckView.femaleSpeechText = nil
        duckView.showHearts = false
        duckView.isCrying = false
        duckView.tearPhase = 0
        window.alphaValue = 1.0
    }

    func cancelLightsaberIfNeeded() {
        guard lightsaberPhase != .none else { return }
        lightsaberPhase = .none
        duelTicks = 0
        duckView.showVader = false
        duckView.vaderSpeechText = nil
        duckView.showClashSpark = false
        window.alphaValue = 1.0
    }

    func dismissYodaWindow() {
        yodaWindow?.orderOut(nil)
        yodaWindow = nil
        yodaView = nil
    }

    func cancelYodaIfNeeded() {
        guard yodaPhase != .none else { return }
        yodaPhase = .none
        yodaTicks = 0
        duckView.yodaForceActive = false
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        dismissYodaWindow()
        window.alphaValue = 1.0
    }

    func cancelLaptopIfNeeded() {
        guard laptopPhase != .none else { return }
        laptopPhase = .none
        laptopTicks = 0
        duckView.isTypingLaptop = false
        duckView.typingTick = 0
    }
}
