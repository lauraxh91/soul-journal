import SwiftUI

struct PromptField: View {
    enum HintStyle { case normal, ai }

    let question: String
    let hint: String?
    var hintStyle: HintStyle = .normal
    @Binding var text: String
    let placeholder: String
    var short: Bool = false
    var disabled: Bool = false

    private var minH: CGFloat { short ? 62 : 80 }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(question)
                .font(AppFont.cormorant(size: 17, italic: true))
                .foregroundColor(.ink)
                .fixedSize(horizontal: false, vertical: true)

            if let hint {
                Text(hint)
                    .font(hintStyle == .ai
                          ? AppFont.cormorant(size: 11, italic: true)
                          : .system(size: 11))
                    .foregroundColor(hintStyle == .ai ? .dusk : .muted)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.bottom, 5)
            }

            ZStack(alignment: .topLeading) {
                // Mimic auto-height by measuring text
                Text(text.isEmpty ? " " : text)
                    .font(AppFont.crimson(size: 14))
                    .foregroundColor(.clear)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 5)
                    .padding(.vertical, 8)

                if text.isEmpty {
                    Text(placeholder)
                        .font(AppFont.crimson(size: 14))
                        .foregroundColor(Color(.placeholderText))
                        .italic()
                        .padding(.top, 8)
                        .padding(.leading, 5)
                        .allowsHitTesting(false)
                }

                TextEditor(text: $text)
                    .font(AppFont.crimson(size: 14))
                    .foregroundColor(.ink)
                    .scrollContentBackground(.hidden)
                    .frame(minHeight: minH)
                    .disabled(disabled)
            }
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(Color.warm)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color.border))
            .opacity(disabled ? 0.72 : 1)
        }
    }
}
