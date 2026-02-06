import Foundation

@MainActor
protocol BooksRepository: AnyObject {
    func booksStream() -> AsyncStream<[Book]>
    func currentBooks() -> [Book]
    func add(_ book: Book)
    func update(_ book: Book)
    func delete(id: UUID)
}
