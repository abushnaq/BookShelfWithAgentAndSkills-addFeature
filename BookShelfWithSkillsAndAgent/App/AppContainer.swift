import Foundation

@MainActor
final class AppContainer {
    let booksRepository: BooksRepository

    init(booksRepository: BooksRepository = InMemoryBooksRepository(seedData: .sample)) {
        self.booksRepository = booksRepository
    }
}
