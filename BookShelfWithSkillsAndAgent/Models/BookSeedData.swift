import Foundation

extension Array where Element == Book {
    static var sample: [Book] {
        [
            Book(
                title: "The Pragmatic Programmer",
                author: "Andrew Hunt, David Thomas",
                isbn: "9780201616224",
                rating: 5,
                notes: "Classic software craftsmanship advice.",
                dateCompleted: Date().addingTimeInterval(-86_400 * 30),
                status: .read
            ),
            Book(
                title: "Clean Architecture",
                author: "Robert C. Martin",
                isbn: "9780134494166",
                rating: 4,
                notes: "Good principles, debate the examples.",
                dateCompleted: Date().addingTimeInterval(-86_400 * 90),
                status: .read
            ),
            Book(
                title: "Designing Data-Intensive Applications",
                author: "Martin Kleppmann",
                isbn: "9781449373320",
                notes: "Heavy but worth it.",
                status: .wantToRead
            )
        ]
    }
}
