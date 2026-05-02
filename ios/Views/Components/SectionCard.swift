import SwiftUI

// MARK: - Section Card

struct SectionCard<Content: View>: View {
    var accent: Color = .gold
    let content: Content

    init(accent: Color = .gold, @ViewBuilder content: () -> Content) {
        self.accent = accent
        self.content = content()
    }

    var body: some View {
        VStack(spacing: 0) {
            LinearGradient(
                colors: [.clear, accent.opacity(0.45), .clear],
                startPoint: .leading, endPoint: .trailing
            )
            .frame(height: 2)

            content
                .padding(24)
        }
        .background(Color.parchment)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.border))
    }
}

// MARK: - Section Header

struct SectionHeader: View {
    let icon: String
    let iconBg: Color
    let label: String
    let title: String
    let badge: String?

    init(_ icon: String, bg: Color, label: String, title: String, badge: String? = nil) {
        self.icon = icon; self.iconBg = bg
        self.label = label; self.title = title; self.badge = badge
    }

    var body: some View {
        HStack(alignment: .center, spacing: 13) {
            ZStack {
                Circle().fill(iconBg).frame(width: 34, height: 34)
                Text(icon).font(.system(size: 15))
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.system(size: 9, weight: .medium))
                    .kerning(3).textCase(.uppercase)
                    .foregroundColor(.muted)
                Text(title)
                    .font(AppFont.cormorant(size: 19))
                    .foregroundColor(.ink)
            }

            Spacer()

            if let badge {
                Text(badge)
                    .font(.system(size: 9, weight: .medium))
                    .kerning(2).textCase(.uppercase)
                    .foregroundColor(.gold)
                    .padding(.horizontal, 9).padding(.vertical, 3)
                    .overlay(RoundedRectangle(cornerRadius: 100).stroke(Color.gold.opacity(0.28)))
            }
        }
        .padding(.bottom, 16)
    }
}

// MARK: - Gold Divider

struct GoldDivider: View {
    var body: some View {
        LinearGradient(
            colors: [.clear, Color.gold.opacity(0.25), .clear],
            startPoint: .leading, endPoint: .trailing
        )
        .frame(height: 1)
    }
}
