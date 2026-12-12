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

enum SnowDuckPhase {
    case none
    case hutAppearing      // Half-hut slides in from the right edge beside the duck
    case snowFalling       // Snow cascades off the roof and buries the duck
    case snowmanHead       // Duck pops up from snow pile with snowman features
    case shakeOff          // Duck shakes the snow off and animation clears
}

struct SnowDuckParticle {
    var x: CGFloat
    var y: CGFloat
    var vx: CGFloat
    var vy: CGFloat
    var size: CGFloat
}

enum SnowballChasePhase {
    case none
    case snowballApproaching  // Giant snowball rolls in from the right chasing Ducky
    case runningAway          // Ducky runs left trying to escape
    case sweptUp              // Snowball catches and engulfs Ducky; limbs stick out
    case rollingOffScreen     // Snow pile + Ducky rolls off the right edge
    case returning            // Ducky walks back in with snow clinging to them
    case shakingOff           // Ducky shakes the snow off; animation ends
}

enum AutumnLeavesPhase {
    case none
    case appearing   // Leaf mound fades in on the desktop
    case noticing    // Duck stops, turns toward the pile, and stares in wonder
    case excited     // Duck bounces and wiggles with puppy-like excitement
    case running     // Duck sprints toward the pile, accelerating
    case jumping     // Duck leaps in a parabolic arc toward the pile centre
    case submerging  // Duck lands inside the pile — leaves burst, duck vanishes
    case submerged   // Duck completely hidden beneath the leaves for ~1–2 seconds
    case fading      // Mound fades out before ending
}