import Foundation

enum ChatSender: String, Codable {
    case user
    case genna
}

struct ChatMessage: Identifiable, Codable {
    let id: UUID
    var text: String
    var sender: ChatSender
    var timestamp: Date

    init(
        id: UUID = UUID(),
        text: String,
        sender: ChatSender,
        timestamp: Date = Date()
    ) {
        self.id = id
        self.text = text
        self.sender = sender
        self.timestamp = timestamp
    }
}
