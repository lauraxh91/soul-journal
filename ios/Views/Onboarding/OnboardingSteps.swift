import SwiftUI

// MARK: - Step 1: Name

struct NameStep: View {
    @Binding var name: String
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            StepLabel(current: 1, total: 5)

            VStack(alignment: .leading, spacing: 12) {
                Text("What is\nyour name?")
                    .font(AppFont.cormorant(size: 40, italic: true))
                    .foregroundColor(.ink)
                    .lineSpacing(4)

                Text("This journal is written just for you.")
                    .font(AppFont.crimson(size: 15))
                    .foregroundColor(.muted)
            }

            VStack(alignment: .leading, spacing: 8) {
                TextField("", text: $name, prompt: Text("Your name\u{2026}")
                    .foregroundColor(Color(.placeholderText))
                    .italic()
                )
                .font(AppFont.cormorant(size: 26))
                .foregroundColor(.ink)
                .focused($focused)
                .submitLabel(.continue)

                Rectangle()
                    .fill(focused ? Color.gold : Color.gold.opacity(0.3))
                    .frame(height: 1.5)
                    .animation(.easeInOut(duration: 0.2), value: focused)
            }
            .onAppear { focused = true }
        }
    }
}

// MARK: - Step 2: Heart Theme

struct HeartThemeStep: View {
    @Binding var heartTheme: String
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            StepLabel(current: 2, total: 5)

            VStack(alignment: .leading, spacing: 12) {
                Text("What is taking up the most space in your heart right now?")
                    .font(AppFont.cormorant(size: 34, italic: true))
                    .foregroundColor(.ink)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                Text("A relationship, a fear, a chapter you\u{2019}re trying to move through\u{2026}")
                    .font(AppFont.crimson(size: 14))
                    .foregroundColor(.muted)
                    .italic()
            }

            ZStack(alignment: .topLeading) {
                if heartTheme.isEmpty {
                    Text("Write freely\u{2026}")
                        .font(AppFont.crimson(size: 16))
                        .foregroundColor(Color(.placeholderText))
                        .italic()
                        .padding(.top, 8).padding(.leading, 4)
                        .allowsHitTesting(false)
                }
                TextEditor(text: $heartTheme)
                    .font(AppFont.crimson(size: 16))
                    .foregroundColor(.ink)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: 110)
                    .focused($focused)
            }
            .padding(14)
            .background(Color.parchment)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(focused ? Color.gold : Color.border)
                    .animation(.easeInOut(duration: 0.2), value: focused)
            )
            .onAppear { focused = true }
        }
    }
}

// MARK: - Step 3: Inner Critic

struct InnerCriticStep: View {
    @Binding var innerCritic: String
    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 28) {
            StepLabel(current: 3, total: 5)

            VStack(alignment: .leading, spacing: 12) {
                Text("What does your inner critic most often say to you?")
                    .font(AppFont.cormorant(size: 34, italic: true))
                    .foregroundColor(.ink)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                Text("The voice that shows up when you\u{2019}re scared, vulnerable, or hoping for love\u{2026}")
                    .font(AppFont.crimson(size: 14))
                    .foregroundColor(.muted)
                    .italic()
            }

            VStack(alignment: .leading, spacing: 8) {
                TextField("", text: $innerCritic, prompt: Text("\u{201C}You\u{2019}re too much\u{201D} or \u{201C}You\u{2019}ll be left\u{201D}\u{2026}")
                    .foregroundColor(Color(.placeholderText))
                    .italic()
                )
                .font(AppFont.cormorant(size: 22, italic: true))
                .foregroundColor(.ink)
                .focused($focused)
                .submitLabel(.continue)

                Rectangle()
                    .fill(focused ? Color.gold : Color.gold.opacity(0.3))
                    .frame(height: 1.5)
                    .animation(.easeInOut(duration: 0.2), value: focused)
            }
            .onAppear { focused = true }

            Text("There are no wrong answers. Name it honestly \u{2014} that\u{2019}s the first step to not being ruled by it.")
                .font(AppFont.crimson(size: 13))
                .foregroundColor(.dusk)
                .italic()
        }
    }
}

// MARK: - Step 4: Attachment Style

struct AttachmentStep: View {
    @Binding var selected: String

    private let options: [(title: String, subtitle: String, icon: String)] = [
        ("Chase",    "I seek reassurance until I feel certain again",   "🔍"),
        ("Withdraw", "I go quiet and wait for them to come to me",      "🐚"),
        ("Shrink",   "I make myself smaller to keep the peace",         "🍃"),
        ("Push",     "I test or distance before they can leave first",  "🌊")
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            StepLabel(current: 4, total: 5)

            Text("When something scares you in a close relationship, you tend to\u{2026}")
                .font(AppFont.cormorant(size: 32, italic: true))
                .foregroundColor(.ink)
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)

            VStack(spacing: 10) {
                ForEach(options, id: \.title) { opt in
                    let isOn = selected == opt.title
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            selected = opt.title
                        }
                    } label: {
                        HStack(spacing: 14) {
                            Text(opt.icon)
                                .font(.system(size: 20))

                            VStack(alignment: .leading, spacing: 2) {
                                Text(opt.title)
                                    .font(AppFont.cormorant(size: 17))
                                    .foregroundColor(isOn ? .white : .ink)
                                Text(opt.subtitle)
                                    .font(AppFont.crimson(size: 13))
                                    .foregroundColor(isOn ? .white.opacity(0.85) : .muted)
                            }

                            Spacer()

                            if isOn {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                        .padding(.horizontal, 16).padding(.vertical, 14)
                        .background(isOn ? Color.gold : Color.parchment)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(isOn ? Color.gold : Color.border)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

// MARK: - Step 5: Desires

struct DesiresStep: View {
    @Binding var selected: Set<String>

    private let options = [
        "Safe", "Worthy", "Seen", "Loved", "Free",
        "Grounded", "Peaceful", "Brave", "Open", "Present"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            StepLabel(current: 5, total: 5)

            VStack(alignment: .leading, spacing: 10) {
                Text("What do you most want to feel more of?")
                    .font(AppFont.cormorant(size: 34, italic: true))
                    .foregroundColor(.ink)
                    .lineSpacing(4)
                    .fixedSize(horizontal: false, vertical: true)

                Text("Choose as many as feel true right now.")
                    .font(AppFont.crimson(size: 14))
                    .foregroundColor(.muted)
                    .italic()
            }

            FlowLayout(spacing: 10) {
                ForEach(options, id: \.self) { opt in
                    let isOn = selected.contains(opt)
                    Button {
                        withAnimation(.easeInOut(duration: 0.18)) {
                            if isOn { selected.remove(opt) } else { selected.insert(opt) }
                        }
                    } label: {
                        Text(opt)
                            .font(AppFont.cormorant(size: 16))
                            .foregroundColor(isOn ? .white : .ink)
                            .padding(.horizontal, 18).padding(.vertical, 10)
                            .background(isOn ? Color.gold : Color.parchment)
                            .clipShape(RoundedRectangle(cornerRadius: 100))
                            .overlay(
                                RoundedRectangle(cornerRadius: 100)
                                    .stroke(isOn ? Color.gold : Color.border)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}
