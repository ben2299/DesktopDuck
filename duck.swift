import Cocoa

enum DuckColour: CaseIterable {
    case yellow
    case blue
    case green
    case red
    case white
    case black

    var title: String {
        switch self {
        case .yellow: return "Yellow (Default)"
        case .blue:   return "Blue"
        case .green:  return "Green"
        case .red:    return "Red"
        case .white:  return "White"
        case .black:  return "Black"
        }
    }

    var normalColor: NSColor {
        switch self {
        case .yellow: return NSColor(calibratedRed: 1.0,  green: 0.84, blue: 0.0,  alpha: 1.0)
        case .blue:   return NSColor(calibratedRed: 0.20, green: 0.55, blue: 0.95, alpha: 1.0)
        case .green:  return NSColor(calibratedRed: 0.22, green: 0.76, blue: 0.28, alpha: 1.0)
        case .red:    return NSColor(calibratedRed: 0.90, green: 0.18, blue: 0.18, alpha: 1.0)
        case .white:  return NSColor(calibratedWhite: 0.96, alpha: 1.0)
        case .black:  return NSColor(calibratedWhite: 0.12, alpha: 1.0)
        }
    }

    var exhaustedColor: NSColor {
        switch self {
        case .yellow: return NSColor(calibratedRed: 0.92, green: 0.78, blue: 0.12, alpha: 1.0)
        case .blue:   return NSColor(calibratedRed: 0.15, green: 0.42, blue: 0.76, alpha: 1.0)
        case .green:  return NSColor(calibratedRed: 0.17, green: 0.58, blue: 0.21, alpha: 1.0)
        case .red:    return NSColor(calibratedRed: 0.70, green: 0.14, blue: 0.14, alpha: 1.0)
        case .white:  return NSColor(calibratedWhite: 0.80, alpha: 1.0)
        case .black:  return NSColor(calibratedWhite: 0.22, alpha: 1.0)
        }
    }
}

enum Hat: CaseIterable {
    case none
    case cowboy
    case baseballCap
    case topHat
    case santaHat
    case reindeerHeadband
    case fez
    case beanie

    static var wearables: [Hat] {
        allCases.filter { $0 != .none }
    }
}

enum RomancePhase {
    case none
    case entering                // Female duck walks in from the side
    case impressing              // He shows off, cycles hats, and delivers a pickup line
    case accepted                // He says "Back in 2!" and they walk off-screen together
    case away                    // Both are off-screen temporarily after acceptance
    case returning               // He walks back in and declares she is the one
    case rejected                // She leaves while he reacts heartbroken
    case cryingOffScreen         // He walks off-screen crying in the opposite direction
    case heartbrokenAway         // He stays off-screen recovering from heartbreak
    case returningFromHeartbreak // He walks back in over his heartbreak
}

enum LightsaberPhase {
    case none
    case entering       // Darth Vader walks in with his red lightsaber
    case dueling        // Both ducks swing lightsabers and spark at the clash point
    case finishing      // Vader retreats or duck celebrates
}

enum YodaPhase {
    case none
    case entering       // Cartoon Yoda walks in and exchanges brief dialogue
    case forceGrab      // Force energy lifts the duck before the fling
    case flinging       // Duck flies off-screen while Yoda stays anchored in his own window
    case forceVanish    // Yoda says goodbye and fades out with the Force
    case away           // Duck is off-screen for 60 seconds
    case returning      // Exhausted duck walks back in and speaks to the user
}

enum LaptopPhase {
    case none
    case typing         // Duck pulls out a laptop and types silently for 2 minutes
}

enum FootprintTrailPhase {
    case none
    case walkingTrail   // Drops muddy footprints one by one with a connecting trail
}

enum LeafPilePhase {
    case none
    case leaping        // Duck hops up and shouts "Wheeeeeeeee!" into a pile of leaves
    case rustling       // Duck lands and wiggles inside the autumn leaf pile
    case exiting        // Duck steps out of the pile after leaf fun
}

enum LemonadeStandPhase {
    case none
    case waddlingToStand  // Duck waddles up to the lemonade stand
    case askingGrapes     // Duck asks if they have any grapes
    case standReply       // Stand owner explains they only have lemonade
    case waddlingAway     // Duck waddles away from the stand
}

enum ShieldThrowPhase {
    case none
    case windingUp        // Duck aims toward the screen and announces the throw
    case flyingTowardUser // Shield scales up and spins toward the viewer
    case impactFlash      // Shield hits the screen with crack lines and flash
    case rebounding       // Shield pulls back away from the screen
}

enum UFOPhase {
    case none
    case ufoArriving      // UFO glides in above the duck
    case tractorBeam      // Tractor beam lights up and locks onto the duck
    case ascendingIntoUfo // Duck rises up into the spaceship
    case flyingAway       // Spaceship zips off-screen with the duck
    case away             // Duck is aboard the UFO temporarily
    case ufoReturning     // UFO glides back in above the drop-off spot
    case droppingOff      // Tractor beam lowers the duck back down
    case returningLimping // Duck limps and refuses to talk about it
}

struct PaperBallState {
    var position: NSPoint
    var velocity: NSPoint
    var rotation: CGFloat
    var ticksRemaining: Int
}

struct LeafParticle {
    var xOffset: CGFloat
    var yOffset: CGFloat
    var vx: CGFloat
    var vy: CGFloat
    var angleDeg: CGFloat
    var angularVel: CGFloat
    var width: CGFloat
    var height: CGFloat
    var color: NSColor
    var isFront: Bool
}

func drawStarShield(center: NSPoint, radius: CGFloat, rotationDeg: CGFloat) {
    guard radius > 1.0 else { return }

    NSGraphicsContext.saveGraphicsState()
    let xform = NSAffineTransform()
    xform.translateX(by: center.x, yBy: center.y)
    xform.rotate(byDegrees: rotationDeg)
    xform.concat()

    let red = NSColor(calibratedRed: 0.78, green: 0.11, blue: 0.14, alpha: 1.0)
    let silver = NSColor(calibratedWhite: 0.90, alpha: 1.0)
    let blue = NSColor(calibratedRed: 0.11, green: 0.30, blue: 0.68, alpha: 1.0)
    let rim = NSColor(calibratedWhite: 0.12, alpha: 0.9)

    let rings: [(CGFloat, NSColor)] = [
        (radius, red),
        (radius * 0.78, silver),
        (radius * 0.56, red),
        (radius * 0.36, blue)
    ]

    for (r, fill) in rings {
        fill.setFill()
        NSBezierPath(ovalIn: NSRect(x: -r, y: -r, width: r * 2, height: r * 2)).fill()
    }

    let outerR = radius * 0.31
    let innerR = radius * 0.12
    let star = NSBezierPath()
    for i in 0..<10 {
        let angle = (-CGFloat.pi / 2.0) + CGFloat(i) * (.pi / 5.0)
        let rad = (i % 2 == 0) ? outerR : innerR
        let pt = NSPoint(x: cos(angle) * rad, y: sin(angle) * rad)
        if i == 0 {
            star.move(to: pt)
        } else {
            star.line(to: pt)
        }
    }
    star.close()
    silver.setFill()
    star.fill()

    rim.setStroke()
    let outerEdge = NSBezierPath(ovalIn: NSRect(x: -radius, y: -radius, width: radius * 2, height: radius * 2))
    outerEdge.lineWidth = max(1.2, radius * 0.025)
    outerEdge.stroke()

    NSGraphicsContext.restoreGraphicsState()
}

class ShieldThrowView: NSView {
    var shieldCenter: NSPoint = .zero
    var shieldRadius: CGFloat = 16
    var shieldAngle: CGFloat = 0
    var showShield = false
    var impactAlpha: CGFloat = 0

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        if impactAlpha > 0.01 {
            drawScreenImpact(at: shieldCenter, alpha: impactAlpha)
        }

        if showShield {
            drawStarShield(center: shieldCenter, radius: shieldRadius, rotationDeg: shieldAngle)
        }
    }

    private func drawScreenImpact(at center: NSPoint, alpha: CGFloat) {
        NSColor(calibratedWhite: 1.0, alpha: alpha * 0.35).setFill()
        NSBezierPath(ovalIn: NSRect(x: center.x - 165, y: center.y - 165, width: 330, height: 330)).fill()

        NSColor(calibratedWhite: 0.96, alpha: min(1.0, alpha * 1.1)).setStroke()
        let angles: [CGFloat] = [0.2, 0.95, 1.75, 2.5, 3.35, 4.15, 5.05, 5.75]
        for (idx, baseAngle) in angles.enumerated() {
            let len: CGFloat = 155 + CGFloat(idx % 3) * 32
            let midAngle = baseAngle + ((idx % 2 == 0) ? 0.08 : -0.08)
            let midPt = NSPoint(
                x: center.x + cos(midAngle) * (len * 0.55),
                y: center.y + sin(midAngle) * (len * 0.55)
            )
            let endPt = NSPoint(
                x: center.x + cos(baseAngle) * len,
                y: center.y + sin(baseAngle) * len
            )

            let crack = NSBezierPath()
            crack.lineWidth = (idx % 2 == 0) ? 2.4 : 1.5
            crack.lineCapStyle = .round
            crack.move(to: center)
            crack.line(to: midPt)
            crack.line(to: endPt)
            crack.stroke()
        }
    }
}

