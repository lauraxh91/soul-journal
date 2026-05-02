import SwiftUI

struct BreathingSection: View {
    @EnvironmentObject var store: JournalStore
    @State private var phase: Phase = .idle
    @State private var scale: CGFloat = 1
    @State private var ringText = "Begin"
    @State private var labelText = "Tap to start"
    @State private var breathTask: Task<Void, Never>?

    enum Phase { case idle, inhale, hold, exhale }

    private struct BreathStep {
        let label: String
        let ringNum: String
        let duration: Double
        let phase: Phase
    }

    private let steps: [BreathStep] = [
        .init(label: "Breathe in\u{2026}", ringNum: "4", duration: 4, phase: .inhale),
        .init(label: "Hold\u{2026}",       ringNum: "7", duration: 7, phase: .hold),
        .init(label: "Breathe out\u{2026}", ringNum: "8", duration: 8, phase: .exhale)
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("🫁", bg: Color.sage.opacity(0.13),
                          label: "Nervous System Reset", title: "4 — 7 — 8 Breathing", badge: "5 min")

            SectionCard(accent: .sage) {
                VStack(spacing: 0) {
                    breathRing
                        .padding(.bottom, 13)

                    Text(labelText)
                        .font(AppFont.cormorant(size: 16, italic: true))
                        .foregroundColor(.gold)
                        .frame(minHeight: 24)
                        .animation(.easeInOut(duration: 0.3), value: labelText)

                    Text("Inhale 4 · Hold 7 · Exhale 8")
                        .font(.system(size: 11))
                        .foregroundColor(.muted)
                        .padding(.top, 5)

                    GoldDivider().padding(.vertical, 20)

                    PromptField(
                        question: "How do you feel after breathing?",
                        hint: nil,
                        text: $store.currentEntry.breathNote,
                        placeholder: "My body feels… my mind feels…",
                        short: true,
                        disabled: store.isReadOnly
                    )
                }
                .padding(.vertical, 10)
            }
        }
        .onDisappear { breathTask?.cancel() }
    }

    private var breathRing: some View {
        ZStack {
            Circle()
                .stroke(Color.gold.opacity(0.18), lineWidth: 1)
                .frame(width: 104, height: 104)

            Circle()
                .fill(phase == .idle ? Color.clear : Color.gold.opacity(0.09))
                .frame(width: 84, height: 84)
                .scaleEffect(scale)

            Circle()
                .stroke(Color.gold, lineWidth: 2)
                .frame(width: 84, height: 84)
                .scaleEffect(scale)

            Text(ringText)
                .font(.system(size: 11))
                .kerning(1.5).textCase(.uppercase)
                .foregroundColor(.gold)
        }
        .onTapGesture { toggleBreath() }
    }

    private func toggleBreath() {
        if phase != .idle {
            breathTask?.cancel()
            breathTask = nil
            phase = .idle
            withAnimation(.easeInOut(duration: 0.4)) { scale = 1 }
            ringText = "Begin"
            labelText = "Tap to start"
        } else {
            breathTask = Task { await runCycle() }
        }
    }

    private func runCycle() async {
        while !Task.isCancelled {
            for step in steps {
                guard !Task.isCancelled else { return }
                await MainActor.run {
                    phase = step.phase
                    ringText = step.ringNum
                    labelText = step.label
                    let dur = step.duration
                    switch step.phase {
                    case .inhale:
                        withAnimation(.easeInOut(duration: dur)) { scale = 1.38 }
                    case .exhale:
                        withAnimation(.easeInOut(duration: dur)) { scale = 1 }
                    default: break
                    }
                }
                try? await Task.sleep(nanoseconds: UInt64(step.duration * 1_000_000_000))
            }
        }
    }
}
