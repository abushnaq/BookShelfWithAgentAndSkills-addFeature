import Foundation

struct Book: Identifiable, Equatable, Sendable {
    let id: UUID
    var title: String
    var author: String
    var isbn: String?
    var coverURL: URL?
    var rating: Int?
    var notes: String
    var dateAdded: Date
    var dateCompleted: Date?
    var status: BookStatus

    init(
        id: UUID = UUID(),
        title: String,
        author: String,
        isbn: String? = nil,
        coverURL: URL? = nil,
        rating: Int? = nil,
        notes: String = "",
        dateAdded: Date = Date(),
        dateCompleted: Date? = nil,
        status: BookStatus
    ) {
        self.id = id
        self.title = title
        self.author = author
        self.isbn = isbn
        self.coverURL = coverURL
        self.rating = rating
        self.notes = notes
        self.dateAdded = dateAdded
        self.dateCompleted = dateCompleted
        self.status = status
    }
}

enum BookStatus: String, CaseIterable, Codable, Sendable {
    case wantToRead
    case read

    var title: String {
        switch self {
        case .wantToRead:
            return "Want to Read"
        case .read:
            return "Read"
        }
    }
}
