import Observation
import SwiftUI

struct BookEditorView: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var viewModel: BookEditorViewModel

    init(viewModel: BookEditorViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Details") {
                    TextField("Title", text: $viewModel.title)
                        .textInputAutocapitalization(.words)
                    TextField("Author", text: $viewModel.author)
                        .textInputAutocapitalization(.words)
                    TextField("ISBN", text: $viewModel.isbn)
                        .textInputAutocapitalization(.never)
                    TextField("Cover URL", text: $viewModel.coverURLString)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.URL)
                }

                Section("Notes") {
                    TextField("Notes", text: $viewModel.notes, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Rating") {
                    Stepper("\(viewModel.rating)/5", value: $viewModel.rating, in: 0...5)
                }

                if viewModel.status == .read {
                    Section("Completed") {
                        DatePicker("Date Completed", selection: $viewModel.dateCompleted, displayedComponents: .date)
                    }
                }
            }
            .navigationTitle("Add Book")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.save()
                        dismiss()
                    }
                    .disabled(!viewModel.canSave)
                }
            }
        }
    }
}
