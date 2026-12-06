import Cocoa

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
