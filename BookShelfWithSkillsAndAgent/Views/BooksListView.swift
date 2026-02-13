import Observation
import SwiftUI

struct BooksListView: View {
    @State private var showsAbout: Bool = false
    @Bindable var viewModel: BooksListViewModel

    init(viewModel: BooksListViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        List {
            if viewModel.books.isEmpty {
                ContentUnavailableView(
                    "No Books Yet",
                    systemImage: "books.vertical",
                    description: Text("Add your first book to get started.")
                )
                .listRowBackground(Color.clear)
            } else {
                ForEach(viewModel.books) { book in
                    BookRowView(book: book)
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            ForEach(viewModel.moveTargets, id: \.self) { target in
                                Button {
                                    withAnimation(.snappy) {
                                        viewModel.move(book, to: target)
                                    }
                                } label: {
                                    Label("Move to \(target.title)", systemImage: "arrowshape.turn.up.right")
                                }
                                .tint(.blue)
                            }
                        }
                }
                .onDelete(perform: viewModel.delete)
            }
        }
        .listStyle(.insetGrouped)
        .listRowSpacing(8)
        .navigationTitle(viewModel.status.title)
        .animation(.snappy, value: viewModel.books)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.presentAddSheet()
                } label: {
                    Label("Add Book", systemImage: "plus")
                }
            }
            ToolbarItem(placement: .topBarLeading) {
                Menu {
                    Picker("Sort", selection: $viewModel.sortOrder) {
                        Text("Date Added").tag(BooksSortOrder.dateAddedNewest)
                        Text("Title").tag(BooksSortOrder.titleAscending)
                    }
                    Divider()
                    Button("About") {
                        showsAbout = true
                    }
                } label: {
                    Label("Sort", systemImage: "arrow.up.arrow.down")
                }
            }
        }
        .navigationDestination(isPresented: $showsAbout) {
            AboutView()
        }
        .sheet(item: $viewModel.editorViewModel) { editorViewModel in
            BookEditorView(viewModel: editorViewModel)
        }
        .task {
            viewModel.start()
        }
        .onDisappear {
            viewModel.stop()
        }
    }
}

private struct AboutView: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("BookShelfWithSkillsAndAgent")
                .font(.title2)
            Text(Date.now, format: .dateTime.day().month().year())
                .font(.body)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .padding(.top, 24)
        .navigationTitle("About")
    }
}
