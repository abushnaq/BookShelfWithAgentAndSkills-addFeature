import Foundation

@MainActor
final class InMemoryBooksRepository: BooksRepository {
    private struct StreamToken {
        let id: UUID
        let continuation: AsyncStream<[Book]>.Continuation
    }

    private var books: [Book]
    private var streamTokens: [StreamToken] = []

    init(seedData: [Book] = []) {
        self.books = seedData
    }

    func booksStream() -> AsyncStream<[Book]> {
        AsyncStream { continuation in
            let token = StreamToken(id: UUID(), continuation: continuation)
            streamTokens.append(token)
            continuation.yield(books)

            continuation.onTermination = { [weak self] _ in
                Task { @MainActor in
                    guard let self else { return }
                    self.streamTokens.removeAll { $0.id == token.id }
                }
            }
        }
    }

    func currentBooks() -> [Book] {
        books
    }

    func add(_ book: Book) {
        books.append(book)
        notifySubscribers()
    }

    func update(_ book: Book) {
        guard let index = books.firstIndex(where: { $0.id == book.id }) else { return }
        books[index] = book
        notifySubscribers()
    }

    func delete(id: UUID) {
        books.removeAll { $0.id == id }
        notifySubscribers()
    }

    private func notifySubscribers() {
        for token in streamTokens {
            token.continuation.yield(books)
        }
    }
}
