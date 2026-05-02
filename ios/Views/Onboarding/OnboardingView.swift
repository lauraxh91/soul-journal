import SwiftUI

struct OnboardingView: View {
    @EnvironmentObject var profileStore: ProfileStore
    @FocusState private var focused: Bool

    // Step state
    @State private var step = 0
    @State private var direction: SlideDirection = .forward

    // Answers
    @State private var name = ""
    @State private var heartTheme = ""
    @State private var innerCritic = ""
    @State private var attachmentStyle = ""
    @State private var desires: Set<String> = []

    enum SlideDirection { case forward, backward }

    private let totalSteps = 5

    var body: some View {
        ZStack {
            Color.warm.ignoresSafeArea()

            VStack(spacing: 0) {
                // Top: back + progress
                topBar
                    .padding(.top, 56)
                    .padding(.horizontal, 28)

                Spacer(minLength: 0)

                // Question content
                ZStack {
                    stepView
                        .padding(.horizontal, 28)
                        .transition(transition)
                        .id(step)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)

                Spacer(minLength: 0)

                // Continue button
                continueButton
                    .padding(.horizontal, 28)
                    .padding(.bottom, 48)
            }
        }
        .animation(.easeInOut(duration: 0.32), value: step)
    }

    // MARK: - Top bar

    private var topBar: some View {
        HStack(spacing: 0) {
            if step > 0 {
                Button {
                    direction = .backward
                    step -= 1
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 16))
                        .foregroundColor(.muted)
                }
                .transition(.opacity)
            } else {
                Color.clear.frame(width: 20)
            }

            Spacer()

            // Progress dots
            HStack(spacing: 7) {
                ForEach(0..<totalSteps, id: \.self) { i in
                    Capsule()
                        .fill(i == step ? Color.gold : Color.gold.opacity(0.22))
                        .frame(width: i == step ? 20 : 7, height: 7)
                        .animation(.spring(response: 0.35, dampingFraction: 0.7), value: step)
                }
            }

            Spacer()
            Color.clear.frame(width: 20)
        }
    }

    // MARK: - Steps

    @ViewBuilder
    private var stepView: some View {
        switch step {
        case 0: NameStep(name: $name)
        case 1: HeartThemeStep(heartTheme: $heartTheme)
        case 2: InnerCriticStep(innerCritic: $innerCritic)
        case 3: AttachmentStep(selected: $attachmentStyle)
        case 4: DesiresStep(selected: $desires)
        default: EmptyView()
        }
    }

    private var transition: AnyTransition {
        let insert: Edge = direction == .forward ? .trailing : .leading
        let remove: Edge = direction == .forward ? .leading : .trailing
        return .asymmetric(
            insertion: .move(edge: insert).combined(with: .opacity),
            removal: .move(edge: remove).combined(with: .opacity)
        )
    }

    // MARK: - Continue

    private var continueButton: some View {
        Button {
            if step < totalSteps - 1 {
                direction = .forward
                withAnimation { step += 1 }
            } else {
                saveAndFinish()
            }
        } label: {
            HStack(spacing: 10) {
                Text(step == totalSteps - 1 ? "Begin my journal" : "Continue")
                    .font(AppFont.crimson(size: 12))
                    .kerning(2.5).textCase(.uppercase)
                Image(systemName: step == totalSteps - 1 ? "sparkles" : "arrow.right")
                    .font(.system(size: 12, weight: .medium))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(canContinue ? Color.gold : Color.muted)
            .clipShape(RoundedRectangle(cornerRadius: 100))
            .shadow(color: canContinue ? Color.gold.opacity(0.3) : .clear, radius: 12, y: 4)
        }
        .disabled(!canContinue)
        .animation(.easeInOut(duration: 0.2), value: canContinue)
    }

    private var canContinue: Bool {
        switch step {
        case 0: return !name.trimmingCharacters(in: .whitespaces).isEmpty
        case 1: return !heartTheme.trimmingCharacters(in: .whitespaces).isEmpty
        case 2: return !innerCritic.trimmingCharacters(in: .whitespaces).isEmpty
        case 3: return !attachmentStyle.isEmpty
        case 4: return !desires.isEmpty
        default: return false
        }
    }

    private func saveAndFinish() {
        var p = UserProfile()
        p.name = name.trimmingCharacters(in: .whitespaces)
        p.heartTheme = heartTheme.trimmingCharacters(in: .whitespaces)
        p.innerCritic = innerCritic.trimmingCharacters(in: .whitespaces)
        p.attachmentStyle = attachmentStyle
        p.desires = Array(desires).sorted()
        profileStore.profile = p
    }
}

// MARK: - Step label helper

struct StepLabel: View {
    let current: Int
    let total: Int

    var body: some View {
        Text("Question \(current) of \(total)")
            .font(.system(size: 10, weight: .medium))
            .kerning(2.5).textCase(.uppercase)
            .foregroundColor(.gold.opacity(0.7))
    }
}
