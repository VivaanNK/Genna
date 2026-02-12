import Foundation

@Observable
final class ChatService {
    private(set) var messages: [ChatMessage] = []

    private let mockResponses = [
        "Great choice! I can help you style that.",
        "That would look amazing with your dark jeans!",
        "I'd recommend pairing it with something lighter on top.",
        "Want me to put together a full outfit for you?",
        "Based on your style, I think you'd love this combination.",
    ]

    init() {
        self.messages = MockDataService.sampleMessages
    }

    func sendMessage(_ text: String) {
        let userMessage = ChatMessage(text: text, sender: .user)
        messages.append(userMessage)

        Task { @MainActor in
            try? await Task.sleep(for: .seconds(1))
            let response = mockResponses.randomElement() ?? "Let me think about that..."
            let gennaMessage = ChatMessage(text: response, sender: .genna)
            messages.append(gennaMessage)
        }
    }
}
