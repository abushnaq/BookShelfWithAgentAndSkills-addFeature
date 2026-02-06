import Foundation
import Testing
@testable import BookShelfWithSkillsAndAgent

@MainActor
struct BookEditorViewModelTests {
    @Test("Save trims fields and normalizes optionals for read status")
    func saveReadBookNormalizesFields() {
        let repository = InMemoryBooksRepository(seedData: [])
        let viewModel = BookEditorViewModel(status: .read, repository: repository)

        viewModel.title = "  Title  "
        viewModel.author = "  Author  "
        viewModel.isbn = "  12345  "
        viewModel.coverURLString = "  https://example.com/cover.png  "
        viewModel.rating = 0
        viewModel.notes = "  Notes  "
        viewModel.dateCompleted = Date(timeIntervalSince1970: 100)

        viewModel.save()

        let saved = repository.currentBooks().first
        #expect(saved?.title == "Title")
        #expect(saved?.author == "Author")
        #expect(saved?.isbn == "12345")
        #expect(saved?.coverURL == URL(string: "https://example.com/cover.png"))
        #expect(saved?.rating == nil)
        #expect(saved?.notes == "Notes")
        #expect(saved?.status == .read)
        #expect(saved?.dateCompleted == viewModel.dateCompleted)
    }

    @Test("Save sets dateCompleted to nil for want-to-read status")
    func saveWantToReadOmitsCompletionDate() {
        let repository = InMemoryBooksRepository(seedData: [])
        let viewModel = BookEditorViewModel(status: .wantToRead, repository: repository)

        viewModel.title = "Title"
        viewModel.author = "Author"
        viewModel.dateCompleted = Date(timeIntervalSince1970: 100)

        viewModel.save()

        let saved = repository.currentBooks().first
        #expect(saved?.status == .wantToRead)
        #expect(saved?.dateCompleted == nil)
    }

    @Test("Save does nothing when required fields are missing")
    func saveRequiresTitleAndAuthor() {
        let repository = InMemoryBooksRepository(seedData: [])
        let viewModel = BookEditorViewModel(status: .read, repository: repository)

        viewModel.title = ""
        viewModel.author = "Author"
        viewModel.save()
        #expect(repository.currentBooks().isEmpty)

        viewModel.title = "Title"
        viewModel.author = ""
        viewModel.save()
        #expect(repository.currentBooks().isEmpty)
    }
}
