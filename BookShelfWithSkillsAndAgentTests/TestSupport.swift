import Foundation
import Testing
@testable import BookShelfWithSkillsAndAgent

func waitFor(
    _ description: String,
    timeout: Duration = .seconds(1),
    pollInterval: Duration = .milliseconds(10),
    _ predicate: @MainActor () -> Bool
) async {
    let clock = ContinuousClock()
    let deadline = clock.now.advanced(by: timeout)
    while clock.now < deadline {
        if await MainActor.run(body: predicate) {
            return
        }
        try? await clock.sleep(for: pollInterval)
    }
    #expect(await MainActor.run(body: predicate), "Timed out: \(description)")
}

@MainActor
func makeBook(
    title: String,
    author: String,
    status: BookStatus,
    dateAdded: Date = Date(timeIntervalSince1970: 1)
) -> Book {
    Book(
        title: title,
        author: author,
        dateAdded: dateAdded,
        status: status
    )
}
