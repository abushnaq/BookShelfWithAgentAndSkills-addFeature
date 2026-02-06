import Foundation
import Observation

enum BooksSortOrder: String, CaseIterable {
    case dateAddedNewest
    case titleAscending
}

@MainActor
@Observable
final class BooksListViewModel {
    let status: BookStatus
    @ObservationIgnored private let repository: BooksRepository
    @ObservationIgnored private var observationTask: Task<Void, Never>?

    var books: [Book] = []
    var sortOrder: BooksSortOrder = .dateAddedNewest {
        didSet {
            guard oldValue != sortOrder else { return }
            refreshBooks()
        }
    }
    var editorViewModel: BookEditorViewModel?

    init(status: BookStatus, repository: BooksRepository) {
        self.status = status
        self.repository = repository
        refreshBooks()
    }

    func start() {
        guard observationTask == nil else { return }
        observationTask = Task { [weak self] in
            guard let self else { return }
            for await books in repository.booksStream() {
                updateBooks(from: books)
            }
        }
    }

    func stop() {
        observationTask?.cancel()
        observationTask = nil
    }

    func presentAddSheet() {
        editorViewModel = BookEditorViewModel(status: status, repository: repository)
    }

    func delete(at offsets: IndexSet) {
        for index in offsets {
            let book = books[index]
            repository.delete(id: book.id)
        }
    }

    var moveTargets: [BookStatus] {
        BookStatus.allCases.filter { $0 != status }
    }

    func move(_ book: Book, to target: BookStatus) {
        guard book.status != target else { return }
        var updated = book
        updated.status = target
        repository.update(updated)
    }

    private func refreshBooks() {
        updateBooks(from: repository.currentBooks())
    }

    private func updateBooks(from allBooks: [Book]) {
        let filtered = Self.filteredBooks(from: allBooks, status: status, sortOrder: sortOrder)
        if filtered != books {
            books = filtered
        }
    }

    private static func filteredBooks(from books: [Book], status: BookStatus, sortOrder: BooksSortOrder) -> [Book] {
        let filtered = books.filter { $0.status == status }
        switch sortOrder {
        case .dateAddedNewest:
            return filtered.sorted { $0.dateAdded > $1.dateAdded }
        case .titleAscending:
            return filtered.sorted { $0.title.localizedStandardCompare($1.title) == .orderedAscending }
        }
    }
}
