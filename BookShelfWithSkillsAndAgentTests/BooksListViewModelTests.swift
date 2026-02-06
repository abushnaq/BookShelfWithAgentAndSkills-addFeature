import Foundation
import Testing
@testable import BookShelfWithSkillsAndAgent

@MainActor
struct BooksListViewModelTests {
    @Test("Filters by status")
    func filtersByStatus() {
        let readBook = makeBook(title: "Read", author: "Author", status: .read)
        let wantBook = makeBook(title: "Want", author: "Author", status: .wantToRead)
        let repository = InMemoryBooksRepository(seedData: [readBook, wantBook])

        let readViewModel = BooksListViewModel(status: .read, repository: repository)
        #expect(readViewModel.books == [readBook])

        let wantViewModel = BooksListViewModel(status: .wantToRead, repository: repository)
        #expect(wantViewModel.books == [wantBook])
    }

    @Test("Sort order updates list")
    func sortOrderUpdates() {
        let bookA = makeBook(title: "B Title", author: "Author", status: .read, dateAdded: Date(timeIntervalSince1970: 2))
        let bookB = makeBook(title: "A Title", author: "Author", status: .read, dateAdded: Date(timeIntervalSince1970: 1))
        let repository = InMemoryBooksRepository(seedData: [bookA, bookB])

        let viewModel = BooksListViewModel(status: .read, repository: repository)
        #expect(viewModel.books == [bookA, bookB])

        viewModel.sortOrder = .titleAscending
        #expect(viewModel.books == [bookB, bookA])
    }

    @Test("Repository updates propagate after start")
    func repositoryUpdatesPropagate() async {
        let repository = InMemoryBooksRepository(seedData: [])
        let newBook = makeBook(title: "New", author: "Author", status: .read)

        var iterator = repository.booksStream().makeAsyncIterator()
        _ = await iterator.next()

        repository.add(newBook)
        let updated = await iterator.next() ?? []

        #expect(updated.contains(newBook))
    }

    @Test("Delete removes only selected items for the current status")
    func deleteRemovesCorrectItems() {
        let oldReadBook = makeBook(title: "Old", author: "Author", status: .read, dateAdded: Date(timeIntervalSince1970: 1))
        let newReadBook = makeBook(title: "New", author: "Author", status: .read, dateAdded: Date(timeIntervalSince1970: 2))
        let wantBook = makeBook(title: "Want", author: "Author", status: .wantToRead, dateAdded: Date(timeIntervalSince1970: 3))
        let repository = InMemoryBooksRepository(seedData: [oldReadBook, newReadBook, wantBook])

        let viewModel = BooksListViewModel(status: .read, repository: repository)
        #expect(viewModel.books == [newReadBook, oldReadBook])

        viewModel.delete(at: IndexSet(integer: 0))

        let remaining = repository.currentBooks()
        #expect(!remaining.contains(newReadBook))
        #expect(remaining.contains(oldReadBook))
        #expect(remaining.contains(wantBook))
    }
}
