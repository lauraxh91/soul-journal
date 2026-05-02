import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var claude: ClaudeService
    @EnvironmentObject var profileStore: ProfileStore
    @Environment(\.dismiss) private var dismiss
    @State private var keyDraft = ""
    @State private var showRedoAlert = false
    @State private var showOnboarding = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.warm.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 32) {

                        // API Key section
                        VStack(alignment: .leading, spacing: 16) {
                            sectionTitle("Claude API Key")

                            Text("Stored locally on your device and never shared.")
                                .font(.system(size: 13))
                                .foregroundColor(.muted)

                            VStack(alignment: .leading, spacing: 8) {
                                Text("ANTHROPIC API KEY")
                                    .font(.system(size: 9, weight: .medium))
                                    .kerning(3).textCase(.uppercase)
                                    .foregroundColor(.muted)

                                SecureField("sk-ant-\u{2026}", text: $keyDraft)
                                    .font(AppFont.crimson(size: 14))
                                    .padding(12)
                                    .background(Color.parchment)
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                                    .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.border))
                            }

                            Button("Save Key") {
                                claude.apiKey = keyDraft
                                dismiss()
                            }
                            .font(AppFont.crimson(size: 11))
                            .kerning(3).textCase(.uppercase)
                            .foregroundColor(.white)
                            .padding(.horizontal, 28).padding(.vertical, 11)
                            .background(Color.gold)
                            .clipShape(RoundedRectangle(cornerRadius: 100))
                            .shadow(color: Color.gold.opacity(0.28), radius: 8, y: 3)

                            Text("Get your key at console.anthropic.com \u{2192} API Keys")
                                .font(AppFont.cormorant(size: 13, italic: true))
                                .foregroundColor(.dusk)
                        }

                        GoldDivider()

                        // Profile section
                        VStack(alignment: .leading, spacing: 16) {
                            sectionTitle("Your Profile")

                            if profileStore.profile.isComplete {
                                profileSummary
                            }

                            Button("Redo Questionnaire") {
                                showRedoAlert = true
                            }
                            .font(AppFont.crimson(size: 11))
                            .kerning(2).textCase(.uppercase)
                            .foregroundColor(.dusk)
                            .padding(.horizontal, 20).padding(.vertical, 10)
                            .background(Color.dusk.opacity(0.08))
                            .clipShape(RoundedRectangle(cornerRadius: 100))
                            .overlay(RoundedRectangle(cornerRadius: 100).stroke(Color.dusk.opacity(0.3)))
                        }
                    }
                    .padding(24)
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(.gold)
                }
            }
            .onAppear { keyDraft = claude.apiKey }
            .alert("Redo Questionnaire?", isPresented: $showRedoAlert) {
                Button("Reset & Redo", role: .destructive) {
                    profileStore.reset()
                    dismiss()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Your journal entries will be kept. Only your profile answers will be reset.")
            }
        }
    }

    private func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(AppFont.cormorant(size: 22))
            .foregroundColor(.ink)
    }

    private var profileSummary: some View {
        VStack(alignment: .leading, spacing: 10) {
            profileRow(label: "Name", value: profileStore.profile.name)
            profileRow(label: "Working through", value: profileStore.profile.heartTheme)
            profileRow(label: "Inner critic", value: "\u{201C}\(profileStore.profile.innerCritic)\u{201D}")
            profileRow(label: "Tends to", value: profileStore.profile.attachmentStyle)
            profileRow(label: "Wants to feel", value: profileStore.profile.desires.joined(separator: ", "))
        }
        .padding(16)
        .background(Color.parchment)
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.border))
    }

    private func profileRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label.uppercased())
                .font(.system(size: 8, weight: .medium))
                .kerning(2)
                .foregroundColor(.muted)
            Text(value)
                .font(AppFont.cormorant(size: 15))
                .foregroundColor(.ink)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
