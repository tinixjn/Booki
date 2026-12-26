import Foundation
import SwiftUI

class LibraryViewModel: ObservableObject {
    @Published var books: [Book] = [
        Book(
            title: "Кобзар",
            author: "Тарас Шевченко",
            status: .reading,
            totalPages: 420,
            currentPage: 150,
            rating: 5,
            notes: "Улюблена збірка."
        ),
        Book(
            title: "Тіні забутих предків",
            author: "Михайло Коцюбинський",
            status: .finished,
            totalPages: 250,
            currentPage: 250,
            rating: 5,
            notes: "Неймовірна атмосфера Карпат."
        )
    ]
    
    func addBook(_ book: Book) {
        books.append(book)
    }
}