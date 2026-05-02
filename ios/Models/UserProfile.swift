import Foundation

struct UserProfile: Codable {
    var name: String = ""
    var heartTheme: String = ""      // What they're working through
    var innerCritic: String = ""     // Their specific self-doubt voice
    var attachmentStyle: String = "" // How they respond when scared
    var desires: [String] = []       // What they want to feel more of

    var isComplete: Bool {
        !name.isEmpty && !heartTheme.isEmpty &&
        !innerCritic.isEmpty && !attachmentStyle.isEmpty && !desires.isEmpty
    }

    var aiContext: String {
        """
        Name: \(name)
        Currently working through: \(heartTheme)
        Inner critic often says: "\(innerCritic)"
        When scared in relationships, tends to: \(attachmentStyle)
        Wants to feel more: \(desires.joined(separator: ", "))
        """
    }
}
