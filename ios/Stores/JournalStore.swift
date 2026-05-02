import Foundation
import Combine

enum SaveStatus: Equatable { case idle, saved }

class JournalStore: ObservableObject {
    @Published var entries: [String: JournalEntry] = [:]
    @Published var viewingDate: String
    @Published var currentEntry: JournalEntry
    @Published var saveStatus: SaveStatus = .idle

    private let storageKey = "soul_journal_v1"

    init() {
        let today = JournalEntry.todayKey()
        viewingDate = today
        currentEntry = JournalEntry(id: today)
        load()
        if let saved = entries[today] {
            currentEntry = saved
        }
    }

    var isReadOnly: Bool { viewingDate != JournalEntry.todayKey() }

    var sortedDates: [String] { entries.keys.sorted(by: >) }

    func save() {
        guard !isReadOnly else { return }
        currentEntry.savedAt = Date()
        entries[viewingDate] = currentEntry
        persist()
        saveStatus = .saved
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { [weak self] in
            self?.saveStatus = .idle
        }
    }

    func loadEntry(_ date: String) {
        viewingDate = date
        currentEntry = entries[date] ?? JournalEntry(id: date)
    }

    func goToday() {
        loadEntry(JournalEntry.todayKey())
    }

    private func persist() {
        guard let data = try? JSONEncoder().encode(entries) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let decoded = try? JSONDecoder().decode([String: JournalEntry].self, from: data)
        else { return }
        entries = decoded
    }
}
