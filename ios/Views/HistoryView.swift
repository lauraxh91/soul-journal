import SwiftUI

struct HistoryView: View {
    @EnvironmentObject var store: JournalStore
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ZStack {
                Color.warm.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 9) {
                        if store.entries.isEmpty {
                            Text("No entries yet \u{2014} write your first one today.")
                                .font(AppFont.cormorant(size: 16, italic: true))
                                .foregroundColor(.muted)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .padding(.top, 50)
                        } else {
                            ForEach(store.sortedDates, id: \.self) { date in
                                HistoryRow(
                                    date: date,
                                    isToday: date == JournalEntry.todayKey()
                                ) {
                                    store.loadEntry(date)
                                    dismiss()
                                }
                            }
                        }
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Past Entries")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                        .foregroundColor(.gold)
                }
            }
        }
    }
}

private struct HistoryRow: View {
    let date: String
    let isToday: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(alignment: .leading, spacing: 4) {
                Text(JournalEntry.displayDate(from: date))
                    .font(AppFont.cormorant(size: 17))
                    .foregroundColor(.ink)
                if isToday {
                    Text("TODAY")
                        .font(.system(size: 9, weight: .medium))
                        .kerning(2)
                        .foregroundColor(.gold)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, 16).padding(.vertical, 13)
            .background(Color.parchment)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.border))
        }
        .buttonStyle(.plain)
    }
}
