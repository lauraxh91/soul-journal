import SwiftUI

struct ReflectionArea: View {
    @Binding var reflection: String
    let loading: Bool
    let disabled: Bool
    let action: () async -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Button {
                Task { await action() }
            } label: {
                Text("Get a reflection ✦")
                    .font(AppFont.crimson(size: 11))
                    .kerning(2).textCase(.uppercase)
                    .foregroundColor(loading || disabled ? .muted : .gold)
                    .padding(.horizontal, 18).padding(.vertical, 7)
                    .overlay(RoundedRectangle(cornerRadius: 100)
                        .stroke(loading || disabled ? Color.muted : Color.gold))
            }
            .disabled(loading || disabled)

            if loading {
                PulsingText("Reflecting…")
            } else if !reflection.isEmpty {
                Text(reflection)
                    .font(AppFont.cormorant(size: 16, italic: true))
                    .foregroundColor(.ink)
                    .lineSpacing(5)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(14)
                    .background(
                        LinearGradient(
                            colors: [Color.gold.opacity(0.06), Color.dusk.opacity(0.06)],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.border))
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(.top, 10)
        .animation(.easeInOut(duration: 0.25), value: loading)
        .animation(.easeInOut(duration: 0.25), value: reflection.isEmpty)
    }
}
