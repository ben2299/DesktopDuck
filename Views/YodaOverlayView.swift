import Cocoa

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
