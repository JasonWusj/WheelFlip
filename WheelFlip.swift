import Cocoa

let axes: [CGEventField] = [
    .scrollWheelEventDeltaAxis1, .scrollWheelEventDeltaAxis2,
    .scrollWheelEventPointDeltaAxis1, .scrollWheelEventPointDeltaAxis2,
    .scrollWheelEventFixedPtDeltaAxis1, .scrollWheelEventFixedPtDeltaAxis2
]

func reverseWheel(_ event: CGEvent) {
    if event.getIntegerValueField(.scrollWheelEventIsContinuous) != 0 { return }
    // 写入行数会重算像素距离和定点值，先保留六个原值。
    let values = axes.map(event.getIntegerValueField)
    for (field, value) in zip(axes, values) {
        event.setIntegerValueField(field, value: -value)
    }
}

let app = NSApplication.shared
let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
item.button?.image = NSImage(systemSymbolName: "computermouse", accessibilityDescription: "反转滚轮")
let menu = NSMenu()
let status = menu.addItem(withTitle: "等待「辅助功能」授权", action: nil, keyEquivalent: "")
menu.addItem(.separator())
menu.addItem(withTitle: "退出反转滚轮", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
item.menu = menu

var tap: CFMachPort?
func start() {
    tap = CGEvent.tapCreate(tap: .cgSessionEventTap, place: .headInsertEventTap,
        options: .defaultTap, eventsOfInterest: 1 << CGEventType.scrollWheel.rawValue,
        callback: { _, type, event, _ in
            if type == .scrollWheel { reverseWheel(event) }
            if type == .tapDisabledByTimeout, let tap { CGEvent.tapEnable(tap: tap, enable: true) }
            if type == .tapDisabledByUserInput { status.title = "已暂停，请退出后重新打开" }
            return .passUnretained(event)
        }, userInfo: nil)
    if let tap {
        CFRunLoopAddSource(CFRunLoopGetMain(), CFMachPortCreateRunLoopSource(nil, tap, 0), .commonModes)
        status.title = "已反转鼠标滚轮"
        return
    }
    status.title = "启动失败，请检查「辅助功能」权限后重开"
}

func launch() {
    let prompt = [kAXTrustedCheckOptionPrompt.takeUnretainedValue() as String: true] as CFDictionary
    if AXIsProcessTrustedWithOptions(prompt) { return start() }
    Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
        if !AXIsProcessTrusted() { return }
        timer.invalidate()
        start()
    }
}

launch()
app.run()
