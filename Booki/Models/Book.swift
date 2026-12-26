import Foundation

enum ReadingStatus: String, Codable, CaseIterable {
    case wantToRead = "Хочу прочитати"
    case reading    = "Читаю"
    case finished   = "Прочитано"
}

struct Book: Identifiable, Codable {
    var id: UUID = UUID()
    var title: String
    var author: String
    var status: ReadingStatus
    var totalPages: Int
    var currentPage: Int
    var rating: Int?
    var notes: String
    
    // Відсоток прочитаного для прогрес-бару
    var progress: Double {
        guard totalPages > 0 else { return 0 }
        return Double(currentPage) / Double(totalPages)
    }
}