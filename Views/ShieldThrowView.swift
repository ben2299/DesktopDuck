import Cocoa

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
