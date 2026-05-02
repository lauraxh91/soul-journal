import Foundation

class ProfileStore: ObservableObject {
    @Published var profile: UserProfile {
        didSet { save() }
    }

    private let key = "soul_journal_profile_v1"

    init() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode(UserProfile.self, from: data) {
            profile = decoded
        } else {
            profile = UserProfile()
        }
    }

    var needsOnboarding: Bool { !profile.isComplete }

    func reset() {
        profile = UserProfile()
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(profile) else { return }
        UserDefaults.standard.set(data, forKey: key)
    }
}
