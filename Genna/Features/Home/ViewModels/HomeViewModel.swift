import SwiftUI

@Observable
final class HomeViewModel {
    var greeting = ""
    var chatMessages: [ChatMessage] = []
    var recommendations: [OutfitRecommendation] = []
    var upcomingEvent: CalendarEvent?
    var weather = WeatherInfo()
    var replyText = ""

    func loadData(user: UserProfile) {
        greeting = "Hey \(user.firstName)!"
        chatMessages = MockDataService.sampleMessages
        recommendations = MockDataService.sampleRecommendations
        upcomingEvent = MockDataService.sampleEvent
        weather = MockDataService.sampleWeather
    }

    func sendReply(via chatService: ChatService) {
        let text = replyText.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return }
        replyText = ""
        chatService.sendMessage(text)
    }
}
