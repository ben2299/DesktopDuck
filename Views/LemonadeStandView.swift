import Cocoa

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
