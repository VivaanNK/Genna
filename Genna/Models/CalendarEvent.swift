import Foundation

struct CalendarEvent: Identifiable, Codable {
    let id: UUID
    var title: String
    var location: String
    var startTime: Date
    var endTime: Date

    init(
        id: UUID = UUID(),
        title: String,
        location: String,
        startTime: Date = Date(),
        endTime: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.location = location
        self.startTime = startTime
        self.endTime = endTime
    }
}
