import SwiftUI

struct BookRowView: View {
    let book: Book

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text(book.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                Text(book.author)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(1)

                if let rating = book.rating {
                    HStack(spacing: 4) {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                        Text("\(rating)/5")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                if !book.notes.isEmpty {
                    Text(book.notes)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)
                }
            }

            Spacer(minLength: 8)

            if book.status == .read, let date = book.dateCompleted {
                VStack(alignment: .trailing, spacing: 6) {
                    Text("Finished")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    Text(date, format: .dateTime.month(.abbreviated).day())
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(.vertical, 8)
        .listRowSeparator(.hidden)
        .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
        .listRowBackground(BookRowBackground())
    }
}

private struct BookRowBackground: View {
    var body: some View {
        Group {
            if #available(iOS 26, *) {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .glassEffect(.regular, in: .rect(cornerRadius: 12))
            } else {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(.thinMaterial)
            }
        }
        .padding(.vertical, 4)
    }
}