class UfoOverlayView: NSView {
    var showTractorBeam = false
    var beamPulse: CGFloat = 0
    var ufoX: CGFloat = 110
    var ufoY: CGFloat = 148
    var fadeAlpha: CGFloat = 1.0

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current?.cgContext.setAlpha(fadeAlpha)

        if showTractorBeam {
            drawTractorBeam(fromX: ufoX, topY: ufoY + 6, bottomY: 36, pulse: beamPulse)
        }

        drawUfo(centerX: ufoX, centerY: ufoY)
        NSGraphicsContext.restoreGraphicsState()
    }

    private func drawTractorBeam(fromX: CGFloat, topY: CGFloat, bottomY: CGFloat, pulse: CGFloat) {
        let wave = sin(pulse) * 4.0
        let beam = NSBezierPath()
        beam.move(to: NSPoint(x: fromX - 16, y: topY))
        beam.line(to: NSPoint(x: fromX + 16, y: topY))
        beam.line(to: NSPoint(x: fromX + 38 + wave, y: bottomY))
        beam.line(to: NSPoint(x: fromX - 38 - wave, y: bottomY))
        beam.close()

        NSColor(calibratedRed: 0.25, green: 0.96, blue: 0.52, alpha: 0.26).setFill()
        beam.fill()

        NSColor(calibratedRed: 0.45, green: 1.0, blue: 0.68, alpha: 0.55).setStroke()
        beam.lineWidth = 1.5
        beam.stroke()
    }

    private func drawUfo(centerX: CGFloat, centerY: CGFloat) {
        let domeColor = NSColor(calibratedRed: 0.58, green: 0.90, blue: 0.98, alpha: 0.88)
        let hullColor = NSColor(calibratedWhite: 0.68, alpha: 1.0)
        let rimColor = NSColor(calibratedWhite: 0.25, alpha: 1.0)

        domeColor.setFill()
        rimColor.setStroke()
        let dome = NSBezierPath()
        dome.appendArc(withCenter: NSPoint(x: centerX, y: centerY + 4), radius: 20, startAngle: 0, endAngle: 180)
        dome.close()
        dome.lineWidth = 1.8
        dome.fill()
        dome.stroke()

        hullColor.setFill()
        let saucer = NSBezierPath(ovalIn: NSRect(x: centerX - 42, y: centerY - 7, width: 84, height: 18))
        saucer.lineWidth = 2.0
        saucer.fill()
        saucer.stroke()

        let lightColors: [NSColor] = [
            NSColor(calibratedRed: 1.0, green: 0.85, blue: 0.15, alpha: 1.0),
            NSColor(calibratedRed: 0.20, green: 0.95, blue: 0.55, alpha: 1.0),
            NSColor(calibratedRed: 1.0, green: 0.30, blue: 0.45, alpha: 1.0)
        ]
        for i in -2...2 {
            let lx = centerX + CGFloat(i) * 14
            lightColors[abs(i) % lightColors.count].setFill()
            NSBezierPath(ovalIn: NSRect(x: lx - 3, y: centerY - 3, width: 6, height: 5)).fill()
        }
    }
}

class FootprintView: NSView {
    var facingRight = true
    var isLeftFoot = true
    var trailVector: NSPoint = .zero

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        let footCenter = NSPoint(x: bounds.midX, y: bounds.midY)

        if hypot(trailVector.x, trailVector.y) > 1.0 {
            let prevCenter = NSPoint(x: footCenter.x - trailVector.x, y: footCenter.y - trailVector.y)
            let trail = NSBezierPath()
            trail.lineWidth = 2.0
            trail.lineCapStyle = .round
            let pattern: [CGFloat] = [5.0, 5.0]
            trail.setLineDash(pattern, count: 2, phase: 0)
            trail.move(to: prevCenter)
            trail.line(to: footCenter)
            NSColor(calibratedRed: 0.36, green: 0.21, blue: 0.09, alpha: 0.55).setStroke()
            trail.stroke()
        }

        let mudBase = NSColor(calibratedRed: 0.42, green: 0.25, blue: 0.11, alpha: 0.94)
        let mudDark = NSColor(calibratedRed: 0.27, green: 0.15, blue: 0.06, alpha: 0.9)
        mudBase.setFill()

        let xOffset: CGFloat = footCenter.x - 5 + (isLeftFoot ? -2.0 : 2.0)
        let yOffset: CGFloat = footCenter.y - 4 + (isLeftFoot ? 2.0 : -2.0)

        let toes = NSBezierPath(ovalIn: NSRect(x: xOffset, y: yOffset + 4, width: 9, height: 6))
        toes.fill()

        let web = NSBezierPath(ovalIn: NSRect(x: xOffset + (facingRight ? -2 : 2), y: yOffset, width: 7, height: 6))
        web.fill()

        mudDark.setFill()
        NSBezierPath(ovalIn: NSRect(x: xOffset + 2, y: yOffset + 1, width: 3, height: 2)).fill()
        NSBezierPath(ovalIn: NSRect(x: xOffset + (facingRight ? 5 : 1), y: yOffset + 6, width: 2.5, height: 2)).fill()
        NSBezierPath(ovalIn: NSRect(x: xOffset + (facingRight ? -5 : 9), y: yOffset + 2, width: 2, height: 2)).fill()
    }
}

class LemonadeStandView: NSView {
    var speechText: String? = nil

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        if let text = speechText {
            drawSpeechBubble(
                text: text,
                bubbleRect: NSRect(x: 12, y: 146, width: 186, height: 54),
                pointerTipX: 112
            )
        }

        drawLemonadeMan(centerX: 118, baseY: 12)
        drawLemonadeStand(originX: 68, baseY: 12)
    }

    private func drawLemonadeMan(centerX: CGFloat, baseY: CGFloat) {
        let outline = NSColor(calibratedWhite: 0.08, alpha: 1.0)
        let skin = NSColor(calibratedRed: 0.96, green: 0.74, blue: 0.60, alpha: 1.0)
        let hair = NSColor(calibratedRed: 0.56, green: 0.30, blue: 0.16, alpha: 1.0)
        let shirt = NSColor(calibratedRed: 0.24, green: 0.56, blue: 0.92, alpha: 1.0)
        let pants = NSColor(calibratedRed: 0.42, green: 0.46, blue: 0.52, alpha: 1.0)
        let shoe = NSColor(calibratedRed: 0.46, green: 0.08, blue: 0.14, alpha: 1.0)

        shoe.setFill()
        NSBezierPath(roundedRect: NSRect(x: centerX - 16, y: baseY, width: 13, height: 7), xRadius: 3, yRadius: 3).fill()
        NSBezierPath(roundedRect: NSRect(x: centerX + 4, y: baseY, width: 13, height: 7), xRadius: 3, yRadius: 3).fill()

        pants.setFill()
        NSBezierPath(roundedRect: NSRect(x: centerX - 14, y: baseY + 6, width: 10, height: 22), xRadius: 3, yRadius: 3).fill()
        NSBezierPath(roundedRect: NSRect(x: centerX + 5, y: baseY + 6, width: 10, height: 22), xRadius: 3, yRadius: 3).fill()

        shirt.setFill()
        outline.setStroke()
        let torso = NSBezierPath(roundedRect: NSRect(x: centerX - 15, y: baseY + 26, width: 30, height: 28), xRadius: 8, yRadius: 8)
        torso.lineWidth = 2.0
        torso.fill()
        torso.stroke()

        skin.setFill()
        let head = NSBezierPath(ovalIn: NSRect(x: centerX - 14, y: baseY + 53, width: 28, height: 28))
        head.lineWidth = 2.0
        head.fill()
        head.stroke()

        hair.setFill()
        let puffs: [NSRect] = [
            NSRect(x: centerX - 17, y: baseY + 67, width: 10, height: 10),
            NSRect(x: centerX - 11, y: baseY + 73, width: 11, height: 11),
            NSRect(x: centerX - 2, y: baseY + 74, width: 11, height: 11),
            NSRect(x: centerX + 7, y: baseY + 71, width: 10, height: 10),
            NSRect(x: centerX + 10, y: baseY + 64, width: 9, height: 9)
        ]
        for rect in puffs {
            let puff = NSBezierPath(ovalIn: rect)
            puff.lineWidth = 1.6
            puff.fill()
            puff.stroke()
        }

        NSColor.black.setFill()
        NSBezierPath(ovalIn: NSRect(x: centerX - 8, y: baseY + 65, width: 4, height: 5)).fill()
        NSBezierPath(ovalIn: NSRect(x: centerX + 1, y: baseY + 65, width: 4, height: 5)).fill()
        NSColor.white.setFill()
        NSBezierPath(ovalIn: NSRect(x: centerX - 7.5, y: baseY + 66.5, width: 1.8, height: 2.0)).fill()
        NSBezierPath(ovalIn: NSRect(x: centerX + 1.5, y: baseY + 66.5, width: 1.8, height: 2.0)).fill()

        outline.setStroke()
        let smile = NSBezierPath()
        smile.lineWidth = 1.8
        smile.lineCapStyle = .round
        smile.move(to: NSPoint(x: centerX - 7, y: baseY + 59))
        smile.curve(
            to: NSPoint(x: centerX + 5, y: baseY + 59),
            controlPoint1: NSPoint(x: centerX - 4, y: baseY + 55),
            controlPoint2: NSPoint(x: centerX + 2, y: baseY + 55)
        )
        smile.stroke()
    }

    private func drawLemonadeStand(originX: CGFloat, baseY: CGFloat) {
        let wood = NSColor(calibratedRed: 0.72, green: 0.46, blue: 0.22, alpha: 1.0)
        let woodDark = NSColor(calibratedRed: 0.50, green: 0.30, blue: 0.13, alpha: 1.0)
        let outline = NSColor(calibratedWhite: 0.12, alpha: 1.0)

        wood.setFill()
        outline.setStroke()
        let counter = NSBezierPath(roundedRect: NSRect(x: originX, y: baseY, width: 104, height: 42), xRadius: 4, yRadius: 4)
        counter.lineWidth = 2.0
        counter.fill()
        counter.stroke()

        woodDark.setFill()
        let topBar = NSBezierPath(roundedRect: NSRect(x: originX - 3, y: baseY + 38, width: 110, height: 7), xRadius: 2, yRadius: 2)
        topBar.lineWidth = 1.8
        topBar.fill()
        topBar.stroke()

        NSColor(calibratedRed: 0.98, green: 0.86, blue: 0.20, alpha: 0.92).setFill()
        let pitcher = NSBezierPath(roundedRect: NSRect(x: originX + 14, y: baseY + 45, width: 16, height: 18), xRadius: 3, yRadius: 3)
        pitcher.lineWidth = 1.5
        pitcher.fill()
        pitcher.stroke()

        NSColor(calibratedWhite: 0.96, alpha: 0.9).setFill()
        let cup = NSBezierPath(roundedRect: NSRect(x: originX + 35, y: baseY + 45, width: 10, height: 12), xRadius: 2, yRadius: 2)
        cup.lineWidth = 1.4
        cup.fill()
        cup.stroke()

        woodDark.setFill()
        NSBezierPath(rect: NSRect(x: originX + 8, y: baseY + 45, width: 5, height: 52)).fill()
        NSBezierPath(rect: NSRect(x: originX + 91, y: baseY + 45, width: 5, height: 52)).fill()

        wood.setFill()
        let sign = NSBezierPath(roundedRect: NSRect(x: originX + 2, y: baseY + 76, width: 100, height: 22), xRadius: 4, yRadius: 4)
        sign.lineWidth = 2.0
        sign.fill()
        sign.stroke()

        let attrs: [NSAttributedString.Key: Any] = [
            .font: NSFont.systemFont(ofSize: 10, weight: .bold),
            .foregroundColor: woodDark
        ]
        ("LEMONADE" as NSString).draw(at: NSPoint(x: originX + 18, y: baseY + 82), withAttributes: attrs)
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
}

