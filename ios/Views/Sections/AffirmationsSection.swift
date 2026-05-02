import SwiftUI

struct AffirmationsSection: View {
    @EnvironmentObject var store: JournalStore
    @State private var copiedIndex: Int? = nil

    private let affirmations = [
        "\u{201C}I am allowed to receive love without bracing for its loss\u{201D}",
        "\u{201C}I do not need to chase what is meant for me\u{201D}",
        "\u{201C}My walls have protected me. I no longer need them today\u{201D}",
        "\u{201C}I am building my inner home. I am becoming my own safety\u{201D}",
        "\u{201C}Staying is braver than leaving\u{201D}",
        "\u{201C}I am not too much. The right person will not be overwhelmed by me\u{201D}",
        "\u{201C}Being loved does not mean I will be left\u{201D}",
        "\u{201C}I can let love in without losing myself\u{201D}"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("🌹", bg: Color.blush.opacity(0.13),
                          label: "Daily Anchors", title: "Words That Hold You")

            SectionCard(accent: .blush) {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Tap any to copy")
                        .font(.system(size: 12))
                        .foregroundColor(.muted)
                        .padding(.bottom, 13)

                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 9) {
                        ForEach(Array(affirmations.enumerated()), id: \.offset) { i, text in
                            AffirmationTag(text: text, copied: copiedIndex == i) {
                                let plain = text
                                    .replacingOccurrences(of: "\u{201C}", with: "")
                                    .replacingOccurrences(of: "\u{201D}", with: "")
                                UIPasteboard.general.string = plain
                                copiedIndex = i
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                    copiedIndex = nil
                                }
                            }
                        }
                    }
                    .padding(.bottom, 18)

                    GoldDivider().padding(.bottom, 18)

                    PromptField(
                        question: "Write your own affirmation today:",
                        hint: nil,
                        text: $store.currentEntry.customAffirmation,
                        placeholder: "Today I affirm…",
                        short: true,
                        disabled: store.isReadOnly
                    )
                }
            }
        }
    }
}

private struct AffirmationTag: View {
    let text: String
    let copied: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            Text(copied ? "✓ Copied" : text)
                .font(AppFont.cormorant(size: 13, italic: true))
                .foregroundColor(copied ? .sage : .charcoal)
                .multilineTextAlignment(.leading)
                .lineSpacing(3)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 13).padding(.vertical, 10)
                .background(Color.warm)
                .clipShape(RoundedRectangle(cornerRadius: 9))
                .overlay(
                    RoundedRectangle(cornerRadius: 9)
                        .stroke(copied ? Color.sage : Color.border)
                )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.2), value: copied)
    }
}
