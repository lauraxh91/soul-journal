import Foundation

struct JournalEntry: Codable, Identifiable {
    var id: String

    // Mood
    var moods: [String] = []

    // Morning
    var who: String = ""
    var building: String = ""
    var receive: String = ""

    // Breathing
    var breathNote: String = ""

    // Affirmations
    var customAffirmation: String = ""

    // Evening
    var unsaid: String = ""
    var abandon: String = ""
    var didWell: String = ""

    // Meter
    var meterValue: Double = 50
    var meterNote: String = ""

    // Weekly
    var weeklySpectrum: String = ""
    var becoming: String = ""
    var loveFeeling: String = ""
    var commitment: String = ""

    var savedAt: Date?

    static func todayKey() -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: Date())
    }

    static func displayDate(from key: String) -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        guard let date = f.date(from: key) else { return key }
        let out = DateFormatter()
        out.dateStyle = .full
        return out.string(from: date).uppercased()
    }
}
