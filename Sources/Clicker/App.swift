import SwiftDuet

@MainActor
final class AppDelegate: DesktopDelegate {
    let counter = Counter()
    lazy var display = DisplayWindow(counter: counter)
    lazy var buttons = ButtonsWindow(counter: counter, owner: display)

    func didFinishLaunching() {
        Desktop.shared.attach(display)
        Desktop.shared.attach(buttons)
    }
}

@main
struct Clicker {
    @MainActor
    static func main() {
        Desktop.shared.delegate = AppDelegate()
        Desktop.shared.run()
    }
}
