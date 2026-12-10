import Cocoa

class DuckView: NSView {
    var facingRight = true
    var step = 0
    var speechText: String? = nil
    var femaleSpeechText: String? = nil
    var vaderSpeechText: String? = nil
    var currentHat: Hat = .none
    var duckColour: DuckColour = .yellow
    var isDragging = false

    // Limp state after UFO abduction
    var isLimping = false
    var limpPhase: CGFloat = 0

    // Shield throw visual state on the duck
    var isHoldingShield = false
    var shieldAngle: CGFloat = 0

    // Romance sketch visual state
    var showFemaleDuck = false
    var femaleOffsetX: CGFloat = 180
    var femaleFacingRight = false
    var femaleStep = 0
    var showHearts = false
    var heartPhase: CGFloat = 0
    var isCrying = false
    var tearPhase: CGFloat = 0

    // Lightsaber duel visual state
    var showVader = false
    var vaderOffsetX: CGFloat = 245
    var vaderFacingRight = false
    var vaderStep = 0
    var duckSaberAngle: CGFloat = -0.65
    var vaderSaberAngle: CGFloat = 2.45
    var showClashSpark = false
    var clashSparkCenter: NSPoint = .zero

    // Yoda Force sketch visual state on the duck
    var yodaForceActive = false
    var duckLiftY: CGFloat = 0
    var duckSpinAngle: CGFloat = 0
    var isExhausted = false

    // Laptop typing sketch visual state
    var isTypingLaptop = false
    var typingTick = 0

    // Leaf pile sketch visual state
    var showLeafPile = false
    var leafRustleTick = 0
    var leafParticles: [LeafParticle] = []
    var strayLeaves: [LeafParticle] = []
    var leafPileHidingProgress: CGFloat = 0
    var leafPileDispersal: CGFloat = 0
    var leafOnHeadProgress: CGFloat = 0

    // Snow duck sketch visual state
    var showHut: Bool = false
    var hutSlideX: CGFloat = 150
    var snowPileHeight: CGFloat = 0
    var showSnowmanFeatures: Bool = false
    var snowDuckParticles: [SnowDuckParticle] = []

    // Snowball chase visual state
    var showSnowball: Bool = false
    var snowballX: CGFloat = 400
    var snowballRollAngle: CGFloat = 0
    var snowballRadius: CGFloat = 50
    var duckInsideSnowball: Bool = false
    var snowClumpParticles: [SnowDuckParticle] = []

    // Paper ball visual state
    var paperBall: PaperBallState? = nil

    var onSingleTap: (() -> Void)?
    var onDragStart: (() -> Void)?
    var onDragEnd: (() -> Void)?

    private var dragOffset: NSPoint = .zero
    private var mouseDownScreenPoint: NSPoint = .zero
    private var didDrag = false

    func resetLeafParticles(centerX: CGFloat, baseY: CGFloat) {
        let palette = [
            NSColor(calibratedRed: 0.85, green: 0.33, blue: 0.08, alpha: 0.96),
            NSColor(calibratedRed: 0.93, green: 0.62, blue: 0.10, alpha: 0.96),
            NSColor(calibratedRed: 0.68, green: 0.22, blue: 0.07, alpha: 0.96),
            NSColor(calibratedRed: 0.92, green: 0.42, blue: 0.09, alpha: 0.98),
            NSColor(calibratedRed: 0.96, green: 0.70, blue: 0.12, alpha: 0.98),
            NSColor(calibratedRed: 0.74, green: 0.25, blue: 0.08, alpha: 0.98)
        ]

        var particles: [LeafParticle] = []
        let totalCount = 34

        for i in 0..<totalCount {
            let isFront = i >= 14
            let spreadRange: CGFloat = isFront ? 38.0 : 34.0
            let xOff = CGFloat.random(in: -spreadRange...spreadRange)
            let yOff = isFront
                ? CGFloat.random(in: 2.0...11.0)
                : CGFloat.random(in: 11.0...22.0)

            particles.append(LeafParticle(
                xOffset: xOff,
                yOffset: yOff,
                vx: CGFloat.random(in: -4.2...4.2),
                vy: CGFloat.random(in: 1.5...6.2),
                angleDeg: CGFloat.random(in: -35...35),
                angularVel: CGFloat.random(in: -9.0...9.0),
                width: CGFloat.random(in: 12.0...17.0),
                height: CGFloat.random(in: 7.0...10.0),
                color: palette[i % palette.count],
                isFront: isFront
            ))
        }

        leafParticles = particles
        _ = centerX
        _ = baseY
    }

    override func acceptsFirstMouse(for event: NSEvent?) -> Bool {
        return true
    }

    override func mouseDown(with event: NSEvent) {
        guard let win = window else { return }
        let mouseScreen = NSEvent.mouseLocation
        mouseDownScreenPoint = mouseScreen
        didDrag = false
        isDragging = false
        dragOffset = NSPoint(
            x: mouseScreen.x - win.frame.origin.x,
            y: mouseScreen.y - win.frame.origin.y
        )
    }

    override func mouseDragged(with event: NSEvent) {
        guard let win = window else { return }
        let mouseScreen = NSEvent.mouseLocation

        if !didDrag {
            let movedDistance = hypot(
                mouseScreen.x - mouseDownScreenPoint.x,
                mouseScreen.y - mouseDownScreenPoint.y
            )
            if movedDistance > 3.0 {
                didDrag = true
                isDragging = true
                onDragStart?()
            }
        }

        guard isDragging else { return }
        let newOrigin = NSPoint(
            x: mouseScreen.x - dragOffset.x,
            y: mouseScreen.y - dragOffset.y
        )
        win.setFrameOrigin(newOrigin)
    }

    override func mouseUp(with event: NSEvent) {
        if isDragging {
            isDragging = false
            onDragEnd?()
        } else if !didDrag {
            onSingleTap?()
        }
        didDrag = false
    }

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        let hasCompanion = showFemaleDuck || showVader
        let maleOffsetX: CGFloat = hasCompanion ? 42 : 110

        if let text = speechText {
            let bubbleX: CGFloat = hasCompanion ? 6 : 50
            drawSpeechBubble(
                text: text,
                bubbleRect: NSRect(x: bubbleX, y: 86, width: 175, height: 52),
                pointerTipX: maleOffsetX + 50
            )
        }

        if showFemaleDuck, let fText = femaleSpeechText {
            drawSpeechBubble(
                text: fText,
                bubbleRect: NSRect(x: 138, y: 146, width: 175, height: 52),
                pointerTipX: femaleOffsetX + 50
            )
        }

