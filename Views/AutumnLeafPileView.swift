import Cocoa

class AutumnLeafPileView: NSView {
    var appearAlpha: CGFloat = 1.0
    var burstParticles: [LeafParticle] = []
    var pileSquish: CGFloat = 0.0

    func triggerImpactBurst() {
        let p = AutumnLeafPileView.palette
        burstParticles = (0..<22).map { i in
            let spreadAngle = CGFloat(i) / 22.0 * .pi * 2.0
            let speed = CGFloat.random(in: 5.0...14.0)
            return LeafParticle(
                xOffset: CGFloat.random(in: -18...18),
                yOffset: CGFloat.random(in: 12...28),
                vx: cos(spreadAngle) * speed,
                vy: abs(sin(spreadAngle)) * speed + CGFloat.random(in: 3.0...8.0),
                angleDeg: CGFloat.random(in: 0...360),
                angularVel: CGFloat.random(in: -18...18),
                width: CGFloat.random(in: 10...20),
                height: CGFloat.random(in: 6...11),
                color: p[i % p.count],
                isFront: false
            )
        }
    }

    private static let palette: [NSColor] = [
        NSColor(calibratedRed: 0.86, green: 0.35, blue: 0.08, alpha: 1.0),
        NSColor(calibratedRed: 0.94, green: 0.63, blue: 0.11, alpha: 1.0),
        NSColor(calibratedRed: 0.70, green: 0.23, blue: 0.07, alpha: 1.0),
        NSColor(calibratedRed: 0.92, green: 0.42, blue: 0.09, alpha: 1.0),
        NSColor(calibratedRed: 0.96, green: 0.70, blue: 0.12, alpha: 1.0),
        NSColor(calibratedRed: 0.74, green: 0.25, blue: 0.08, alpha: 1.0),
        NSColor(calibratedRed: 0.52, green: 0.15, blue: 0.04, alpha: 1.0),
    ]

    override func draw(_ dirtyRect: NSRect) {
        NSColor.clear.set()
        dirtyRect.fill()

        NSGraphicsContext.saveGraphicsState()
        NSGraphicsContext.current?.cgContext.setAlpha(appearAlpha)
        let cx = bounds.width / 2
        let baseY: CGFloat = 12
        drawMound(cx: cx, baseY: baseY)
        for bp in burstParticles {
            drawSingleLeaf(
                center: NSPoint(x: cx + bp.xOffset, y: baseY + bp.yOffset),
                w: bp.width, h: bp.height,
                angleDeg: bp.angleDeg,
                color: bp.color
            )
        }
        NSGraphicsContext.restoreGraphicsState()
    }

    private func drawSingleLeaf(center: NSPoint, w: CGFloat, h: CGFloat, angleDeg: CGFloat, color: NSColor) {
        NSGraphicsContext.saveGraphicsState()
        let xf = NSAffineTransform()
        xf.translateX(by: center.x, yBy: center.y)
        xf.rotate(byDegrees: angleDeg)
        xf.concat()
        color.setFill()
        NSBezierPath(ovalIn: NSRect(x: -w / 2, y: -h / 2, width: w, height: h)).fill()
        NSColor(calibratedRed: 0.28, green: 0.10, blue: 0.02, alpha: 0.50).setStroke()
        let vein = NSBezierPath()
        vein.lineWidth = 0.9
        vein.move(to: NSPoint(x: -w * 0.30, y: 0))
        vein.line(to: NSPoint(x: w * 0.30, y: 0))
        vein.stroke()
        NSGraphicsContext.restoreGraphicsState()
    }

