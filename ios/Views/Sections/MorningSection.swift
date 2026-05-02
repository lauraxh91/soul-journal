import SwiftUI

struct MorningSection: View {
    @EnvironmentObject var store: JournalStore
    @EnvironmentObject var claude: ClaudeService
    @EnvironmentObject var profileStore: ProfileStore
    @State private var reflection = ""
    @State private var loading = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("☀️", bg: Color.gold.opacity(0.13),
                          label: "Morning Practice", title: "Opening the Day", badge: "10 min")

            SectionCard {
                VStack(alignment: .leading, spacing: 0) {
                    PromptField(
                        question: "\u{201C}Who am I today?\u{201D}",
                        hint: "Three qualities you embody right now — not how you feel, but who you ARE.",
                        text: $store.currentEntry.who,
                        placeholder: "I am loyal. I am perceptive. I am brave enough to look at myself honestly\u{2026}",
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}What am I building?\u{201D}",
                        hint: "One sentence. What are you moving toward today \u{2014} however small.",
                        text: $store.currentEntry.building,
                        placeholder: "Today I am building\u{2026}",
                        short: true,
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}What will I receive today?\u{201D}",
                        hint: "Not give \u{2014} receive. Let something in today.",
                        hintStyle: .ai,
                        text: $store.currentEntry.receive,
                        placeholder: "Today I am open to receiving\u{2026}",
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
            reflection = try await claude.morningReflection(
                profile: profileStore.profile,
                who: store.currentEntry.who,
                building: store.currentEntry.building,
                receive: store.currentEntry.receive,
                moods: store.currentEntry.moods
            )
        } catch {
            reflection = "Something beautiful is unfolding in you, even when you can\u{2019}t see it yet."
        }
    }
}
