import Foundation
import Testing
@testable import BookShelfWithSkillsAndAgent

@MainActor
struct InMemoryBooksRepositoryTests {
    @Test("Books stream yields initial and updated values")
    func streamYieldsUpdates() async {
        let bookA = makeBook(title: "A", author: "Author", status: .read)
        let repository = InMemoryBooksRepository(seedData: [bookA])
        var iterator = repository.booksStream().makeAsyncIterator()

        let initial = await iterator.next() ?? []
        #expect(initial == [bookA])

        let bookB = makeBook(title: "B", author: "Author", status: .wantToRead)
        repository.add(bookB)

        let updated = await iterator.next() ?? []
        #expect(updated == [bookA, bookB])
    }

    @Test("CRUD operations update current books")
    func crudOperations() {
        let bookA = makeBook(title: "A", author: "Author", status: .read)
        let repository = InMemoryBooksRepository(seedData: [bookA])

        let bookB = makeBook(title: "B", author: "Author", status: .wantToRead)
        repository.add(bookB)
        #expect(repository.currentBooks().count == 2)

        var updatedBookB = bookB
        updatedBookB.title = "B Updated"
        repository.update(updatedBookB)
        #expect(repository.currentBooks().contains(updatedBookB))

        repository.delete(id: bookA.id)
        #expect(repository.currentBooks().count == 1)
        #expect(!repository.currentBooks().contains(bookA))
    }
}