    private func drawMound(cx: CGFloat, baseY: CGFloat) {
        let p = AutumnLeafPileView.palette
        let mW: CGFloat = 195 * (1.0 + pileSquish * 0.15)
        let mH: CGFloat = 80 * max(0.5, 1.0 - pileSquish * 0.30)

        // Ground shadow
        NSColor(calibratedRed: 0.20, green: 0.07, blue: 0.01, alpha: 0.20).setFill()
        let shadowPath = NSBezierPath()
        shadowPath.move(to: NSPoint(x: cx - mW * 0.58, y: baseY))
        shadowPath.curve(
            to: NSPoint(x: cx + mW * 0.58, y: baseY),
            controlPoint1: NSPoint(x: cx - mW * 0.22, y: baseY + 11),
            controlPoint2: NSPoint(x: cx + mW * 0.22, y: baseY + 11)
        )
        shadowPath.close()
        shadowPath.fill()

        // Base mound silhouette — a wide dome shape giving the pile its volume
        let mound = NSBezierPath()
        mound.move(to: NSPoint(x: cx - mW * 0.50, y: baseY))
        mound.curve(
            to: NSPoint(x: cx + mW * 0.50, y: baseY),
            controlPoint1: NSPoint(x: cx - mW * 0.20, y: baseY + mH),
            controlPoint2: NSPoint(x: cx + mW * 0.20, y: baseY + mH)
        )
        mound.close()
        NSColor(calibratedRed: 0.58, green: 0.21, blue: 0.05, alpha: 0.88).setFill()
        mound.fill()

        // === Concentric leaf rows, widest at bottom, tapering toward top ===
        // Each row: (leaf count, row half-width, row base y, leaf w, leaf h)
        let rows: [(Int, CGFloat, CGFloat, CGFloat, CGFloat)] = [
            (13, mW * 0.52,  baseY + 1,  22, 11),
            (11, mW * 0.46,  baseY + 14, 21, 11),
            (9,  mW * 0.38,  baseY + 26, 20, 10),
            (7,  mW * 0.30,  baseY + 38, 18, 10),
            (5,  mW * 0.22,  baseY + 50, 16,  9),
            (4,  mW * 0.14,  baseY + 60, 14,  8),
            (3,  mW * 0.08,  baseY + 68, 12,  8),
        ]

        for (rowIdx, row) in rows.enumerated() {
            let (count, halfW, rowBaseY, lw, lh) = row
            for i in 0..<count {
                let t: CGFloat = count > 1
                    ? (CGFloat(i) / CGFloat(count - 1) - 0.5) * 2.0
                    : 0.0
                let x = cx + t * halfW
                // Dome the row: leaves near centre sit higher
                let domeBoost = (1.0 - t * t) * 9.0
                let y = rowBaseY + domeBoost
                // Angle: tips outward at edges, random wobble in middle
                let baseAngle = t * 42.0
                let wobble = CGFloat((rowIdx * 7 + i * 3) % 7) * 4.0 - 12.0
                let angle = baseAngle + wobble
                let colorIdx = (rowIdx * 3 + i) % p.count
                drawSingleLeaf(center: NSPoint(x: x, y: y), w: lw, h: lh, angleDeg: angle, color: p[colorIdx])
            }
        }

        // A few upright leaves poking out at the peak — gives a fluffy silhouette
        let peakLeaves: [(CGFloat, CGFloat, CGFloat, NSColor)] = [
            (-18, baseY + mH - 5,  -48, p[1]),
            (-5,  baseY + mH,      -18, p[4]),
            (7,   baseY + mH + 1,   22, p[0]),
            (20,  baseY + mH - 6,   52, p[3]),
        ]
        for (xOff, y, angle, color) in peakLeaves {
            drawSingleLeaf(center: NSPoint(x: cx + xOff, y: y), w: 11, h: 7, angleDeg: angle, color: color)
        }

        // Scattered leaves around the base — suggest the pile was freshly raked
        let edgeLeaves: [(CGFloat, CGFloat, CGFloat, NSColor)] = [
            (-106, baseY + 2,  22,  p[2]),
            (-119, baseY + 1, -38,  p[5]),
            (-94,  baseY + 1,  65,  p[0]),
            ( 105, baseY + 2, -18,  p[3]),
            ( 117, baseY + 1,  44,  p[1]),
            (  97, baseY + 1, -62,  p[6]),
            ( -78, baseY + 1,  80,  p[4]),
            (  82, baseY + 2, -78,  p[2]),
            (-132, baseY + 1,  30,  p[0]),
            ( 130, baseY + 1, -25,  p[5]),
        ]
        for (xOff, y, angle, color) in edgeLeaves {
            drawSingleLeaf(center: NSPoint(x: cx + xOff, y: y), w: 15, h: 8, angleDeg: angle, color: color)
        }
    }
}
