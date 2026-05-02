import SwiftUI

struct HomeView: View {
    @EnvironmentObject var store: JournalStore
    @EnvironmentObject var claude: ClaudeService
    @EnvironmentObject var profileStore: ProfileStore
    @State private var showHistory = false
    @State private var insight = ""
    @State private var insightLoading = true

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                header
                    .padding(.top, 24)
                    .padding(.bottom, 32)

                // Nav
                FlowLayout(spacing: 10) {
                    if store.isReadOnly {
                        Button("\u{2190} Today") { store.goToday() }
                            .pillStyle(color: .dusk)
                    }
                    Button("Past Entries\(store.entries.isEmpty ? "" : " (\(store.entries.count))")") {
                        showHistory = true
                    }
                    .pillStyle(color: .dusk)
                }
                .padding(.bottom, 20)

                // Read-only banner
                if store.isReadOnly {
                    Text("\u{1F4C5} Viewing a past entry \u{2014} read only.")
                        .font(.system(size: 12))
                        .foregroundColor(.dusk)
                        .padding(.vertical, 10).padding(.horizontal, 16)
                        .background(Color.dusk.opacity(0.07))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.dusk.opacity(0.22)))
                        .padding(.bottom, 16)
                        .transition(.opacity)
                }

                MoodRow().padding(.bottom, 24)

                InsightCard(text: insight, loading: insightLoading)
                    .padding(.bottom, 20)

                MorningSection().padding(.bottom, 16)
                BreathingSection().padding(.bottom, 16)
                AffirmationsSection().padding(.bottom, 16)
                EveningSection().padding(.bottom, 16)
                MeterSection().padding(.bottom, 16)
                WeeklySection().padding(.bottom, 16)

                if !store.isReadOnly {
                    SaveButton()
                        .padding(.top, 20)
                        .padding(.bottom, 52)
                }
            }
            .padding(.horizontal, 20)
        }
        .background(Color.warm.ignoresSafeArea())
        .sheet(isPresented: $showHistory) { HistoryView() }
        .task { await loadInsight() }
        .onChange(of: store.viewingDate) { _ in
            if store.isReadOnly { insightLoading = false }
        }
        .animation(.easeInOut(duration: 0.25), value: store.isReadOnly)
    }

    private var header: some View {
        VStack(spacing: 8) {
            BreathingMoon()

            HStack(spacing: 0) {
                Text("\(profileStore.profile.name.isEmpty ? "My" : profileStore.profile.name + "\u{2019}s") ")
                    .font(AppFont.cormorant(size: 36))
                    .foregroundColor(.ink)
                Text("Journal")
                    .font(AppFont.cormorant(size: 36, italic: true))
                    .foregroundColor(.gold)
            }

            Text(JournalEntry.displayDate(from: store.viewingDate))
                .font(.system(size: 10, weight: .medium))
                .kerning(3)
                .foregroundColor(.gold)

            Text("\u{201C}Am I choosing from love or from fear today?\u{201D}")
                .font(AppFont.cormorant(size: 15, italic: true))
                .foregroundColor(.muted)
        }
        .multilineTextAlignment(.center)
    }

    private func loadInsight() async {
        insightLoading = true
        do {
            insight = try await claude.dailyInsight(profile: profileStore.profile)
        } catch {
            insight = fallback()
        }
        insightLoading = false
    }

    private func fallback() -> String {
        let name = profileStore.profile.name.isEmpty ? "You" : profileStore.profile.name
        let pool = [
            "Today, \(name), notice every small moment you choose yourself \u{2014} not because you have to, but because you are worth choosing.",
            "You are not too much. You have simply been too available to people who couldn\u{2019}t hold you. Today, practice being held.",
            "The fear that love will leave is not a prophecy. It is an old wound speaking. Today, let it speak \u{2014} and then gently, let it rest.",
            "Receiving is not weakness. It is the practice you were born to master. Let something good reach you today.",
            "Your nervous system learned to brace for loss. That was wise once. Today, you are safe enough to try something different."
        ]
        let day = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 0
        return pool[day % pool.count]
    }
}

// MARK: - Animated moon

private struct BreathingMoon: View {
    @State private var scale: CGFloat = 1
    @State private var opacity: Double = 1

    var body: some View {
        Text("\u{1F319}")
            .font(.system(size: 28))
            .scaleEffect(scale)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeInOut(duration: 5).repeatForever(autoreverses: true)) {
                    scale = 0.96
                    opacity = 0.75
                }
            }
    }
}
