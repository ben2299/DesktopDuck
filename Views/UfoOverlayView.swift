import Cocoa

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
