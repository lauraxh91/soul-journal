import SwiftUI

struct WeeklySection: View {
    @EnvironmentObject var store: JournalStore
    @EnvironmentObject var claude: ClaudeService
    @EnvironmentObject var profileStore: ProfileStore
    @State private var reflection = ""
    @State private var loading = false

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("🌿", bg: Color.dusk.opacity(0.13),
                          label: "Sunday Reflection", title: "Deeper Soul Work", badge: "20 min")

            SectionCard(accent: .dusk) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Once a week \u{2014} Sunday")
                        .font(.system(size: 9, weight: .medium))
                        .kerning(2).textCase(.uppercase)
                        .foregroundColor(.dusk)
                        .padding(.horizontal, 12).padding(.vertical, 3)
                        .background(Color.dusk.opacity(0.09))
                        .clipShape(RoundedRectangle(cornerRadius: 100))
                        .overlay(RoundedRectangle(cornerRadius: 100).stroke(Color.dusk.opacity(0.25)))
                        .padding(.bottom, 16)

                    PromptField(
                        question: "\u{201C}Where am I on the spectrum this week overall?\u{201D}",
                        hint: "Look back. What patterns do you see? What shifted?",
                        text: $store.currentEntry.weeklySpectrum,
                        placeholder: "This week I noticed that I\u{2026}",
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}Who am I becoming?\u{201D}",
                        hint: "Not who you were. Who are you actively becoming right now.",
                        text: $store.currentEntry.becoming,
                        placeholder: "I am becoming someone who\u{2026}",
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}What does love feel like when I am not afraid?\u{201D}",
                        hint: "Train your nervous system toward this. Describe a feeling, not a person.",
                        hintStyle: .ai,
                        text: $store.currentEntry.loveFeeling,
                        placeholder: "When I am not afraid, love feels like\u{2026}",
                        disabled: store.isReadOnly
                    )

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "\u{201C}What would I do differently this coming week?\u{201D}",
                        hint: nil,
                        text: $store.currentEntry.commitment,
                        placeholder: "This week I commit to\u{2026}",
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
            reflection = try await claude.weeklyReflection(
                profile: profileStore.profile,
                spectrum: store.currentEntry.weeklySpectrum,
                becoming: store.currentEntry.becoming,
                love: store.currentEntry.loveFeeling,
                commitment: store.currentEntry.commitment
            )
        } catch {
            reflection = "Something beautiful is unfolding in you, even when you can\u{2019}t see it yet."
        }
    }
}
