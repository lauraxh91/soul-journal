import SwiftUI

struct EveningSection: View {
    @EnvironmentObject var store: JournalStore
    @EnvironmentObject var claude: ClaudeService
    @EnvironmentObject var profileStore: ProfileStore
    @State private var reflection = ""
    @State private var loading = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("🌙", bg: Color.dusk.opacity(0.13),
                          label: "Evening Release", title: "Coming Home to Yourself", badge: "10 min")

            SectionCard(accent: .dusk) {
                VStack(alignment: .leading, spacing: 0) {
                    PromptField(
                        question: "\u{201C}What did I feel today that I didn\u{2019}t say out loud?\u{201D}",
                        hint: "Just name it. You don\u{2019}t need to solve it. It just needs to be seen.",
                        text: $store.currentEntry.unsaid,
                        placeholder: "Today I felt\u{2026} and I didn\u{2019}t say it because\u{2026}",
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}Where did I abandon myself today?\u{201D}",
                        hint: "Did you say yes when you meant no? Did you reach out from fear rather than love?",
                        hintStyle: .ai,
                        text: $store.currentEntry.abandon,
                        placeholder: "I abandoned myself when\u{2026}",
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}One thing I did well today.\u{201D}",
                        hint: "Non-negotiable. Prove your inner critic wrong here. Even tiny counts.",
                        hintStyle: .ai,
                        text: $store.currentEntry.didWell,
                        placeholder: "Today I did well when I\u{2026}",
                        short: true,
                        disabled: store.isReadOnly
                    )

                    ReflectionArea(reflection: $reflection, loading: loading, disabled: store.isReadOnly) {
                        await fetchReflection()
                    }
                }
            }
        }
    }

    private func fetchReflection() async {
        loading = true
        defer { loading = false }
        do {
            reflection = try await claude.eveningReflection(
                profile: profileStore.profile,
                unsaid: store.currentEntry.unsaid,
                abandon: store.currentEntry.abandon,
                didWell: store.currentEntry.didWell
            )
        } catch {
            reflection = "Something beautiful is unfolding in you, even when you can\u{2019}t see it yet."
        }
    }
}
