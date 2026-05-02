import SwiftUI

struct InsightCard: View {
    let text: String
    let loading: Bool

    var body: some View {
        VStack(spacing: 0) {
            LinearGradient(
                colors: [.clear, Color.gold, .clear],
                startPoint: .leading, endPoint: .trailing
            )
            .frame(height: 2)

            VStack(alignment: .leading, spacing: 10) {
                Text("✦ Your Guidance for Today")
                    .font(.system(size: 9, weight: .medium))
                    .kerning(3.5).textCase(.uppercase)
                    .foregroundColor(.gold)

                if loading {
                    PulsingText("Gently reflecting on where you are today…")
                } else {
                    Text(text)
                        .font(AppFont.cormorant(size: 18, italic: true))
                        .foregroundColor(.ink)
                        .lineSpacing(6)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 26).padding(.vertical, 24)
        }
        .background(
            LinearGradient(
                colors: [Color.gold.opacity(0.07), Color.dusk.opacity(0.07)],
                startPoint: .topLeading, endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.border))
    }
}

struct PulsingText: View {
    let text: String
    @State private var opacity: Double = 0.4

    init(_ text: String) { self.text = text }

    var body: some View {
        Text(text)
            .font(AppFont.cormorant(size: 16, italic: true))
            .foregroundColor(.muted)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                    opacity = 1
                }
            }
    }
}
