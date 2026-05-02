import SwiftUI

struct MoodRow: View {
    @EnvironmentObject var store: JournalStore

    private let moods = [
        "🌱 Growing", "🌊 Emotional", "☀️ Radiant",
        "🌫️ Foggy",  "🔥 Fierce",   "🕊️ At Peace"
    ]

    var body: some View {
        FlowLayout(spacing: 8) {
            ForEach(moods, id: \.self) { mood in
                let on = store.currentEntry.moods.contains(mood)
                Button {
                    guard !store.isReadOnly else { return }
                    if on {
                        store.currentEntry.moods.removeAll { $0 == mood }
                    } else {
                        store.currentEntry.moods.append(mood)
                    }
                } label: {
                    Text(mood)
                        .font(AppFont.crimson(size: 11))
                        .kerning(1.5)
                        .padding(.horizontal, 16).padding(.vertical, 7)
                        .background(on ? Color.gold : Color.clear)
                        .foregroundColor(on ? .white : .ink)
                        .clipShape(RoundedRectangle(cornerRadius: 100))
                        .overlay(RoundedRectangle(cornerRadius: 100).stroke(Color.gold))
                }
                .buttonStyle(.plain)
                .disabled(store.isReadOnly)
                .animation(.easeInOut(duration: 0.18), value: on)
            }
        }
    }
}