        if showVader, let vText = vaderSpeechText {
            drawSpeechBubble(
                text: vText,
                bubbleRect: NSRect(x: 132, y: 146, width: 182, height: 52),
                pointerTipX: vaderOffsetX + 50
            )
        }

        if yodaForceActive {
            drawForceAura(centerX: maleOffsetX + 50, centerY: 42 + duckLiftY)
        }

        if showLeafPile {
            drawBackLeaves(centerX: maleOffsetX + 50, baseY: 16)
        }

        if showHut {
            drawSnowHut(slideX: hutSlideX)
        }

        if showSnowball && !duckInsideSnowball {
            drawBigSnowball(centerX: snowballX, radius: snowballRadius, rollAngle: snowballRollAngle)
        }

        NSGraphicsContext.saveGraphicsState()
        let limpBobY: CGFloat = isLimping ? abs(sin(limpPhase)) * 3.0 : 0
        if duckLiftY != 0 || duckSpinAngle != 0 || limpBobY != 0 {
            let pivotX = maleOffsetX + 50
            let pivotY = 42 + duckLiftY + limpBobY
            let xform = NSAffineTransform()
            xform.translateX(by: pivotX, yBy: pivotY)
            xform.rotate(byDegrees: duckSpinAngle)
            xform.translateX(by: -pivotX, yBy: -50)
            xform.concat()
        }
        drawDuck(
            offsetX: maleOffsetX,
            facingRight: facingRight,
            step: step,
            bodyColor: (isExhausted || isLimping)
                ? duckColour.exhaustedColor
                : duckColour.normalColor,
            isFemale: false,
            hat: currentHat,
            droopyEyes: isExhausted || isCrying || isLimping
        )
        if isHoldingShield {
            drawStarShield(
                center: NSPoint(x: maleOffsetX + (facingRight ? 74 : 26), y: 42),
                radius: 15,
                rotationDeg: shieldAngle
            )
        }
        if isCrying {
            drawTears(offsetX: maleOffsetX, facingRight: facingRight, phase: tearPhase)
        }
        if showSnowmanFeatures {
            drawSnowmanFeatures(offsetX: maleOffsetX, facingRight: facingRight)
        }
        NSGraphicsContext.restoreGraphicsState()

        if snowPileHeight > 0 {
            drawSnowPile(centerX: maleOffsetX + 50, height: snowPileHeight)
        }

        if showSnowball && duckInsideSnowball {
            let duckCX: CGFloat = hasCompanion ? 92 : 160
            drawBigSnowball(centerX: duckCX, radius: snowballRadius, rollAngle: snowballRollAngle)
            drawEngulfedLimbs(centerX: duckCX, radius: snowballRadius, rollAngle: snowballRollAngle)
        }

        if showLeafPile {
            drawFrontLeaves(centerX: maleOffsetX + 50, baseY: 14)
        }

        if showLeafPile && !strayLeaves.isEmpty {
            drawStrayLeaves(centerX: maleOffsetX + 50, baseY: 14)
        }

        if leafOnHeadProgress > 0 {
            drawLeafOnHead(offsetX: maleOffsetX, facingRight: facingRight)
        }

        if isTypingLaptop {
            drawLaptop(duckOffsetX: maleOffsetX, facingRight: facingRight, tick: typingTick)
        }

        if showVader {
            drawLightsaber(
                hiltOrigin: NSPoint(x: maleOffsetX + (facingRight ? 74 : 26), y: 40),
                angle: duckSaberAngle,
                bladeColor: NSColor(calibratedRed: 0.15, green: 0.72, blue: 1.0, alpha: 1.0)
            )
        }

        if showFemaleDuck {
            drawDuck(
                offsetX: femaleOffsetX,
                facingRight: femaleFacingRight,
                step: femaleStep,
                bodyColor: NSColor(calibratedRed: 1.0, green: 0.91, blue: 0.45, alpha: 1.0),
                isFemale: true,
                hat: .none,
                droopyEyes: false
            )
        }

        if showVader {
            drawDarthVader(
                offsetX: vaderOffsetX,
                facingRight: vaderFacingRight,
                step: vaderStep,
                saberAngle: vaderSaberAngle
            )
        }

        if showHearts && showFemaleDuck {
            let midX = (maleOffsetX + femaleOffsetX) / 2 + 45
            drawHeart(center: NSPoint(x: midX - 10, y: 78 + sin(heartPhase) * 5), size: 9)
            drawHeart(center: NSPoint(x: midX + 12, y: 88 + cos(heartPhase) * 5), size: 7)
        }

        if showClashSpark {
            drawClashSpark(at: clashSparkCenter)
        }

        if let ball = paperBall {
            drawPaperBall(at: ball.position, rotation: ball.rotation)
        }

        for p in snowDuckParticles {
            NSColor(calibratedWhite: 0.97, alpha: 0.92).setFill()
            NSBezierPath(ovalIn: NSRect(x: p.x - p.size / 2, y: p.y - p.size / 2, width: p.size, height: p.size)).fill()
        }