class YodaOverlayView: NSView {
    var speechText: String? = nil
    var step = 0
    var forceActive = false
    var fadeAlpha: CGFloat = 1.0

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current?.cgContext.setAlpha(fadeAlpha)

        if let text = speechText {
            drawSpeechBubble(
                text: text,
                bubbleRect: NSRect(x: 16, y: 146, width: 178, height: 52),
                pointerTipX: 75
            )
        }

        drawCartoonYoda(offsetX: 25, step: step, forceActive: forceActive)
        NSGraphicsContext.restoreGraphicsState()
    }

    private func drawCartoonYoda(offsetX: CGFloat, step: Int, forceActive: Bool) {
        let headX: CGFloat = offsetX + 20
        let dir: CGFloat = -1
        let yodaGreen = NSColor(calibratedRed: 0.49, green: 0.73, blue: 0.31, alpha: 1.0)
        let yodaShadow = NSColor(calibratedRed: 0.34, green: 0.54, blue: 0.21, alpha: 1.0)
        let robeTan = NSColor(calibratedRed: 0.63, green: 0.52, blue: 0.33, alpha: 1.0)
        let robeFold = NSColor(calibratedRed: 0.44, green: 0.35, blue: 0.21, alpha: 1.0)

        robeTan.setFill()
        NSBezierPath(roundedRect: NSRect(x: offsetX + 31, y: 18, width: 38, height: 30), xRadius: 12, yRadius: 12).fill()

        robeFold.setStroke()
        let collar = NSBezierPath()
        collar.lineWidth = 2.0
        collar.move(to: NSPoint(x: offsetX + 43, y: 47))
        collar.line(to: NSPoint(x: offsetX + 50, y: 36))
        collar.line(to: NSPoint(x: offsetX + 57, y: 47))
        collar.stroke()

        if !forceActive {
            NSColor(calibratedRed: 0.42, green: 0.27, blue: 0.13, alpha: 1.0).setStroke()
            let caneX = offsetX + 26
            let cane = NSBezierPath()
            cane.lineWidth = 2.6
            cane.lineCapStyle = .round
            cane.move(to: NSPoint(x: caneX, y: 10))
            cane.line(to: NSPoint(x: caneX + (dir * 2), y: 46))
            cane.stroke()
        }

        let earY: CGFloat = 57
        let leftTip = NSPoint(x: headX - 15, y: earY + 1)
        let rightTip = NSPoint(x: headX + 41, y: earY + 1)

        yodaGreen.setFill()
        let leftEar = NSBezierPath()
        leftEar.move(to: NSPoint(x: headX + 5, y: earY - 4))
        leftEar.curve(to: leftTip, controlPoint1: NSPoint(x: headX - 5, y: earY - 2), controlPoint2: NSPoint(x: headX - 11, y: earY - 1))
        leftEar.curve(to: NSPoint(x: headX + 5, y: earY + 5), controlPoint1: NSPoint(x: headX - 10, y: earY + 4), controlPoint2: NSPoint(x: headX - 3, y: earY + 5))
        leftEar.close()
        leftEar.fill()

        let rightEar = NSBezierPath()
        rightEar.move(to: NSPoint(x: headX + 23, y: earY - 4))
        rightEar.curve(to: rightTip, controlPoint1: NSPoint(x: headX + 33, y: earY - 2), controlPoint2: NSPoint(x: headX + 39, y: earY - 1))
        rightEar.curve(to: NSPoint(x: headX + 23, y: earY + 5), controlPoint1: NSPoint(x: headX + 38, y: earY + 4), controlPoint2: NSPoint(x: headX + 31, y: earY + 5))
        rightEar.close()
        rightEar.fill()

        yodaShadow.setStroke()
        let earCrease = NSBezierPath()
        earCrease.lineWidth = 1.2
        earCrease.move(to: NSPoint(x: headX + 3, y: earY))
        earCrease.line(to: NSPoint(x: headX - 9, y: earY + 1))
        earCrease.move(to: NSPoint(x: headX + 25, y: earY))
        earCrease.line(to: NSPoint(x: headX + 37, y: earY + 1))
        earCrease.stroke()

        yodaGreen.setFill()
        NSBezierPath(ovalIn: NSRect(x: headX + 2, y: 45, width: 24, height: 25)).fill()
        NSBezierPath(ovalIn: NSRect(x: headX + 5, y: 43, width: 18, height: 12)).fill()

        NSColor(calibratedWhite: 0.95, alpha: 1.0).setFill()
        NSBezierPath(ovalIn: NSRect(x: headX - 1, y: 59, width: 6, height: 5)).fill()
        NSBezierPath(ovalIn: NSRect(x: headX + 23, y: 59, width: 6, height: 5)).fill()

        let eyeX: CGFloat = headX + 6
        NSColor.white.setFill()
        NSBezierPath(ovalIn: NSRect(x: eyeX, y: 56, width: 5, height: 5)).fill()
        NSColor.black.setFill()
        NSBezierPath(ovalIn: NSRect(x: eyeX + 1, y: 57, width: 2.5, height: 2.5)).fill()

        yodaShadow.setStroke()
        let brow = NSBezierPath()
        brow.lineWidth = 1.6
        brow.move(to: NSPoint(x: headX + 6, y: 62))
        brow.line(to: NSPoint(x: headX + 22, y: 62))
        brow.stroke()

        let mouth = NSBezierPath()
        mouth.lineWidth = 1.4
        let mouthX = headX + 8
        mouth.move(to: NSPoint(x: mouthX - 3, y: 48))
        mouth.curve(
            to: NSPoint(x: mouthX + 3, y: 48),
            controlPoint1: NSPoint(x: mouthX - 1, y: 46.5),
            controlPoint2: NSPoint(x: mouthX + 1, y: 46.5)
        )
        mouth.stroke()

        if forceActive {
            yodaGreen.setStroke()
            let arm = NSBezierPath()
            arm.lineWidth = 3.5
            arm.lineCapStyle = .round
            let handX = offsetX + 50 + (dir * 16)
            let handY: CGFloat = 53
            arm.move(to: NSPoint(x: offsetX + 50, y: 40))
            arm.line(to: NSPoint(x: handX, y: handY))
            arm.stroke()

            NSColor(calibratedRed: 0.25, green: 0.80, blue: 1.0, alpha: 0.35).setFill()
            NSBezierPath(ovalIn: NSRect(x: handX - 8, y: handY - 8, width: 16, height: 16)).fill()
            NSColor(calibratedRed: 0.35, green: 0.88, blue: 1.0, alpha: 0.85).setFill()
            NSBezierPath(ovalIn: NSRect(x: handX - 4.5, y: handY - 4.5, width: 9, height: 9)).fill()
        }

        yodaGreen.setStroke()
        let footOffset: CGFloat = (step % 2 == 0) ? 3 : -3
        let leftFoot = NSBezierPath()
        leftFoot.lineWidth = 2.8
        leftFoot.move(to: NSPoint(x: offsetX + 45 + footOffset, y: 19))
        leftFoot.line(to: NSPoint(x: offsetX + 45 + footOffset, y: 10))
        leftFoot.stroke()

        let rightFoot = NSBezierPath()
        rightFoot.lineWidth = 2.8
        rightFoot.move(to: NSPoint(x: offsetX + 54 - footOffset, y: 19))
        rightFoot.line(to: NSPoint(x: offsetX + 54 - footOffset, y: 10))
        rightFoot.stroke()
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
}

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
        NSGraphicsContext.restoreGraphicsState()

        if showLeafPile {
            drawFrontLeaves(centerX: maleOffsetX + 50, baseY: 14)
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

    private func drawFrontLeaves(centerX: CGFloat, baseY: CGFloat) {
        let moundColors = [
            NSColor(calibratedRed: 0.86, green: 0.35, blue: 0.08, alpha: 0.98),
            NSColor(calibratedRed: 0.94, green: 0.63, blue: 0.11, alpha: 0.98),
            NSColor(calibratedRed: 0.70, green: 0.23, blue: 0.07, alpha: 0.98)
        ]
        for idx in 0..<9 {
            let f = CGFloat(idx)
            let xOff = (f - 4.0) * 7.5
            let yOff = 4.0 + (1.0 - abs(f - 4.0) / 4.5) * 6.0
            drawLeaf(
                center: NSPoint(x: centerX + xOff, y: baseY + yOff),
                width: 17,
                height: 10,
                angleDeg: (f - 4.0) * 6.0,
                color: moundColors[idx % moundColors.count]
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
        case .santaHat:
            NSColor(calibratedRed: 0.85, green: 0.12, blue: 0.15, alpha: 1.0).setFill()
            let cone = NSBezierPath()
            let tipX = headCenterX - (18 * dir)
            let tipY = headTopY + 8
            cone.move(to: NSPoint(x: headCenterX - 14, y: headTopY + 1))
            cone.line(to: NSPoint(x: headCenterX + 14, y: headTopY + 1))
            cone.line(to: NSPoint(x: tipX, y: tipY))
            cone.close()
            cone.fill()
            NSColor.white.setFill()
            NSBezierPath(roundedRect: NSRect(x: headCenterX - 16, y: headTopY - 2, width: 32, height: 6), xRadius: 3, yRadius: 3).fill()
            NSBezierPath(ovalIn: NSRect(x: tipX - 4, y: tipY - 4, width: 8, height: 8)).fill()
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

class AppDelegate: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    var duckView: DuckView!
    var statusItem: NSStatusItem!
    var yodaWindow: NSWindow?
    var yodaView: YodaOverlayView?
    var lemonadeWindow: NSWindow?
    var lemonadeView: LemonadeStandView?
    var shieldWindow: NSWindow?
    var shieldView: ShieldThrowView?
    var ufoWindow: NSWindow?
    var ufoView: UfoOverlayView?
    var dx: CGFloat = 2.5
    var dy: CGFloat = 1.2
    var hideBubbleTimer: Timer?
    var lastQuote: String?
    var lastHurtQuote: String?

    // UFO abduction sketch state
    var ufoPhase: UFOPhase = .none
    var ufoTicks: Int = 0
    var savedLocationBeforeUfo: NSPoint = .zero

    // Shield throw sketch state
    var shieldPhase: ShieldThrowPhase = .none
    var shieldTicks: Int = 0
    var shieldLaunchPoint: NSPoint = .zero
    var shieldImpactPoint: NSPoint = .zero

    // Footprint trail sketch state
    var trailPhase: FootprintTrailPhase = .none
    var trailFootprintsDropped: Int = 0
    var trailStepCounter: Int = 0
    let trailSpacingSteps: Int = 3
    let targetTrailFootprints: Int = Int.random(in: 30..<300)
    var lastTrailCenter: NSPoint? = nil
    var activeFootprintWindows: [NSWindow] = []
    var footprintFadeTimer: Timer?

    // Leaf pile sketch state
    var leafPilePhase: LeafPilePhase = .none
    var leafPileTicks: Int = 0

    // Lemonade stand sketch state
    var lemonadePhase: LemonadeStandPhase = .none
    var lemonadeTicks: Int = 0
    var lemonadeTargetX: CGFloat = 0

    // Romance sketch state
    var romancePhase: RomancePhase = .none
    var phaseTicks: Int = 0
    var savedLocationBeforeExit: NSPoint = .zero
    var cryExitDirection: CGFloat = -1.0
    var didFallInLove = false

    // Lightsaber duel sketch state
    var lightsaberPhase: LightsaberPhase = .none
    var duelTicks: Int = 0

    // Yoda Force sketch state
    var yodaPhase: YodaPhase = .none
    var yodaTicks: Int = 0

    // Laptop typing sketch state
    var laptopPhase: LaptopPhase = .none
    var laptopTicks: Int = 0
    let laptopDurationTicks: Int = 1500

    // Mouse idle & paper ball wake-up state
    var lastMouseActivity: Date = Date()
    var lastPaperBallTime: Date = .distantPast
    let idleThreshold: TimeInterval = 600
    let paperBallCooldown: TimeInterval = 90

    // Shared 70% sketch roll every 7 minutes
    let sketchCheckInterval: TimeInterval = 420
    let sketchChance: Double = 0.7

    let quotes = [
        "Quack! You're doing great. Keep pushing forward!",
        "Small steps every day still move you across the pond.",
        "Drink some water and unclench your jaw!",
        "You don't have to finish everything right now—just start.",
        "Even a tiny duck can cross a big screen. You've got this.",
        "Take a deep breath. Progress over perfection!",
        "Reminder: You've survived every single tough day so far.",
        "Done is better than perfect. Ship the thing!",
        "One task at a time. Don't try to boil the whole pond.",
        "Future you is going to be so glad you kept going today.",
        "Drop your shoulders away from your ears. Now carry on!",
        "You're allowed to take a 5-minute break without guilt.",
        "Momentum beats motivation. Just do the next tiny step.",
        "A messy first draft is still way ahead of a blank page.",
        "Look how far you've come compared to a year ago.",
        "Slow progress is still progress. Keep waddling!",
        "Focus on what you can control right now; let the rest wait.",
        "You've solved hard problems before, and you'll solve this one too.",
        "Rest is part of the work, not a reward for burning out.",
        "Nobody expects you to have it all figured out today.",
        "Twenty minutes of focused effort changes the whole afternoon.",
        "Be as patient with yourself as you would be with a friend.",
        "Stuck? Step away from the keyboard for two minutes.",
        "Consistency beats intensity. Showing up today counts.",
        "Your best today might look different from yesterday—and that's okay.",
        "Close three tabs you don't need. Instant mental clarity!",
        "Big goals are just tiny habits stacked on top of each other.",
        "Don't let a minor setback ruin a perfectly good day.",
        "You don't need a miracle—just one solid hour of focus.",
        "Celebrate the small wins. Even crossing off one item counts!",
        "If it feels overwhelming, shrink the next step until it feels easy.",
        "Calm on the surface, paddling like crazy underneath—you've got this.",
        "Trust the work you've already put in. You know more than you think.",
        "Stretch your back, blink your eyes, and take a slow breath.",
        "Today's effort is tomorrow's confidence. Keep going!"
    ]

    let hurtQuotes = [
        "Ow! My little duck feet aren't meant for flying!",
        "Hey! Put me down, I have a delicate bill!",
        "Quack-ouch! Union break starts right now!",
        "Whoa, turbulent skies! Watch the hat!",
        "I was walking nicely and you just yanked me?!",
        "My feathers! My dignity! Put me back on the floor!",
        "Aaaah! Am I being abducted by the cursor?!",
        "Careful, my tail feathers are high-maintenance!",
        "Do I look like a stress ball to you?!",
        "Oof! That's going straight to HR—the Duck Pond HR!",
        "Wheee—okay actually no, stop, it hurts!",
        "Why are you lifting me like a bag of bread crumbs?!",
        "My little legs are dangling! That's uncalled for!",
        "Please don't fling me into the Recycle Bin!",
        "Owch! Even motivational ducks feel gravity!",
        "Excuse me, I have a right-of-way permit here!",
        "My beak is not a handle! Stop tugging!",
        "Is this how you treat your life coach?!",
        "Yikes! Watch the corners of the screen!",
        "I demand compensation in peas and tiny waddles!"
    ]

    let wakeUpLines = [
        "Wake up!",
        "Wake up! *throws paper ball*",
        "Hey—wake up! Move that mouse!",
        "Earth to human—wake up!"
    ]

    let pickupLines = [
        "M'lady, have you seen my hat collection? Behold!",
        "Did it hurt when you flew down from the cloud?",
        "Are you a breadcrumb? Because you're everything I want.",
        "I own 40 pixels of this desktop. Care to share?",
        "Watch these waddle moves—100% aerodynamic."
    ]

    let rejectionLines = [
        "Ouch... right in the tail feathers. *sniff*",
        "She walked away... I'm going to cry it out.",
        "My heart... *sob* Why did she say no?!",
        "Rejected! *cries* I'm heading the other way."
    ]

    let overHeartbreakLines = [
        "I'm over my heartbreak! Time to keep waddling.",
        "Good news: I'm completely over my heartbreak!",
        "Heartbreak officially cured. Back to business!"
    ]

    let theOneLines = [
        "She is the one. Best 2 minutes of my life.",
        "Update: She is the one. I'm writing poetry now.",
        "Confirmed—she is the one. Anyway, back to work!"
    ]

    let duelVictoryLines = [
        "Vader fled! Blue blade wins the pond!",
        "I find your lack of quack disturbing, Vader.",
        "Desktop peace restored. Back to crushing tasks!"
    ]

    let yodaGoodbyeLines = [
        "Goodbye, small duck. With you, the Force is.",
        "Off you go. Returning, I will be... maybe.",
        "Hmm. Be with you, the Force will. Farewell!"
    ]

    let yodaExhaustedLines = [
        "Feeling like a wet Jawa I am... Force-flung across the galaxy.",
        "The Force is strong with him; my feathers are not.",
        "Made the Kessel Run in reverse—so tired I am."
    ]

    let ufoRefusalLines = [
        "I don't want to talk about it.",
        "I don't want to talk about it. *limps*",
        "No questions. I don't want to talk about it."
    ]

    func setupStatusItem() {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        statusItem.button?.title = "🦆"
        statusItem.button?.toolTip = "DesktopDuck"

        let menu = NSMenu()
        menu.addItem(NSMenuItem(title: "Quack / Tip", action: #selector(deliverSpeech), keyEquivalent: ""))

        let colourMenu = NSMenu()
        for colour in DuckColour.allCases {
            let item = NSMenuItem(title: colour.title, action: #selector(selectDuckColour(_:)), keyEquivalent: "")
            item.representedObject = colour
            if colour == (duckView?.duckColour ?? .yellow) { item.state = .on }
            colourMenu.addItem(item)
        }
        let colourItem = NSMenuItem(title: "Duck Colour", action: nil, keyEquivalent: "")
        colourItem.submenu = colourMenu
        menu.addItem(colourItem)

        let sketchesMenu = NSMenu()
        sketchesMenu.addItem(NSMenuItem(title: "UFO Abduction", action: #selector(runUfoSketch), keyEquivalent: "u"))
        sketchesMenu.addItem(NSMenuItem(title: "Shield Throw", action: #selector(runShieldThrowSketch), keyEquivalent: "s"))
        sketchesMenu.addItem(NSMenuItem(title: "Lemonade Stand", action: #selector(runLemonadeStandSketch), keyEquivalent: "g"))
        sketchesMenu.addItem(NSMenuItem(title: "Leaf Pile Jump", action: #selector(runLeafPileSketch), keyEquivalent: "l"))
        sketchesMenu.addItem(NSMenuItem(title: "Muddy Footprint Trail", action: #selector(runFootprintTrailSketch), keyEquivalent: "t"))
        sketchesMenu.addItem(NSMenuItem(title: "Romance", action: #selector(runRomanceSketch), keyEquivalent: ""))
        sketchesMenu.addItem(NSMenuItem(title: "Lightsaber Duel", action: #selector(runLightsaberSketch), keyEquivalent: ""))
        sketchesMenu.addItem(NSMenuItem(title: "Master Yoda", action: #selector(runYodaSketch), keyEquivalent: ""))
        sketchesMenu.addItem(NSMenuItem(title: "Laptop Typing", action: #selector(runLaptopSketch), keyEquivalent: ""))

        let sketchesItem = NSMenuItem(title: "Sketches", action: nil, keyEquivalent: "")
        sketchesItem.submenu = sketchesMenu
        menu.addItem(sketchesItem)

        menu.addItem(NSMenuItem.separator())
        menu.addItem(NSMenuItem(title: "Quit DesktopDuck", action: #selector(quitApp), keyEquivalent: "q"))
        statusItem.menu = menu
    }

    private func prepareForManualSketch() {
        cancelActiveSketchesIfNeeded()
        duckView.speechText = nil
        duckView.femaleSpeechText = nil
        duckView.vaderSpeechText = nil
        duckView.paperBall = nil
        duckView.isExhausted = false
        duckView.isLimping = false
    }

    @objc func runUfoSketch() {
        prepareForManualSketch()
        startUfoSketch()
    }

    @objc func runShieldThrowSketch() {
        prepareForManualSketch()
        startShieldThrowSketch()
    }

    @objc func runLemonadeStandSketch() {
        prepareForManualSketch()
        startLemonadeStandSketch()
    }

    @objc func runLeafPileSketch() {
        prepareForManualSketch()
        startLeafPileSketch()
    }

    @objc func runFootprintTrailSketch() {
        prepareForManualSketch()
        startFootprintTrailSketch()
    }

    @objc func runRomanceSketch() {
        prepareForManualSketch()
        startRomanceSketch()
    }

    @objc func runLightsaberSketch() {
        prepareForManualSketch()
        startLightsaberSketch()
    }

    @objc func runYodaSketch() {
        prepareForManualSketch()
        startYodaSketch()
    }

    @objc func runLaptopSketch() {
        prepareForManualSketch()
        startLaptopSketch()
    }

    @objc func selectDuckColour(_ sender: NSMenuItem) {
        guard let colour = sender.representedObject as? DuckColour else { return }
        duckView.duckColour = colour
        duckView.needsDisplay = true
        if let menu = sender.menu {
            for item in menu.items { item.state = .off }
        }
        sender.state = .on
    }

    @objc func quitApp() {
        clearAllFootprints()
        dismissYodaWindow()
        dismissLemonadeWindow()
        dismissShieldWindow()
        dismissUfoWindow()
        NSApplication.shared.terminate(nil)
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        setupStatusItem()
        registerMouseActivityMonitors()

        guard let screen = NSScreen.main else { return }
        let startX = screen.visibleFrame.midX - 160
        let startY = screen.visibleFrame.midY - 110

        window = NSWindow(
            contentRect: NSRect(x: startX, y: startY, width: 320, height: 220),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = false
        window.level = .floating
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        window.isMovableByWindowBackground = false

        duckView = DuckView(frame: NSRect(x: 0, y: 0, width: 320, height: 220))
        duckView.onSingleTap = { [weak self] in
            self?.deliverSpeech()
        }
        duckView.onDragStart = { [weak self] in
            self?.cancelActiveSketchesIfNeeded()
            self?.deliverHurtSpeech()
        }
        duckView.onDragEnd = { [weak self] in
            self?.scheduleBubbleHide(after: 2.5)
        }
        window.contentView = duckView
        window.makeKeyAndOrderFront(nil)

        pickRandomHat()
        Timer.scheduledTimer(withTimeInterval: 600, repeats: true) { _ in
            self.pickRandomHat()
        }

        Timer.scheduledTimer(withTimeInterval: sketchCheckInterval, repeats: true) { _ in
            if Double.random(in: 0...1) < self.sketchChance {
                switch Int.random(in: 0..<9) {
                case 0:
                    self.startRomanceSketch()
                case 1:
                    self.startLightsaberSketch()
                case 2:
                    self.startYodaSketch()
                case 3:
                    self.startLaptopSketch()
                case 4:
                    self.startLeafPileSketch()
                case 5:
                    self.startLemonadeStandSketch()
                case 6:
                    self.startFootprintTrailSketch()
                case 7:
                    self.startShieldThrowSketch()
                default:
                    self.startUfoSketch()
                }
            }
        }

        Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { _ in
            self.updatePosition()
        }
    }

    func dismissUfoWindow() {
        ufoWindow?.orderOut(nil)
        ufoWindow = nil
        ufoView = nil
    }

    func cancelUfoIfNeeded() {
        guard ufoPhase != .none else { return }
        ufoPhase = .none
        ufoTicks = 0
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.isLimping = false
        duckView.limpPhase = 0
        dismissUfoWindow()
        window.alphaValue = 1.0
    }

    func startUfoSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        dismissUfoWindow()

        let bounds = screen.visibleFrame
        let targetX = min(max(window.frame.origin.x, bounds.minX + 40), bounds.maxX - 360)
        let targetY = min(max(window.frame.origin.y, bounds.minY + 30), bounds.maxY - 260)
        savedLocationBeforeUfo = NSPoint(x: targetX, y: targetY)
        window.setFrame(NSRect(x: targetX, y: targetY, width: 320, height: 220), display: true)

        let uWin = NSWindow(
            contentRect: NSRect(x: targetX, y: targetY + 65, width: 320, height: 195),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        uWin.isOpaque = false
        uWin.backgroundColor = .clear
        uWin.hasShadow = false
        uWin.level = NSWindow.Level(rawValue: window.level.rawValue + 1)
        uWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        uWin.ignoresMouseEvents = true

        let uView = UfoOverlayView(frame: NSRect(x: 0, y: 0, width: 320, height: 195))
        uView.showTractorBeam = false
        uView.ufoX = -50
        uView.ufoY = 148
        uView.fadeAlpha = 1.0
        uWin.contentView = uView
        uWin.orderFront(nil)

        ufoWindow = uWin
        ufoView = uView
        ufoPhase = .ufoArriving
        ufoTicks = 0
        duckView.isLimping = false
        duckView.limpPhase = 0
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "Wait... what's that light?"
        duckView.needsDisplay = true
    }

    func updateUfoSketch() {
        guard let screen = NSScreen.main else { return }
        ufoTicks += 1

        switch ufoPhase {
        case .none:
            break

        case .ufoArriving:
            guard let uView = ufoView else { return }
            let targetUfoX: CGFloat = 160
            if uView.ufoX < targetUfoX {
                uView.ufoX = min(uView.ufoX + 10.0, targetUfoX)
                uView.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.4) * 3.0
                uView.needsDisplay = true
            } else {
                ufoPhase = .tractorBeam
                ufoTicks = 0
                uView.showTractorBeam = true
                uView.beamPulse = 0
                uView.needsDisplay = true
                duckView.speechText = "Uh oh—tractor beam!"
            }

        case .tractorBeam:
            ufoView?.showTractorBeam = true
            ufoView?.beamPulse += 0.35
            ufoView?.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.35) * 2.5
            ufoView?.needsDisplay = true
            duckView.duckLiftY = min(duckView.duckLiftY + 1.2, 16)

            if ufoTicks >= 16 {
                ufoPhase = .ascendingIntoUfo
                ufoTicks = 0
                duckView.speechText = "Beam me—no, don't!"
            }

        case .ascendingIntoUfo:
            ufoView?.showTractorBeam = true
            ufoView?.beamPulse += 0.45
            ufoView?.needsDisplay = true
            duckView.duckLiftY += 7.5
            duckView.duckSpinAngle += 14

            if duckView.duckLiftY >= 105 {
                ufoPhase = .flyingAway
                ufoTicks = 0
                duckView.speechText = nil
                window.alphaValue = 0.0
                ufoView?.showTractorBeam = false
                ufoView?.needsDisplay = true
            }

        case .flyingAway:
            guard let uWin = ufoWindow, let uView = ufoView else { return }
            var uOrigin = uWin.frame.origin
            uOrigin.x += 15.0
            uOrigin.y += 5.5
            uWin.setFrameOrigin(uOrigin)
            uView.ufoY += 1.5
            uView.needsDisplay = true

            if uOrigin.x > screen.frame.maxX + 80 || uOrigin.y > screen.frame.maxY + 80 {
                ufoPhase = .away
                ufoTicks = 0
                dismissUfoWindow()
            }

        case .away:
            if ufoTicks >= 65 {
                ufoPhase = .ufoReturning
                ufoTicks = 0

                let entryX = min(max(savedLocationBeforeUfo.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let entryY = min(max(savedLocationBeforeUfo.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                savedLocationBeforeUfo = NSPoint(x: entryX, y: entryY)

                let uWin = NSWindow(
                    contentRect: NSRect(x: entryX, y: entryY + 65, width: 320, height: 195),
                    styleMask: [.borderless],
                    backing: .buffered,
                    defer: false
                )
                uWin.isOpaque = false
                uWin.backgroundColor = .clear
                uWin.hasShadow = false
                uWin.level = NSWindow.Level(rawValue: window.level.rawValue + 1)
                uWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
                uWin.ignoresMouseEvents = true

                let uView = UfoOverlayView(frame: NSRect(x: 0, y: 0, width: 320, height: 195))
                uView.showTractorBeam = false
                uView.ufoX = -50
                uView.ufoY = 148
                uView.fadeAlpha = 1.0
                uWin.contentView = uView
                uWin.orderFront(nil)

                ufoWindow = uWin
                ufoView = uView
            }

        case .ufoReturning:
            guard let uView = ufoView else { return }
            let targetUfoX: CGFloat = 160
            if uView.ufoX < targetUfoX {
                uView.ufoX = min(uView.ufoX + 11.0, targetUfoX)
                uView.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.4) * 3.0
                uView.needsDisplay = true
            } else {
                ufoPhase = .droppingOff
                ufoTicks = 0
                window.setFrameOrigin(savedLocationBeforeUfo)
                window.alphaValue = 1.0
                duckView.duckLiftY = 105
                duckView.duckSpinAngle = 0
                duckView.speechText = nil
                uView.showTractorBeam = true
                uView.beamPulse = 0
                uView.needsDisplay = true
            }

        case .droppingOff:
            ufoView?.showTractorBeam = true
            ufoView?.beamPulse += 0.35
            ufoView?.ufoY = 148 + sin(CGFloat(ufoTicks) * 0.35) * 2.0
            ufoView?.needsDisplay = true

            duckView.duckLiftY = max(0, duckView.duckLiftY - 7.5)
            duckView.duckSpinAngle = sin(CGFloat(ufoTicks) * 0.5) * 8.0

            if duckView.duckLiftY <= 0 {
                ufoPhase = .returningLimping
                ufoTicks = 0
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                duckView.isLimping = true
                duckView.limpPhase = 0
                duckView.speechText = ufoRefusalLines.randomElement()
                ufoView?.showTractorBeam = false
                ufoView?.needsDisplay = true
            }

        case .returningLimping:
            if let uWin = ufoWindow {
                var uOrigin = uWin.frame.origin
                uOrigin.x += 16.0
                uOrigin.y += 5.0
                uWin.setFrameOrigin(uOrigin)
                if uOrigin.x > screen.frame.maxX + 80 {
                    dismissUfoWindow()
                }
            }

            duckView.isLimping = true
            duckView.limpPhase += 0.32
            if ufoTicks % 4 == 0 {
                duckView.step += 1
            }

            if ufoTicks >= 55 {
                cancelUfoIfNeeded()
                scheduleBubbleHide(after: 4.5)
            }
        }

        duckView.needsDisplay = true
    }

    func dismissShieldWindow() {
        shieldWindow?.orderOut(nil)
        shieldWindow = nil
        shieldView = nil
    }

    func cancelShieldThrowIfNeeded() {
        guard shieldPhase != .none else { return }
        shieldPhase = .none
        shieldTicks = 0
        duckView.isHoldingShield = false
        duckView.shieldAngle = 0
        dismissShieldWindow()
    }

    func startShieldThrowSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        dismissShieldWindow()

        let bounds = screen.frame
        let sWin = NSWindow(
            contentRect: bounds,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        sWin.isOpaque = false
        sWin.backgroundColor = .clear
        sWin.hasShadow = false
        sWin.level = NSWindow.Level(rawValue: window.level.rawValue + 1)
        sWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        sWin.ignoresMouseEvents = true

        let sView = ShieldThrowView(frame: NSRect(x: 0, y: 0, width: bounds.width, height: bounds.height))
        sView.showShield = false
        sView.impactAlpha = 0
        sWin.contentView = sView
        sWin.orderFront(nil)

        let duckOrigin = window.frame.origin
        let launchScreenPt = NSPoint(
            x: duckOrigin.x + (duckView.facingRight ? 184 : 136),
            y: duckOrigin.y + 42
        )
        shieldLaunchPoint = NSPoint(
            x: launchScreenPt.x - bounds.minX,
            y: launchScreenPt.y - bounds.minY
        )
        shieldImpactPoint = NSPoint(
            x: bounds.midX - bounds.minX,
            y: bounds.midY - bounds.minY
        )

        shieldWindow = sWin
        shieldView = sView
        shieldPhase = .windingUp
        shieldTicks = 0
        duckView.isHoldingShield = true
        duckView.shieldAngle = 0
        duckView.speechText = "Heads up! Incoming shield!"
        duckView.needsDisplay = true
    }

    func updateShieldThrowSketch() {
        shieldTicks += 1

        switch shieldPhase {
        case .none:
            break

        case .windingUp:
            duckView.shieldAngle += 18
            if shieldTicks >= 16 {
                shieldPhase = .flyingTowardUser
                shieldTicks = 0
                duckView.isHoldingShield = false
                duckView.speechText = "Catch!"
                shieldView?.showShield = true
                shieldView?.shieldCenter = shieldLaunchPoint
                shieldView?.shieldRadius = 15
                shieldView?.shieldAngle = 0
                shieldView?.impactAlpha = 0
                shieldView?.needsDisplay = true
            }

        case .flyingTowardUser:
            let duration: CGFloat = 14.0
            let rawT = min(CGFloat(shieldTicks) / duration, 1.0)
            let easedT = rawT * rawT

            let curX = shieldLaunchPoint.x + (shieldImpactPoint.x - shieldLaunchPoint.x) * easedT
            let curY = shieldLaunchPoint.y + (shieldImpactPoint.y - shieldLaunchPoint.y) * easedT + sin(rawT * .pi) * 48.0
            let radius = 15.0 + easedT * 120.0

            shieldView?.showShield = true
            shieldView?.shieldCenter = NSPoint(x: curX, y: curY)
            shieldView?.shieldRadius = radius
            shieldView?.shieldAngle += 36
            shieldView?.needsDisplay = true

            if shieldTicks >= Int(duration) {
                shieldPhase = .impactFlash
                shieldTicks = 0
                duckView.speechText = "Boing!"
                shieldView?.shieldCenter = shieldImpactPoint
                shieldView?.shieldRadius = 135
                shieldView?.impactAlpha = 1.0
                shieldView?.needsDisplay = true
            }

        case .impactFlash:
            let alpha = max(0.0, 1.0 - CGFloat(shieldTicks) / 8.0)
            shieldView?.impactAlpha = alpha
            shieldView?.shieldAngle += 10
            shieldView?.needsDisplay = true

            if shieldTicks >= 8 {
                shieldPhase = .rebounding
                shieldTicks = 0
                duckView.speechText = nil
            }

        case .rebounding:
            let duration: CGFloat = 14.0
            let t = min(CGFloat(shieldTicks) / duration, 1.0)
            let curX = shieldImpactPoint.x + (shieldLaunchPoint.x - shieldImpactPoint.x) * t
            let curY = shieldImpactPoint.y + (shieldLaunchPoint.y - shieldImpactPoint.y) * t
            let radius = max(12.0, 135.0 * (1.0 - t) + 14.0 * t)

            shieldView?.showShield = true
            shieldView?.shieldCenter = NSPoint(x: curX, y: curY)
            shieldView?.shieldRadius = radius
            shieldView?.shieldAngle += 28
            shieldView?.impactAlpha = 0
            shieldView?.needsDisplay = true

            if shieldTicks >= Int(duration) {
                cancelShieldThrowIfNeeded()
            }
        }

        duckView.needsDisplay = true
    }

    func dismissLemonadeWindow() {
        lemonadeWindow?.orderOut(nil)
        lemonadeWindow = nil
        lemonadeView = nil
    }

    func cancelLemonadeStandIfNeeded() {
        guard lemonadePhase != .none else { return }
        lemonadePhase = .none
        lemonadeTicks = 0
        dismissLemonadeWindow()
    }

    func startLemonadeStandSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        dismissLemonadeWindow()

        let bounds = screen.visibleFrame
        let standWidth: CGFloat = 210
        let standHeight: CGFloat = 210
        let standX = min(max(window.frame.origin.x + 215, bounds.minX + 260), bounds.maxX - standWidth - 20)
        let standY = min(max(window.frame.origin.y, bounds.minY + 20), bounds.maxY - standHeight - 15)

        let approachX = max(bounds.minX + 20, standX - 220)
        let startDuckX = max(bounds.minX + 10, approachX - 85)
        window.setFrame(NSRect(x: startDuckX, y: standY, width: 320, height: 220), display: true)

        let lWin = NSWindow(
            contentRect: NSRect(x: standX, y: standY, width: standWidth, height: standHeight),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        lWin.isOpaque = false
        lWin.backgroundColor = .clear
        lWin.hasShadow = false
        lWin.level = .floating
        lWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        lWin.ignoresMouseEvents = true

        let lView = LemonadeStandView(frame: NSRect(x: 0, y: 0, width: standWidth, height: standHeight))
        lView.speechText = nil
        lWin.contentView = lView
        lWin.orderFront(nil)

        lemonadeWindow = lWin
        lemonadeView = lView
        lemonadeTargetX = approachX
        lemonadePhase = .waddlingToStand
        lemonadeTicks = 0
        duckView.facingRight = true
        duckView.speechText = nil
        duckView.needsDisplay = true
    }

    func updateLemonadeStandSketch() {
        guard let screen = NSScreen.main else { return }
        lemonadeTicks += 1

        switch lemonadePhase {
        case .none:
            break

        case .waddlingToStand:
            duckView.facingRight = true
            var origin = window.frame.origin
            if origin.x < lemonadeTargetX {
                origin.x = min(origin.x + 3.5, lemonadeTargetX)
                window.setFrameOrigin(origin)
                duckView.step += 1
            } else {
                lemonadePhase = .askingGrapes
                lemonadeTicks = 0
                duckView.speechText = "Got any grapes?"
            }

        case .askingGrapes:
            if lemonadeTicks >= 28 {
                lemonadePhase = .standReply
                lemonadeTicks = 0
                duckView.speechText = nil
                lemonadeView?.speechText = "No, we just sell lemonade. It's cold and it's fresh and it's all home-made. Can I get you a glass?"
                lemonadeView?.needsDisplay = true
            }

        case .standReply:
            if lemonadeTicks >= 42 {
                lemonadeView?.speechText = nil
                lemonadeView?.needsDisplay = true
                lemonadePhase = .waddlingAway
                lemonadeTicks = 0
                duckView.facingRight = false
                duckView.speechText = "I'll pass."
            }

        case .waddlingAway:
            if lemonadeTicks > 14 {
                duckView.speechText = nil
            }
            duckView.facingRight = false
            var origin = window.frame.origin
            origin.x -= 3.5
            window.setFrameOrigin(origin)
            duckView.step += 1

            if origin.x < screen.visibleFrame.minX - 180 || lemonadeTicks >= 95 {
                let clampedX = min(max(origin.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let clampedY = min(max(origin.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                window.setFrameOrigin(NSPoint(x: clampedX, y: clampedY))
                cancelLemonadeStandIfNeeded()
            }
        }

        duckView.needsDisplay = true
    }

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

    func startLaptopSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 340)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        laptopPhase = .typing
        laptopTicks = 0
        duckView.speechText = nil
        duckView.isTypingLaptop = true
        duckView.typingTick = 0
        duckView.needsDisplay = true
    }

    func updateLaptopSketch() {
        guard laptopPhase == .typing else { return }
        laptopTicks += 1
        duckView.typingTick = laptopTicks

        if laptopTicks >= laptopDurationTicks {
            cancelLaptopIfNeeded()
        }

        duckView.needsDisplay = true
    }

    func startRomanceSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 340)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        romancePhase = .entering
        phaseTicks = 0
        didFallInLove = false
        duckView.facingRight = true
        duckView.showFemaleDuck = true
        duckView.femaleOffsetX = 245
        duckView.femaleFacingRight = false
        duckView.femaleSpeechText = nil
        duckView.showHearts = false
        duckView.isCrying = false
        duckView.tearPhase = 0
        duckView.speechText = "Whoa... who is that?!"
        duckView.needsDisplay = true
    }

    func updateRomanceSketch() {
        guard let screen = NSScreen.main else { return }
        phaseTicks += 1

        switch romancePhase {
        case .none:
            break

        case .entering:
            if duckView.femaleOffsetX > 165 {
                duckView.femaleOffsetX -= 3.0
                duckView.femaleStep += 1
            } else {
                romancePhase = .impressing
                phaseTicks = 0
                duckView.speechText = pickupLines.randomElement()
            }

        case .impressing:
            if phaseTicks < 32 {
                duckView.showHearts = true
            }
            duckView.heartPhase += 0.35
            if phaseTicks % 10 == 0 {
                pickRandomHat()
                duckView.step += 1
            }

            if phaseTicks == 32 {
                didFallInLove = Double.random(in: 0...1) < 0.65
                if didFallInLove {
                    duckView.showHearts = true
                    duckView.femaleSpeechText = "Ooh, nice hat! Let's go!"
                } else {
                    duckView.showHearts = false
                    duckView.femaleSpeechText = "Um, no thanks. Bye!"
                }
            }

            if phaseTicks >= 55 {
                duckView.femaleSpeechText = nil
                phaseTicks = 0
                if didFallInLove {
                    romancePhase = .accepted
                    savedLocationBeforeExit = window.frame.origin
                    duckView.speechText = "Back in 2!"
                } else {
                    romancePhase = .rejected
                    savedLocationBeforeExit = window.frame.origin
                    duckView.femaleFacingRight = true
                    duckView.facingRight = false
                    duckView.isCrying = true
                    duckView.tearPhase = 0
                    duckView.speechText = rejectionLines.randomElement()
                }
            }

        case .accepted:
            duckView.facingRight = true
            duckView.femaleFacingRight = true
            duckView.step += 1
            duckView.femaleStep += 1
            duckView.heartPhase += 0.35

            var origin = window.frame.origin
            origin.x += 5.0
            window.setFrameOrigin(origin)

            if origin.x > screen.frame.maxX + 20 {
                romancePhase = .away
                phaseTicks = 0
                window.alphaValue = 0.0
                duckView.speechText = nil
                duckView.showFemaleDuck = false
                duckView.showHearts = false
            }

        case .away:
            if phaseTicks >= 190 {
                romancePhase = .returning
                phaseTicks = 0
                let entryX = screen.frame.maxX - 10
                window.setFrameOrigin(NSPoint(x: entryX, y: savedLocationBeforeExit.y))
                window.alphaValue = 1.0
                duckView.facingRight = false
                duckView.speechText = nil
            }

        case .returning:
            let targetX = min(savedLocationBeforeExit.x, screen.visibleFrame.maxX - 340)
            var origin = window.frame.origin
            if origin.x > targetX {
                origin.x -= 4.5
                window.setFrameOrigin(origin)
                duckView.step += 1
            } else {
                romancePhase = .none
                phaseTicks = 0
                didFallInLove = false
                duckView.speechText = theOneLines.randomElement()
                scheduleBubbleHide(after: 6.0)
            }

        case .rejected:
            duckView.tearPhase += 0.14
            if duckView.femaleOffsetX < 330 {
                duckView.femaleOffsetX += 4.5
                duckView.femaleStep += 1
            } else {
                duckView.showFemaleDuck = false
                romancePhase = .cryingOffScreen
                phaseTicks = 0
                cryExitDirection = -1.0
                duckView.facingRight = false
                duckView.speechText = "Wahhh... *sob sob*"
            }

        case .cryingOffScreen:
            duckView.isCrying = true
            duckView.tearPhase += 0.16
            duckView.step += 1

            var origin = window.frame.origin
            origin.x += cryExitDirection * 4.2
            window.setFrameOrigin(origin)

            if origin.x < screen.frame.minX - 340 || origin.x > screen.frame.maxX + 20 {
                romancePhase = .heartbrokenAway
                phaseTicks = 0
                window.alphaValue = 0.0
                duckView.speechText = nil
                duckView.isCrying = false
                duckView.tearPhase = 0
            }

        case .heartbrokenAway:
            if phaseTicks >= 190 {
                romancePhase = .returningFromHeartbreak
                phaseTicks = 0
                let targetX = min(max(savedLocationBeforeExit.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let targetY = min(max(savedLocationBeforeExit.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                savedLocationBeforeExit = NSPoint(x: targetX, y: targetY)
                let entryX = screen.frame.minX - 10
                window.setFrameOrigin(NSPoint(x: entryX, y: targetY))
                window.alphaValue = 1.0
                duckView.isCrying = false
                duckView.tearPhase = 0
                duckView.facingRight = true
                duckView.speechText = nil
            }

        case .returningFromHeartbreak:
            duckView.facingRight = true
            var origin = window.frame.origin
            if origin.x < savedLocationBeforeExit.x {
                origin.x = min(origin.x + 4.5, savedLocationBeforeExit.x)
                window.setFrameOrigin(origin)
                duckView.step += 1
            } else {
                romancePhase = .none
                phaseTicks = 0
                didFallInLove = false
                duckView.isCrying = false
                duckView.tearPhase = 0
                duckView.speechText = overHeartbreakLines.randomElement()
                scheduleBubbleHide(after: 6.0)
            }
        }

        duckView.needsDisplay = true
    }

    func startLightsaberSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 340)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        lightsaberPhase = .entering
        duelTicks = 0
        duckView.facingRight = true
        duckView.showVader = true
        duckView.vaderOffsetX = 245
        duckView.vaderFacingRight = false
        duckView.vaderSpeechText = "Come to the dark side..."
        duckView.duckSaberAngle = -0.55
        duckView.vaderSaberAngle = 2.55
        duckView.showClashSpark = false
        duckView.speechText = "En garde, Vader!"
        duckView.needsDisplay = true
    }

    func updateLightsaberSketch() {
        duelTicks += 1

        switch lightsaberPhase {
        case .none:
            break

        case .entering:
            if duckView.vaderOffsetX > 162 {
                duckView.vaderOffsetX -= 3.5
                duckView.vaderStep += 1
            } else {
                lightsaberPhase = .dueling
                duelTicks = 0
                duckView.vaderSpeechText = nil
                duckView.speechText = "Feel my blue quack!"
            }

        case .dueling:
            let swingPhase = CGFloat(duelTicks) * 0.45
            let isSwinging = sin(swingPhase) > 0.15

            if isSwinging {
                duckView.duckSaberAngle = 0.25
                duckView.vaderSaberAngle = 2.85
                duckView.showClashSpark = (duelTicks % 3 != 0)
                duckView.clashSparkCenter = NSPoint(x: 158, y: 56)
                duckView.step += 1
                duckView.vaderStep += 1
            } else {
                duckView.duckSaberAngle = -0.65
                duckView.vaderSaberAngle = 2.25
                duckView.showClashSpark = false
            }

            if duelTicks == 24 {
                duckView.vaderSpeechText = "Impressive..."
                duckView.speechText = nil
            }

            if duelTicks >= 48 {
                lightsaberPhase = .finishing
                duelTicks = 0
                duckView.showClashSpark = false
                duckView.vaderFacingRight = true
                duckView.vaderSpeechText = "I will return!"
            }

        case .finishing:
            if duckView.vaderOffsetX < 330 {
                duckView.vaderOffsetX += 5.0
                duckView.vaderStep += 1
            } else {
                duckView.showVader = false
                duckView.vaderSpeechText = nil
                lightsaberPhase = .none
                duelTicks = 0
                duckView.speechText = duelVictoryLines.randomElement()
                scheduleBubbleHide(after: 5.5)
            }
        }

        duckView.needsDisplay = true
    }

    func startYodaSketch() {
        guard romancePhase == .none,
              lightsaberPhase == .none,
              yodaPhase == .none,
              laptopPhase == .none,
              leafPilePhase == .none,
              trailPhase == .none,
              lemonadePhase == .none,
              shieldPhase == .none,
              ufoPhase == .none,
              !duckView.isDragging,
              duckView.speechText == nil else { return }
        guard let screen = NSScreen.main else { return }

        dismissYodaWindow()

        let bounds = screen.visibleFrame
        var frame = window.frame
        frame.origin.x = min(max(frame.origin.x, bounds.minX + 20), bounds.maxX - 565)
        frame.origin.y = min(max(frame.origin.y, bounds.minY + 20), bounds.maxY - 235)
        window.setFrame(frame, display: true)

        let yWin = NSWindow(
            contentRect: NSRect(x: frame.origin.x + 250, y: frame.origin.y, width: 205, height: 210),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        yWin.isOpaque = false
        yWin.backgroundColor = .clear
        yWin.hasShadow = false
        yWin.level = .floating
        yWin.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        yWin.ignoresMouseEvents = true

        let yView = YodaOverlayView(frame: NSRect(x: 0, y: 0, width: 205, height: 210))
        yView.speechText = "Hmm. Distracted you are."
        yView.forceActive = false
        yView.fadeAlpha = 1.0
        yWin.contentView = yView
        yWin.orderFront(nil)

        yodaWindow = yWin
        yodaView = yView

        yodaPhase = .entering
        yodaTicks = 0
        duckView.isExhausted = false
        duckView.facingRight = true
        duckView.yodaForceActive = false
        duckView.duckLiftY = 0
        duckView.duckSpinAngle = 0
        duckView.speechText = "Hey Master Yoda!"
        duckView.needsDisplay = true
    }

    func updateYodaSketch() {
        guard let screen = NSScreen.main else { return }
        yodaTicks += 1

        switch yodaPhase {
        case .none:
            break

        case .entering:
            if let yWin = yodaWindow, let yView = yWin.contentView as? YodaOverlayView {
                let targetX = window.frame.origin.x + 205
                if yWin.frame.origin.x > targetX {
                    var yOrigin = yWin.frame.origin
                    yOrigin.x = max(yOrigin.x - 3.0, targetX)
                    yWin.setFrameOrigin(yOrigin)
                    yView.step += 1
                    yView.needsDisplay = true
                } else if yodaTicks >= 24 {
                    yodaPhase = .forceGrab
                    yodaTicks = 0
                    duckView.yodaForceActive = true
                    yView.forceActive = true
                    yView.speechText = "Lift you, I will."
                    yView.needsDisplay = true
                    duckView.speechText = "Whoa—the Force?!"
                }
            }

        case .forceGrab:
            duckView.yodaForceActive = true
            duckView.duckLiftY = min(duckView.duckLiftY + 1.4, 20)
            duckView.duckSpinAngle += 6
            if yodaTicks >= 24 {
                yodaPhase = .flinging
                yodaTicks = 0
                savedLocationBeforeExit = window.frame.origin
                if let yView = yodaWindow?.contentView as? YodaOverlayView {
                    yView.speechText = "Away you go!"
                    yView.needsDisplay = true
                }
                duckView.speechText = "Quack-aaah!"
            }

        case .flinging:
            duckView.yodaForceActive = true
            duckView.duckLiftY += 2.2
            duckView.duckSpinAngle += 24
            var origin = window.frame.origin
            origin.x -= 11.0
            origin.y += 3.5
            window.setFrameOrigin(origin)

            if origin.x < screen.frame.minX - 340 || origin.y > screen.frame.maxY + 40 {
                yodaPhase = .forceVanish
                yodaTicks = 0
                window.alphaValue = 0.0
                duckView.speechText = nil
                duckView.duckLiftY = 0
                duckView.duckSpinAngle = 0
                duckView.yodaForceActive = false
                if let yWin = yodaWindow, let yView = yWin.contentView as? YodaOverlayView {
                    let stayX = min(max(screen.visibleFrame.minX + 40, yWin.frame.origin.x), screen.visibleFrame.maxX - 220)
                    let stayY = min(max(screen.visibleFrame.minY + 40, savedLocationBeforeExit.y), screen.visibleFrame.maxY - 220)
                    yWin.setFrameOrigin(NSPoint(x: stayX, y: stayY))
                    yView.forceActive = false
                    yView.speechText = yodaGoodbyeLines.randomElement()
                    yView.needsDisplay = true
                }
            }

        case .forceVanish:
            if let yView = yodaWindow?.contentView as? YodaOverlayView {
                if yodaTicks > 12 {
                    yView.fadeAlpha = max(0.0, 1.0 - CGFloat(yodaTicks - 12) / 18.0)
                }
                yView.needsDisplay = true
            }
            if yodaTicks >= 30 {
                yodaPhase = .away
                yodaTicks = 0
                dismissYodaWindow()
            }

        case .away:
            if yodaTicks >= 750 {
                yodaPhase = .returning
                yodaTicks = 0
                let targetX = min(max(savedLocationBeforeExit.x, screen.visibleFrame.minX + 20), screen.visibleFrame.maxX - 340)
                let targetY = min(max(savedLocationBeforeExit.y, screen.visibleFrame.minY + 20), screen.visibleFrame.maxY - 235)
                savedLocationBeforeExit = NSPoint(x: targetX, y: targetY)
                window.setFrameOrigin(NSPoint(x: screen.frame.maxX - 10, y: targetY))
                window.alphaValue = 1.0
                duckView.isExhausted = true
                duckView.facingRight = false
                duckView.speechText = nil
            }

        case .returning:
            var origin = window.frame.origin
            if origin.x > savedLocationBeforeExit.x {
                origin.x -= 3.2
                window.setFrameOrigin(origin)
                if yodaTicks % 2 == 0 {
                    duckView.step += 1
                }
            } else {
                yodaPhase = .none
                yodaTicks = 0
                duckView.speechText = yodaExhaustedLines.randomElement()
                scheduleBubbleHide(after: 7.0)
            }
        }

        duckView.needsDisplay = true
    }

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

let app = NSApplication.shared
app.setActivationPolicy(.accessory)
let delegate = AppDelegate()
app.delegate = delegate
app.run()