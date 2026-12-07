import Cocoa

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

    // Snow duck sketch state
    var snowDuckPhase: SnowDuckPhase = .none
    var snowDuckTicks: Int = 0

    // Snowball chase sketch state
    var snowballChasePhase: SnowballChasePhase = .none
    var snowballChaseTicks: Int = 0
    var savedLocationBeforeSnowball: NSPoint = .zero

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
        sketchesMenu.addItem(NSMenuItem(title: "Snow Duck", action: #selector(runSnowDuckSketch), keyEquivalent: ""))
        sketchesMenu.addItem(NSMenuItem(title: "Snowball Chase", action: #selector(runSnowballChaseSketch), keyEquivalent: ""))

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

    @objc func runSnowDuckSketch() {
        prepareForManualSketch()
        startSnowDuckSketch()
    }

    @objc func runSnowballChaseSketch() {
        prepareForManualSketch()
        startSnowballChaseSketch()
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
                switch Int.random(in: 0..<11) {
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
                case 8:
                    self.startSnowDuckSketch()
                case 9:
                    self.startSnowballChaseSketch()
                default:
                    self.startUfoSketch()
                }
            }
        }

        Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { _ in
            self.updatePosition()
        }

        if let idx = CommandLine.arguments.firstIndex(of: "--run-sketch"),
           idx + 1 < CommandLine.arguments.count {
            let name = CommandLine.arguments[idx + 1]
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                self.runDemoSketch(named: name)
            }
        }
    }
}
