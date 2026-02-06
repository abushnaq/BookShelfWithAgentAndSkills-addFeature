import SwiftUI

struct RootTabView: View {
    @State private var wantToReadViewModel: BooksListViewModel
    @State private var readViewModel: BooksListViewModel

    init(container: AppContainer) {
        _wantToReadViewModel = State(wrappedValue: BooksListViewModel(status: .wantToRead, repository: container.booksRepository))
        _readViewModel = State(wrappedValue: BooksListViewModel(status: .read, repository: container.booksRepository))
    }

    var body: some View {
        TabView {
            Tab("Want to Read", systemImage: "bookmark") {
                NavigationStack {
                    BooksListView(viewModel: wantToReadViewModel)
                }
            }

            Tab("Read", systemImage: "checkmark.circle") {
                NavigationStack {
                    BooksListView(viewModel: readViewModel)
                }
            }
        }
    }
}
