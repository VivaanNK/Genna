import Foundation

struct WeatherInfo: Codable {
    var temperature: Int
    var condition: String
    var iconName: String

    init(
        temperature: Int = 72,
        condition: String = "Sunny",
        iconName: String = "sun.max.fill"
    ) {
        self.temperature = temperature
        self.condition = condition
        self.iconName = iconName
    }
}
