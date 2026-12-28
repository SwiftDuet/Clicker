import Foundation
import SwiftDuet

/// Controller of the window that shows the value and changes the stride.
///
/// On macOS, a click in it while it's inactive also reaches the page, so the stride changes at the first click.
@Exposed("Frontend/DisplayWindow.js")
final class DisplayWindow: Window, CounterDelegate {
    @Tell var count = 0
    @Tell var stride = 1
    /// Whether the system has a share sheet, without which the page hides its button. Linux has none.
    @Tell var canShare: Bool = ShareSheet.isAvailable

    private let counter: Counter

    /// The page that shows the value and the stride.
    override var page: any Page {
        LocalPage(index: Bundle.module.url(forResource: "display", withExtension: "html", subdirectory: "Frontend")!)
    }

    init(counter: Counter) {
        self.counter = counter
        super.init(
            title: "Value",
            size: Size(width: 320, height: 240),
            configuration: .normal.appKit { $0.acceptsFirstMouse = true }
        )
        counter.delegate = self
        counterDidChange(counter)
    }

    func counterDidChange(_ counter: Counter) {
        count = counter.count
        stride = counter.stride
    }

    /// Asks the page whether the window can close.
    @Ask func canClose() async throws(AskError) -> Bool

    /// Closes only if the page sees the counter at zero. If the page can't answer, the window stays open.
    override func shouldClose() async -> Bool {
        await (try? canClose()) ?? false
    }

    @Invocable func toggleStride() {
        counter.toggleStride()
    }

    /// The application's menus, and File, with Print, which prints a report of the counter, and Share, which shares its
    /// value where the system has a share sheet.
    override var menuBar: MenuBar? {
        MenuBar {
            Menu.application
            Menu(Desktop.shared.standardTexts.fileMenu) {
                MenuItem("&Print…", shortcut: "p") { self.printReport() }
                if canShare {
                    MenuItem("&Share…") { self.share() }
                }
                MenuItem.close
            }
            Menu.edit
            Menu.window
        }
    }

    /// Shares the counter's value as text.
    @Invocable func share() {
        let text = "Clicker: \(counter.count)"
        Task {
            await self.present(.share(.text(text)))
        }
    }

    /// Prints a report made from the model, which isn't the page the window shows.
    func printReport() {
        let report = """
        <!doctype html>
        <html>
        <head>
          <title>Clicker report</title>
          <style>
            @page { size: A4; margin: 2cm; }
            body { font-family: -apple-system, "Segoe UI", sans-serif; }
            .count { font-size: 96pt; font-weight: 600; }
          </style>
        </head>
        <body>
          <h1>Clicker</h1>
          <p class="count">\(counter.count)</p>
        </body>
        </html>
        """
        let page = LiteralPage(html: report)
        Task {
            await self.present(
                .print(.page(page)).jobName("Clicker Report")
            )
        }
    }
}

/// Controller of the tool window that holds the up/down buttons.
///
/// The value window owns it, and it appears below it. The user can't close it: it closes with the value window. On
/// macOS, it's a HUD panel, and its page has no background, so the HUD's dark, translucent background shows through.
@Exposed("Frontend/ButtonsWindow.js")
final class ButtonsWindow: Window {
    private let counter: Counter

    /// The page with the buttons.
    override var page: any Page {
        LocalPage(index: Bundle.module.url(forResource: "buttons", withExtension: "html", subdirectory: "Frontend")!)
    }

    init(counter: Counter, owner: DisplayWindow) {
        self.counter = counter
        super.init(
            title: "Buttons",
            size: Size(width: 180, height: 80),
            position: .beside(owner, .belowLeft),
            configuration: .tool(owner: owner, hud: true).closable(false)
        )
    }

    @Invocable func up() {
        counter.up()
    }

    @Invocable func down() {
        counter.down()
    }
}