        for p in snowClumpParticles {
            NSColor(calibratedWhite: 0.97, alpha: 0.9).setFill()
            NSBezierPath(ovalIn: NSRect(x: p.x - p.size / 2, y: p.y - p.size / 2, width: p.size, height: p.size)).fill()
        }
    }

    private func drawTears(offsetX: CGFloat, facingRight: Bool, phase: CGFloat) {
        let headX: CGFloat = offsetX + (facingRight ? 60 : 20)
        let eyeX: CGFloat = facingRight ? headX + 19 : headX + 9
        let drop = (phase - floor(phase)) * 12.0
        let tearY: CGFloat = 61 - drop

        NSColor(calibratedRed: 0.28, green: 0.68, blue: 1.0, alpha: 0.9).setFill()
        NSBezierPath(ovalIn: NSRect(x: eyeX, y: tearY, width: 3.5, height: 5.5)).fill()
        NSBezierPath(ovalIn: NSRect(x: eyeX + 2.5, y: tearY - 2.5, width: 2.5, height: 4.0)).fill()
    }

    private func drawLeaf(center: NSPoint, width: CGFloat, height: CGFloat, angleDeg: CGFloat, color: NSColor) {
        NSGraphicsContext.saveGraphicsState()
        let xform = NSAffineTransform()
        xform.translateX(by: center.x, yBy: center.y)
        xform.rotate(byDegrees: angleDeg)
        xform.concat()

        color.setFill()
        NSBezierPath(ovalIn: NSRect(x: -width / 2, y: -height / 2, width: width, height: height)).fill()

        NSColor(calibratedRed: 0.36, green: 0.17, blue: 0.05, alpha: 0.65).setStroke()
        let stem = NSBezierPath()
        stem.lineWidth = 1.0
        stem.move(to: NSPoint(x: -width * 0.35, y: 0))
        stem.line(to: NSPoint(x: width * 0.35, y: 0))
        stem.stroke()

        NSGraphicsContext.restoreGraphicsState()
    }

    private func drawBackLeaves(centerX: CGFloat, baseY: CGFloat) {
        for p in leafParticles where !p.isFront {
            drawLeaf(
                center: NSPoint(x: centerX + p.xOffset, y: baseY + p.yOffset),
                width: p.width,
                height: p.height,
                angleDeg: p.angleDeg,
                color: p.color
            )
        }
    }

    private func drawPileDome(centerX: CGFloat, halfW: CGFloat, topY: CGFloat, baseY: CGFloat, color: NSColor) {
        let dome = NSBezierPath()
        dome.move(to: NSPoint(x: centerX - halfW, y: baseY))
        dome.curve(
            to: NSPoint(x: centerX + halfW, y: baseY),
            controlPoint1: NSPoint(x: centerX - halfW * 0.33, y: topY),
            controlPoint2: NSPoint(x: centerX + halfW * 0.33, y: topY)
        )
        dome.close()
        color.setFill()
        dome.fill()
    }

    private func drawFrontLeaves(centerX: CGFloat, baseY: CGFloat) {
        let moundPalette = [
            NSColor(calibratedRed: 0.82, green: 0.31, blue: 0.07, alpha: 1.0),
            NSColor(calibratedRed: 0.91, green: 0.58, blue: 0.09, alpha: 1.0),
            NSColor(calibratedRed: 0.67, green: 0.21, blue: 0.06, alpha: 1.0),
            NSColor(calibratedRed: 0.76, green: 0.40, blue: 0.08, alpha: 1.0),
            NSColor(calibratedRed: 0.95, green: 0.68, blue: 0.11, alpha: 1.0)
        ]

        let hp = leafPileHidingProgress
        let disp = leafPileDispersal
        let shrink: CGFloat = 1.0 - disp * 0.38
        let rustleOff: CGFloat = sin(CGFloat(leafRustleTick % 120) * 0.38) * hp * 2.5

        if hp > 0 {
            let pileHalfW: CGFloat = (46 + hp * 22) * shrink
            let pileTopY: CGFloat = baseY + hp * 62.0 * (1.0 - disp * 0.28)

            // Ground shadow ellipse
            let shadowHW = pileHalfW + 9
            let shadowPath = NSBezierPath(ovalIn: NSRect(
                x: centerX - shadowHW, y: baseY - 10,
                width: shadowHW * 2, height: 18
            ))
            NSColor(calibratedRed: 0.26, green: 0.07, blue: 0.02, alpha: hp * 0.52).setFill()
            shadowPath.fill()

            // Back dome (slightly larger, darker)
            drawPileDome(
                centerX: centerX,
                halfW: pileHalfW + 3,
                topY: pileTopY + 5 + rustleOff,
                baseY: baseY - 5,
                color: NSColor(calibratedRed: 0.50, green: 0.15, blue: 0.04, alpha: hp * 0.95)
            )

            // Main dome
            drawPileDome(
                centerX: centerX,
                halfW: pileHalfW,
                topY: pileTopY + rustleOff,
                baseY: baseY - 3,
                color: NSColor(calibratedRed: 0.72, green: 0.24, blue: 0.06, alpha: hp * 0.95)
            )

            // Upper highlight dome (lighter, narrower)
            drawPileDome(
                centerX: centerX,
                halfW: pileHalfW * 0.58,
                topY: pileTopY - 7 + rustleOff,
                baseY: baseY + hp * 34,
                color: NSColor(calibratedRed: 0.90, green: 0.54, blue: 0.11, alpha: hp * 0.48)
            )
        }

        // Dense surface leaves spanning the full pile width
        let surfaceHalfW: CGFloat = (40 + hp * 24) * shrink
        let surfacePeak: CGFloat = 3.0 + hp * 56.0 * (1.0 - disp * 0.30)
        let surfaceCount = 11 + Int(hp * 10 + 0.5)
        let halfCount = CGFloat(surfaceCount - 1) / 2.0

        for idx in 0..<surfaceCount {
            let f = CGFloat(idx) - halfCount
            let t = f / (halfCount + 0.1)
            let xOff = t * surfaceHalfW
            let yOff = baseY + 2.0 + (1.0 - t * t) * surfacePeak
                + (idx % 2 == 0 ? rustleOff : -rustleOff * 0.6)
            let w: CGFloat = max(10, 15 + hp * 3 - disp * 3)
            let h: CGFloat = max(6, 9 + hp * 2 - disp * 2)
            let angle = t * 50.0 + CGFloat(leafRustleTick % 24) * 0.4 * (1.0 - abs(t))
            drawLeaf(
                center: NSPoint(x: centerX + xOff, y: yOff),
                width: w,
                height: h,
                angleDeg: angle,
                color: moundPalette[idx % moundPalette.count]
            )
        }

        for p in leafParticles where p.isFront {
            drawLeaf(
                center: NSPoint(x: centerX + p.xOffset, y: baseY + p.yOffset),
                width: p.width,
                height: p.height,
                angleDeg: p.angleDeg,
                color: p.color
            )
        }
    }

    private func drawLeafOnHead(offsetX: CGFloat, facingRight: Bool) {
        let headCenterX: CGFloat = offsetX + (facingRight ? 75 : 35)
        let translateY: CGFloat = duckLiftY == 0 ? 0 : (duckLiftY - 8)
        let headTopY: CGFloat = 76 + translateY
        let progress = leafOnHeadProgress
        let fallen: CGFloat = 1.0 - progress
        let xDrift = fallen * (facingRight ? 10.0 : -10.0)
        let yDrop = fallen * -18.0
        let angle = fallen * 75.0 + 12.0
        drawLeaf(
            center: NSPoint(x: headCenterX + xDrift, y: headTopY + 9 + yDrop),
            width: 14,
            height: 8,
            angleDeg: angle,
            color: NSColor(calibratedRed: 0.86, green: 0.42, blue: 0.08, alpha: progress * 0.88 + 0.12)
        )
    }

    private func drawStrayLeaves(centerX: CGFloat, baseY: CGFloat) {
        for s in strayLeaves {
            drawLeaf(
                center: NSPoint(x: centerX + s.xOffset, y: baseY + s.yOffset),
                width: s.width,
                height: s.height,
                angleDeg: s.angleDeg,
                color: s.color
            )
        }
    }

    private func drawLaptop(duckOffsetX: CGFloat, facingRight: Bool, tick: Int) {
        let dir: CGFloat = facingRight ? 1 : -1
        let baseX: CGFloat = facingRight ? duckOffsetX + 64 : duckOffsetX + 12
        let baseY: CGFloat = 20

        NSColor(calibratedWhite: 0.72, alpha: 1.0).setFill()
        NSBezierPath(roundedRect: NSRect(x: baseX, y: baseY, width: 26, height: 3), xRadius: 1, yRadius: 1).fill()

        let lidTopX: CGFloat = baseX + (dir * 6)
        let lidTopY: CGFloat = baseY + 18
        NSColor(calibratedWhite: 0.55, alpha: 1.0).setStroke()
        let lid = NSBezierPath()
        lid.lineWidth = 3.0
        lid.lineCapStyle = .round
        lid.move(to: NSPoint(x: baseX + (facingRight ? 22 : 4), y: baseY + 2))
        lid.line(to: NSPoint(x: lidTopX + (facingRight ? 16 : -16), y: lidTopY))
        lid.stroke()

        NSColor(calibratedRed: 0.45, green: 0.82, blue: 1.0, alpha: 0.85).setStroke()
        let glowLine = NSBezierPath()
        glowLine.lineWidth = 1.4
        let pulse: CGFloat = CGFloat((tick / 2) % 6) * 2.0
        glowLine.move(to: NSPoint(x: lidTopX + (facingRight ? 2 : -12), y: lidTopY - 5))
        glowLine.line(to: NSPoint(x: lidTopX + (facingRight ? 4 + pulse : -2 - pulse), y: lidTopY - 5))
        glowLine.stroke()

        NSColor(calibratedRed: 1.0, green: 0.84, blue: 0.0, alpha: 1.0).setStroke()
        let tapOffset: CGFloat = (tick % 2 == 0) ? 2.5 : 0
        let arm = NSBezierPath()
        arm.lineWidth = 2.6
        arm.lineCapStyle = .round
        arm.move(to: NSPoint(x: duckOffsetX + (facingRight ? 62 : 38), y: 34))
        arm.line(to: NSPoint(x: baseX + 13, y: baseY + 4 + tapOffset))
        arm.stroke()
    }

    private func drawForceAura(centerX: CGFloat, centerY: CGFloat) {
        NSColor(calibratedRed: 0.25, green: 0.78, blue: 1.0, alpha: 0.45).setStroke()
        for idx: CGFloat in [0, 1] {
            let radius: CGFloat = 34 + idx * 9
            let rect = NSRect(
                x: centerX - radius,
                y: centerY - radius * 0.75,
                width: radius * 2,
                height: radius * 1.5
            )
            let ring = NSBezierPath(ovalIn: rect)
            ring.lineWidth = 2.0
            ring.stroke()
        }
    }

    private func drawLightsaber(hiltOrigin: NSPoint, angle: CGFloat, bladeColor: NSColor) {
        let length: CGFloat = 42
        let tipX = hiltOrigin.x + cos(angle) * length
        let tipY = hiltOrigin.y + sin(angle) * length
        let tip = NSPoint(x: tipX, y: tipY)

        let glow = NSBezierPath()
        glow.lineWidth = 7.5
        glow.lineCapStyle = .round
        glow.move(to: hiltOrigin)
        glow.line(to: tip)
        bladeColor.withAlphaComponent(0.35).setStroke()
        glow.stroke()

        let blade = NSBezierPath()
        blade.lineWidth = 4.2
        blade.lineCapStyle = .round
        blade.move(to: hiltOrigin)
        blade.line(to: tip)
        bladeColor.setStroke()
        blade.stroke()

        let core = NSBezierPath()
        core.lineWidth = 1.6
        core.lineCapStyle = .round
        core.move(to: hiltOrigin)
        core.line(to: tip)
        NSColor.white.setStroke()
        core.stroke()

        let hiltEnd = NSPoint(
            x: hiltOrigin.x - cos(angle) * 9,
            y: hiltOrigin.y - sin(angle) * 9
        )
        let hilt = NSBezierPath()
        hilt.lineWidth = 4.5
        hilt.lineCapStyle = .round
        hilt.move(to: hiltEnd)
        hilt.line(to: hiltOrigin)
        NSColor(calibratedWhite: 0.35, alpha: 1.0).setStroke()
        hilt.stroke()
    }

    private func drawDarthVader(offsetX: CGFloat, facingRight: Bool, step: Int, saberAngle: CGFloat) {
        let headX: CGFloat = offsetX + (facingRight ? 60 : 20)
        let dir: CGFloat = facingRight ? 1 : -1

        NSColor(calibratedWhite: 0.08, alpha: 1.0).setFill()
        let cape = NSBezierPath()
        let capeBackX = offsetX + (facingRight ? 22 : 78)
        cape.move(to: NSPoint(x: offsetX + 50, y: 54))
        cape.line(to: NSPoint(x: capeBackX, y: 48))
        cape.line(to: NSPoint(x: capeBackX - (6 * dir), y: 14))
        cape.line(to: NSPoint(x: offsetX + 45, y: 18))
        cape.close()
        cape.fill()

        NSColor(calibratedWhite: 0.14, alpha: 1.0).setFill()
        NSBezierPath(ovalIn: NSRect(x: offsetX + 25, y: 20, width: 50, height: 35)).fill()

        NSColor(calibratedRed: 0.85, green: 0.15, blue: 0.15, alpha: 1.0).setFill()
        NSRect(x: offsetX + 42, y: 34, width: 5, height: 4).fill()
        NSColor(calibratedRed: 0.15, green: 0.80, blue: 0.45, alpha: 1.0).setFill()
        NSRect(x: offsetX + 49, y: 34, width: 5, height: 4).fill()

        NSColor(calibratedWhite: 0.11, alpha: 1.0).setFill()
        NSBezierPath(ovalIn: NSRect(x: headX, y: 45, width: 30, height: 30)).fill()

        let brow = NSBezierPath()
        brow.move(to: NSPoint(x: headX - 3, y: 63))
        brow.line(to: NSPoint(x: headX + 33, y: 63))
        brow.line(to: NSPoint(x: headX + 30, y: 69))
        brow.line(to: NSPoint(x: headX, y: 69))
        brow.close()
        brow.fill()

        NSColor(calibratedRed: 0.85, green: 0.12, blue: 0.12, alpha: 0.9).setFill()
        let eyeX: CGFloat = facingRight ? headX + 18 : headX + 8
        NSBezierPath(ovalIn: NSRect(x: eyeX, y: 61, width: 5, height: 3.5)).fill()

        NSColor(calibratedWhite: 0.28, alpha: 1.0).setFill()
        let grilleX: CGFloat = facingRight ? headX + 21 : headX + 4
        NSBezierPath(roundedRect: NSRect(x: grilleX, y: 50, width: 6, height: 8), xRadius: 1.5, yRadius: 1.5).fill()

        NSColor(calibratedWhite: 0.14, alpha: 1.0).setStroke()
        let footOffset: CGFloat = (step % 2 == 0) ? 4 : -4

        let leftFoot = NSBezierPath()
        leftFoot.lineWidth = 3.5
        leftFoot.move(to: NSPoint(x: offsetX + 45 + footOffset, y: 22))
        leftFoot.line(to: NSPoint(x: offsetX + 45 + footOffset, y: 10))
        leftFoot.stroke()

        let rightFoot = NSBezierPath()
        rightFoot.lineWidth = 3.5
        rightFoot.move(to: NSPoint(x: offsetX + 55 - footOffset, y: 22))
        rightFoot.line(to: NSPoint(x: offsetX + 55 - footOffset, y: 10))
        rightFoot.stroke()

        drawLightsaber(
            hiltOrigin: NSPoint(x: offsetX + (facingRight ? 74 : 26), y: 40),
            angle: saberAngle,
            bladeColor: NSColor(calibratedRed: 1.0, green: 0.12, blue: 0.16, alpha: 1.0)
        )
    }

    private func drawClashSpark(at center: NSPoint) {
        NSColor(calibratedRed: 1.0, green: 0.92, blue: 0.45, alpha: 0.95).setStroke()
        let spark = NSBezierPath()
        spark.lineWidth = 2.2
        let angles: [CGFloat] = [0, .pi / 4, .pi / 2, 3 * .pi / 4]
        for a in angles {
            let r: CGFloat = 11
            spark.move(to: NSPoint(x: center.x - cos(a) * r, y: center.y - sin(a) * r))
            spark.line(to: NSPoint(x: center.x + cos(a) * r, y: center.y + sin(a) * r))
        }
        spark.stroke()
    }

    private func drawPaperBall(at center: NSPoint, rotation: CGFloat) {
        NSGraphicsContext.saveGraphicsState()
        let transform = NSAffineTransform()
        transform.translateX(by: center.x, yBy: center.y)
        transform.rotate(byDegrees: rotation)
        transform.concat()

        let radius: CGFloat = 7.5
        let rect = NSRect(x: -radius, y: -radius, width: radius * 2, height: radius * 2)

        NSColor(calibratedWhite: 0.96, alpha: 1.0).setFill()
        NSColor(calibratedWhite: 0.45, alpha: 0.9).setStroke()
        let circle = NSBezierPath(ovalIn: rect)
        circle.lineWidth = 1.2
        circle.fill()
        circle.stroke()

        NSColor(calibratedWhite: 0.55, alpha: 0.7).setStroke()
        let crease = NSBezierPath()
        crease.lineWidth = 0.9
        crease.move(to: NSPoint(x: -4, y: -2))
        crease.line(to: NSPoint(x: 2, y: 3))
        crease.line(to: NSPoint(x: 5, y: -1))
        crease.move(to: NSPoint(x: -1, y: 4))
        crease.line(to: NSPoint(x: 1, y: -4))
        crease.stroke()

        NSGraphicsContext.restoreGraphicsState()
    }

    private func drawSpeechBubble(text: String, bubbleRect: NSRect, pointerTipX: CGFloat) {
        NSColor.white.withAlphaComponent(0.95).setFill()
        NSColor.black.withAlphaComponent(0.25).setStroke()
        let bubblePath = NSBezierPath(roundedRect: bubbleRect, xRadius: 12, yRadius: 12)
        bubblePath.lineWidth = 1.5
        bubblePath.fill()
        bubblePath.stroke()

        let clampedTipX = min(max(pointerTipX, bubbleRect.minX + 18), bubbleRect.maxX - 18)
        let pointer = NSBezierPath()
        pointer.move(to: NSPoint(x: clampedTipX - 9, y: bubbleRect.minY))
        pointer.line(to: NSPoint(x: clampedTipX, y: bubbleRect.minY - 10))
        pointer.line(to: NSPoint(x: clampedTipX + 9, y: bubbleRect.minY))
        pointer.close()
        NSColor.white.withAlphaComponent(0.95).setFill()
        pointer.fill()

        let paragraphStyle = NSMutableParagraphStyle()
        paragraphStyle.alignment = .center
        let attrs: [NSAttributedString.Key: Any] = [
            .font: NSFont.systemFont(ofSize: 11, weight: .medium),
            .foregroundColor: NSColor.black,
            .paragraphStyle: paragraphStyle
        ]
        let textRect = NSRect(
            x: bubbleRect.minX + 6,
            y: bubbleRect.minY + 5,
            width: bubbleRect.width - 12,
            height: bubbleRect.height - 10
        )
        (text as NSString).draw(in: textRect, withAttributes: attrs)
    }

    private func drawDuck(
        offsetX: CGFloat,
        facingRight: Bool,
        step: Int,
        bodyColor: NSColor,
        isFemale: Bool,
        hat: Hat,
        droopyEyes: Bool
    ) {
        let headX: CGFloat = offsetX + (facingRight ? 60 : 20)
        let headCenterX: CGFloat = headX + 15
        let dir: CGFloat = facingRight ? 1 : -1

        bodyColor.setFill()
        NSBezierPath(ovalIn: NSRect(x: offsetX + 25, y: 20, width: 50, height: 35)).fill()

        NSBezierPath(ovalIn: NSRect(x: headX, y: 45, width: 30, height: 30)).fill()

        NSColor(calibratedRed: 1.0, green: 0.55, blue: 0.0, alpha: 1.0).setFill()
        let beak = NSBezierPath()
        let beakX: CGFloat = facingRight ? headX + 25 : headX + 5
        beak.move(to: NSPoint(x: beakX, y: 54))
        beak.line(to: NSPoint(x: beakX + (15 * dir), y: 58))
        beak.line(to: NSPoint(x: beakX, y: 62))
        beak.close()
        beak.fill()

        NSColor.black.setFill()
        let eyeX: CGFloat = facingRight ? headX + 18 : headX + 8
        if droopyEyes {
            NSBezierPath(ovalIn: NSRect(x: eyeX, y: 63, width: 4, height: 2)).fill()
        } else {
            NSBezierPath(ovalIn: NSRect(x: eyeX, y: 63, width: 4, height: 4)).fill()
        }

        if isFemale {
            NSColor.black.setStroke()
            let lash = NSBezierPath()
            lash.lineWidth = 1.2
            lash.move(to: NSPoint(x: eyeX + 2, y: 67))
            lash.line(to: NSPoint(x: eyeX + 2 - (3 * dir), y: 70))
            lash.stroke()

            NSColor(calibratedRed: 0.95, green: 0.30, blue: 0.55, alpha: 1.0).setFill()
            let bowLeft = NSBezierPath()
            bowLeft.move(to: NSPoint(x: headCenterX, y: 75))
            bowLeft.line(to: NSPoint(x: headCenterX - 8, y: 80))
            bowLeft.line(to: NSPoint(x: headCenterX - 8, y: 70))
            bowLeft.close()
            bowLeft.fill()

            let bowRight = NSBezierPath()
            bowRight.move(to: NSPoint(x: headCenterX, y: 75))
            bowRight.line(to: NSPoint(x: headCenterX + 8, y: 80))
            bowRight.line(to: NSPoint(x: headCenterX + 8, y: 70))
            bowRight.close()
            bowRight.fill()

            NSBezierPath(ovalIn: NSRect(x: headCenterX - 2.5, y: 72.5, width: 5, height: 5)).fill()
        }

        NSColor(calibratedRed: 1.0, green: 0.55, blue: 0.0, alpha: 1.0).setStroke()
        let footOffset: CGFloat = (step % 2 == 0) ? 4 : -4
        let leftLimpLift: CGFloat = isLimping ? max(0, sin(limpPhase) * 6.0) : 0
        let rightLimpLift: CGFloat = isLimping ? max(0, cos(limpPhase) * 2.5) : 0

        let leftFoot = NSBezierPath()
        leftFoot.lineWidth = 3
        leftFoot.move(to: NSPoint(x: offsetX + 45 + footOffset, y: 22))
        leftFoot.line(to: NSPoint(x: offsetX + 45 + footOffset, y: 10 + leftLimpLift))
        leftFoot.stroke()

        let rightFoot = NSBezierPath()
        rightFoot.lineWidth = 3
        rightFoot.move(to: NSPoint(x: offsetX + 55 - footOffset, y: 22))
        rightFoot.line(to: NSPoint(x: offsetX + 55 - footOffset, y: 10 + rightLimpLift))
        rightFoot.stroke()

        if !isFemale {
            drawHat(hat, headCenterX: headCenterX, headTopY: 74, dir: dir)
        }
    }

    private func drawHeart(center: NSPoint, size: CGFloat) {
        NSColor(calibratedRed: 0.95, green: 0.20, blue: 0.42, alpha: 1.0).setFill()
        let path = NSBezierPath()
        let x = center.x
        let y = center.y
        path.move(to: NSPoint(x: x, y: y - size * 0.6))
        path.curve(
            to: NSPoint(x: x - size, y: y + size * 0.3),
            controlPoint1: NSPoint(x: x - size * 0.9, y: y - size * 0.1),
            controlPoint2: NSPoint(x: x - size, y: y + size * 0.1)
        )
        path.appendArc(
            withCenter: NSPoint(x: x - size * 0.5, y: y + size * 0.35),
            radius: size * 0.5,
            startAngle: 180,
            endAngle: 0,
            clockwise: true
        )
        path.appendArc(
            withCenter: NSPoint(x: x + size * 0.5, y: y + size * 0.35),
            radius: size * 0.5,
            startAngle: 180,
            endAngle: 0,
            clockwise: true
        )
        path.curve(
            to: NSPoint(x: x, y: y - size * 0.6),
            controlPoint1: NSPoint(x: x + size, y: y + size * 0.1),
            controlPoint2: NSPoint(x: x + size * 0.9, y: y - size * 0.1)
        )
        path.close()
        path.fill()
    }

    private func drawSnowHut(slideX: CGFloat) {
        let bx: CGFloat = 190 + slideX

        let roof = NSBezierPath()
        roof.move(to: NSPoint(x: bx - 15, y: 85))
        roof.line(to: NSPoint(x: bx + 145, y: 85))
        roof.line(to: NSPoint(x: bx + 65, y: 135))
        roof.close()
        NSColor(calibratedRed: 0.58, green: 0.21, blue: 0.13, alpha: 1.0).setFill()
        roof.fill()

        let snowRoof = NSBezierPath()
        snowRoof.move(to: NSPoint(x: bx - 15, y: 86))
        snowRoof.line(to: NSPoint(x: bx + 65, y: 128))
        snowRoof.curve(
            to: NSPoint(x: bx - 15, y: 93),
            controlPoint1: NSPoint(x: bx + 38, y: 108),
            controlPoint2: NSPoint(x: bx + 8, y: 100)
        )
        snowRoof.close()
        NSColor(calibratedWhite: 0.97, alpha: 1.0).setFill()
        snowRoof.fill()

        for i in 0..<4 {
            let dx = CGFloat(i) * 11
            let drip = NSBezierPath(ovalIn: NSRect(x: bx - 12 + dx, y: 82, width: 8, height: 6))
            drip.fill()
        }

        NSColor(calibratedRed: 0.76, green: 0.60, blue: 0.42, alpha: 1.0).setFill()
        NSBezierPath(rect: NSRect(x: bx, y: 0, width: 130, height: 85)).fill()

        NSColor(calibratedRed: 0.55, green: 0.38, blue: 0.22, alpha: 0.5).setStroke()
        for i in 0..<5 {
            let ly = CGFloat(i) * 17 + 9
            let log = NSBezierPath()
            log.lineWidth = 1.5
            log.move(to: NSPoint(x: bx, y: ly))
            log.line(to: NSPoint(x: bx + 130, y: ly))
            log.stroke()
        }

        NSColor(calibratedRed: 0.72, green: 0.86, blue: 0.96, alpha: 1.0).setFill()
        NSBezierPath(roundedRect: NSRect(x: bx + 10, y: 46, width: 24, height: 22), xRadius: 2, yRadius: 2).fill()
        NSColor(calibratedRed: 0.52, green: 0.36, blue: 0.20, alpha: 0.9).setStroke()
        let winBorder = NSBezierPath(roundedRect: NSRect(x: bx + 10, y: 46, width: 24, height: 22), xRadius: 2, yRadius: 2)
        winBorder.lineWidth = 1.5
        winBorder.stroke()
        let winV = NSBezierPath()
        winV.lineWidth = 1.5
        winV.move(to: NSPoint(x: bx + 22, y: 46))
        winV.line(to: NSPoint(x: bx + 22, y: 68))
        winV.stroke()
        let winH = NSBezierPath()
        winH.lineWidth = 1.5
        winH.move(to: NSPoint(x: bx + 10, y: 57))
        winH.line(to: NSPoint(x: bx + 34, y: 57))
        winH.stroke()
    }

    private func drawSnowPile(centerX: CGFloat, height: CGFloat) {
        let halfWidth: CGFloat = min(62, 28 + height * 0.55)
        let mound = NSBezierPath()
        mound.move(to: NSPoint(x: centerX - halfWidth, y: 0))
        mound.curve(
            to: NSPoint(x: centerX + halfWidth, y: 0),
            controlPoint1: NSPoint(x: centerX - halfWidth * 0.35, y: height),
            controlPoint2: NSPoint(x: centerX + halfWidth * 0.35, y: height)
        )
        mound.close()
        NSColor(calibratedWhite: 0.97, alpha: 1.0).setFill()
        mound.fill()
        NSColor(calibratedRed: 0.76, green: 0.88, blue: 0.98, alpha: 0.55).setStroke()
        mound.lineWidth = 1.5
        mound.stroke()
    }

    private func drawSnowmanFeatures(offsetX: CGFloat, facingRight: Bool) {
        let headX: CGFloat = offsetX + (facingRight ? 60 : 20)
        let dir: CGFloat = facingRight ? 1 : -1

        NSColor(calibratedWhite: 0.97, alpha: 0.86).setFill()
        NSBezierPath(ovalIn: NSRect(x: headX, y: 45, width: 30, height: 30)).fill()

        NSColor(calibratedWhite: 0.08, alpha: 1.0).setFill()
        let eyeX: CGFloat = facingRight ? headX + 17 : headX + 9
        NSBezierPath(ovalIn: NSRect(x: eyeX, y: 65, width: 5, height: 5)).fill()

        NSColor(calibratedRed: 1.0, green: 0.45, blue: 0.05, alpha: 1.0).setFill()
        let noseX: CGFloat = facingRight ? headX + 24 : headX + 6
        let carrot = NSBezierPath()
        carrot.move(to: NSPoint(x: noseX, y: 58))
        carrot.line(to: NSPoint(x: noseX + (11 * dir), y: 60))
        carrot.line(to: NSPoint(x: noseX, y: 62))
        carrot.close()
        carrot.fill()

        NSColor(calibratedWhite: 0.08, alpha: 1.0).setFill()
        let smileBaseX: CGFloat = facingRight ? headX + 10 : headX + 20
        for i in 0..<3 {
            let sx = smileBaseX + CGFloat(i) * 5 * dir
            let sy: CGFloat = 50 - abs(CGFloat(i) - 1) * 2
            NSBezierPath(ovalIn: NSRect(x: sx, y: sy, width: 3.5, height: 3.5)).fill()
        }
    }

    private func drawBigSnowball(centerX: CGFloat, radius: CGFloat, rollAngle: CGFloat) {
        let cy = radius

        NSColor(calibratedWhite: 0.97, alpha: 1.0).setFill()
        let ball = NSBezierPath(ovalIn: NSRect(x: centerX - radius, y: cy - radius, width: radius * 2, height: radius * 2))
        ball.fill()

        NSGraphicsContext.saveGraphicsState()
        ball.addClip()
        NSColor(calibratedRed: 0.76, green: 0.88, blue: 0.98, alpha: 0.55).setStroke()
        for i in 0..<5 {
            let a = rollAngle + CGFloat(i) * (.pi * 2.0 / 5.0)
            let lx = centerX + cos(a) * radius * 0.4
            let ly = cy + sin(a) * radius * 0.4
            let arc = NSBezierPath()
            arc.lineWidth = 1.5
            arc.appendArc(
                withCenter: NSPoint(x: lx, y: ly),
                radius: radius * 0.55,
                startAngle: (a * 180 / .pi),
                endAngle: (a * 180 / .pi) + 130
            )
            arc.stroke()
        }
        NSGraphicsContext.restoreGraphicsState()

        NSColor(calibratedRed: 0.76, green: 0.88, blue: 0.98, alpha: 0.85).setStroke()
        ball.lineWidth = 2.2
        ball.stroke()

        NSColor(calibratedRed: 0.76, green: 0.88, blue: 0.98, alpha: 0.28).setFill()
        NSBezierPath(ovalIn: NSRect(x: centerX - radius * 0.78, y: 0, width: radius * 1.56, height: 5)).fill()
    }

    private func drawEngulfedLimbs(centerX: CGFloat, radius: CGFloat, rollAngle: CGFloat) {
        let cy = radius
        NSColor(calibratedRed: 1.0, green: 0.55, blue: 0.0, alpha: 1.0).setStroke()
        let baseAngles: [CGFloat] = [-0.38, 0.28, 2.05, 2.72]
        for base in baseAngles {
            let a = base + rollAngle
            let bx = centerX + cos(a) * (radius - 5)
            let by = cy + sin(a) * (radius - 5)
            let ex = centerX + cos(a) * (radius + 15)
            let ey = cy + sin(a) * (radius + 15)
            let limb = NSBezierPath()
            limb.lineWidth = 3.5
            limb.lineCapStyle = .round
            limb.move(to: NSPoint(x: bx, y: by))
            limb.line(to: NSPoint(x: ex, y: ey))
            limb.stroke()
        }
    }

    private func drawHat(_ hat: Hat, headCenterX: CGFloat, headTopY: CGFloat, dir: CGFloat) {
        switch hat {
        case .none:
            break
        case .cowboy:
            NSColor(calibratedRed: 0.68, green: 0.45, blue: 0.22, alpha: 1.0).setFill()
            NSBezierPath(ovalIn: NSRect(x: headCenterX - 24, y: headTopY - 3, width: 48, height: 9)).fill()
            NSColor(calibratedRed: 0.62, green: 0.39, blue: 0.18, alpha: 1.0).setFill()
            let crown = NSBezierPath(roundedRect: NSRect(x: headCenterX - 13, y: headTopY + 1, width: 26, height: 11), xRadius: 5, yRadius: 5)
            crown.fill()
            NSColor(calibratedRed: 0.35, green: 0.18, blue: 0.08, alpha: 1.0).setFill()
            NSRect(x: headCenterX - 13, y: headTopY + 1, width: 26, height: 3).fill()
        case .baseballCap:
            let capTopY = headTopY - 4
            NSColor(calibratedRed: 0.15, green: 0.42, blue: 0.85, alpha: 1.0).setFill()
            let dome = NSBezierPath()
            dome.appendArc(withCenter: NSPoint(x: headCenterX, y: capTopY), radius: 15, startAngle: 0, endAngle: 180)
            dome.close()
            dome.fill()
            let brimStartX = dir > 0 ? headCenterX : headCenterX - 22
            NSBezierPath(roundedRect: NSRect(x: brimStartX, y: capTopY - 2, width: 22, height: 4), xRadius: 2, yRadius: 2).fill()
        case .topHat:
            NSColor(calibratedWhite: 0.12, alpha: 1.0).setFill()
            NSRect(x: headCenterX - 20, y: headTopY - 2, width: 40, height: 4).fill()
            NSRect(x: headCenterX - 12, y: headTopY + 1, width: 24, height: 18).fill()
            NSColor(calibratedRed: 0.78, green: 0.15, blue: 0.15, alpha: 1.0).setFill()
            NSRect(x: headCenterX - 12, y: headTopY + 2, width: 24, height: 3).fill()
            let eyeCenterX = headCenterX + 5.0 * dir
            NSColor(calibratedWhite: 0.72, alpha: 1.0).setStroke()
            let monocle = NSBezierPath(ovalIn: NSRect(x: eyeCenterX - 5.5, y: 59.5, width: 11, height: 11))
            monocle.lineWidth = 1.5
            monocle.stroke()
            NSColor(calibratedWhite: 0.45, alpha: 0.85).setStroke()
            let cord = NSBezierPath()
            cord.lineWidth = 0.9
            cord.move(to: NSPoint(x: eyeCenterX, y: 59.5))
            cord.line(to: NSPoint(x: eyeCenterX - 4.0 * dir, y: 50))
            cord.stroke()
        case .santaHat:
            NSColor(calibratedRed: 0.85, green: 0.12, blue: 0.15, alpha: 1.0).setFill()
            let cone = NSBezierPath()
            let tipX = headCenterX - (20.0 * dir)
            let tipY = headTopY + 24
            cone.move(to: NSPoint(x: headCenterX - 15, y: headTopY + 3))
            cone.line(to: NSPoint(x: headCenterX + 15, y: headTopY + 3))
            cone.line(to: NSPoint(x: tipX, y: tipY))
            cone.close()
            cone.fill()
            NSColor(calibratedRed: 0.60, green: 0.07, blue: 0.09, alpha: 0.85).setStroke()
            cone.lineWidth = 1.3
            cone.stroke()
            NSColor.white.setFill()
            NSBezierPath(roundedRect: NSRect(x: headCenterX - 17, y: headTopY - 2, width: 34, height: 8), xRadius: 4, yRadius: 4).fill()
            NSBezierPath(ovalIn: NSRect(x: tipX - 6, y: tipY - 6, width: 12, height: 12)).fill()
        case .reindeerHeadband:
            NSColor(calibratedRed: 0.52, green: 0.28, blue: 0.12, alpha: 1.0).setStroke()
            let band = NSBezierPath()
            band.appendArc(withCenter: NSPoint(x: headCenterX, y: headTopY - 12), radius: 15, startAngle: 20, endAngle: 160)
            band.lineWidth = 3
            band.stroke()
            for side in [-1.0 as CGFloat, 1.0 as CGFloat] {
                let baseX = headCenterX + (side * 10)
                let baseY = headTopY + 6
                let antler = NSBezierPath()
                antler.lineWidth = 2.5
                antler.move(to: NSPoint(x: baseX, y: baseY))
                antler.line(to: NSPoint(x: baseX + (side * 2), y: baseY + 12))
                antler.move(to: NSPoint(x: baseX + (side * 1), y: baseY + 6))
                antler.line(to: NSPoint(x: baseX + (side * 7), y: baseY + 10))
                antler.stroke()
            }
        case .fez:
            NSColor(calibratedRed: 0.72, green: 0.08, blue: 0.14, alpha: 1.0).setFill()
            let fezPath = NSBezierPath()
            fezPath.move(to: NSPoint(x: headCenterX - 12, y: headTopY))
            fezPath.line(to: NSPoint(x: headCenterX + 12, y: headTopY))
            fezPath.line(to: NSPoint(x: headCenterX + 10, y: headTopY + 14))
            fezPath.line(to: NSPoint(x: headCenterX - 10, y: headTopY + 14))
            fezPath.close()
            fezPath.fill()
            NSColor.black.setStroke()
            let tassel = NSBezierPath()
            tassel.lineWidth = 2
            tassel.move(to: NSPoint(x: headCenterX, y: headTopY + 14))
            tassel.line(to: NSPoint(x: headCenterX - (10 * dir), y: headTopY + 4))
            tassel.stroke()
        case .beanie:
            NSColor(calibratedRed: 0.22, green: 0.56, blue: 0.48, alpha: 1.0).setFill()
            let dome = NSBezierPath()
            dome.appendArc(withCenter: NSPoint(x: headCenterX, y: headTopY + 1), radius: 14, startAngle: 0, endAngle: 180)
            dome.close()
            dome.fill()
            NSColor(calibratedRed: 0.16, green: 0.44, blue: 0.38, alpha: 1.0).setFill()
            NSBezierPath(roundedRect: NSRect(x: headCenterX - 15, y: headTopY - 2, width: 30, height: 5), xRadius: 2, yRadius: 2).fill()
            NSColor(calibratedRed: 0.95, green: 0.90, blue: 0.75, alpha: 1.0).setFill()
            NSBezierPath(ovalIn: NSRect(x: headCenterX - 5, y: headTopY + 13, width: 10, height: 10)).fill()
        }
    }
}
