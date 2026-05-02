import SwiftUI

struct SaveButton: View {
    @EnvironmentObject var store: JournalStore

    var body: some View {
        VStack(spacing: 11) {
            Button("Save Today's Entry") { store.save() }
                .font(AppFont.crimson(size: 11))
                .kerning(3).textCase(.uppercase)
                .foregroundColor(.white)
                .padding(.horizontal, 44).padding(.vertical, 13)
                .background(Color.gold)
                .clipShape(RoundedRectangle(cornerRadius: 100))
                .shadow(color: Color.gold.opacity(0.30), radius: 16, y: 4)

            Group {
                switch store.saveStatus {
                case .idle:
                    Text("Your entries are saved in this app")
                case .saved:
                    Text("✓ Saved")
                }
            }
            .font(.system(size: 11))
            .foregroundColor(.muted)
            .italic()
            .animation(.easeInOut, value: store.saveStatus)
        }
    }
}
