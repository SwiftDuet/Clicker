@testable import Clicker
import SwiftDuetTesting
import Testing

// A TestPage takes the place of a window's page, so these tests need no screen.

@MainActor @Test func buttonsChangeTheValueShown() throws {
    let counter = Counter()
    let display = DisplayWindow(counter: counter)
    let displayPage = try TestPage(for: display)
    let buttonsPage = try TestPage(for: ButtonsWindow(counter: counter, owner: display))

    try buttonsPage.invoke.up()
    try buttonsPage.invoke.up()
    try buttonsPage.invoke.down()

    #expect(try displayPage.state.count == 1)
}

@MainActor @Test func strideChangesFromThePage() throws {
    let page = try TestPage(for: DisplayWindow(counter: Counter()))

    try page.invoke.toggleStride()

    #expect(try page.state.stride == 10)
}

@MainActor @Test(arguments: [true, false]) func pageDecidesWhetherTheWindowCloses(canClose: Bool) async throws {
    let window = DisplayWindow(counter: Counter())
    let page = try TestPage(for: window)
    page.answer.canClose { canClose }

    #expect(await window.shouldClose() == canClose)
}

@MainActor @Test func windowStaysOpenIfThePageDoesNotAnswer() async throws {
    let window = DisplayWindow(counter: Counter())
    let page = try TestPage(for: window)
    let question = page.question.canClose()

    async let closes = window.shouldClose()
    try await question.asked()
    question.expire()

    #expect(await closes == false)
}
