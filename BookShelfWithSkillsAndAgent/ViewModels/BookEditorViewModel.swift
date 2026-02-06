import Foundation
import Observation

@MainActor
@Observable
final class BookEditorViewModel: Identifiable {
    let id: UUID = UUID()
    let status: BookStatus
    @ObservationIgnored private let repository: BooksRepository

    var title: String = ""
    var author: String = ""
    var isbn: String = ""
    var coverURLString: String = ""
    var rating: Int = 0
    var notes: String = ""
    var dateCompleted: Date = Date()

    init(status: BookStatus, repository: BooksRepository) {
        self.status = status
        self.repository = repository
    }

    var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        !author.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    func save() {
        guard canSave else { return }
        let isbnValue = isbn.trimmingCharacters(in: .whitespacesAndNewlines)
        let coverURLValue = coverURLString.trimmingCharacters(in: .whitespacesAndNewlines)
        let book = Book(
            title: title.trimmingCharacters(in: .whitespacesAndNewlines),
            author: author.trimmingCharacters(in: .whitespacesAndNewlines),
            isbn: isbnValue.isEmpty ? nil : isbnValue,
            coverURL: URL(string: coverURLValue),
            rating: rating == 0 ? nil : rating,
            notes: notes.trimmingCharacters(in: .whitespacesAndNewlines),
            dateCompleted: status == .read ? dateCompleted : nil,
            status: status
        )
        repository.add(book)
    }
}
