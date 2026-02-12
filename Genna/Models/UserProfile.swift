import Foundation

struct UserProfile: Identifiable, Codable {
    let id: UUID
    var firstName: String
    var lastName: String
    var avatarImageName: String
    var stylePreferences: [String]

    init(
        id: UUID = UUID(),
        firstName: String = "Vivaan",
        lastName: String = "",
        avatarImageName: String = "person.circle.fill",
        stylePreferences: [String] = ["Casual", "Streetwear"]
    ) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.avatarImageName = avatarImageName
        self.stylePreferences = stylePreferences
    }
}
