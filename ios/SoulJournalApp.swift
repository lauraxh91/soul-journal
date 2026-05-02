import SwiftUI

@main
struct SoulJournalApp: App {
    @StateObject private var store = JournalStore()
    @StateObject private var claude = ClaudeService()
    @StateObject private var profileStore = ProfileStore()

    var body: some Scene {
        WindowGroup {
            if profileStore.needsOnboarding {
                OnboardingView()
                    .environmentObject(profileStore)
            } else {
                ContentView()
                    .environmentObject(store)
                    .environmentObject(claude)
                    .environmentObject(profileStore)
            }
        }
    }
}
