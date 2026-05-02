import SwiftUI

struct MeterSection: View {
    @EnvironmentObject var store: JournalStore

    private let labels = [
        "Deeply in fear right now \u{2014} be so gentle with yourself today \u{1F499}",
        "Leaning toward fear \u{2014} notice it, don\u{2019}t judge it",
        "Balanced \u{2014} somewhere in between",
        "Leaning toward love \u{2014} you\u{2019}re doing the work \u{1F33F}",
        "Living from love \u{2014} this is who you truly are \u{2728}"
    ]

    private var label: String {
        let v = store.currentEntry.meterValue
        switch v {
        case ..<20: return labels[0]
        case 20..<40: return labels[1]
        case 40..<60: return labels[2]
        case 60..<80: return labels[3]
        default: return labels[4]
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            SectionHeader("⚖️", bg: Color.gold.opacity(0.13),
                          label: "Daily Calibration", title: "Fear \u{2192} Love Spectrum")

            SectionCard {
                VStack(alignment: .leading, spacing: 0) {
                    Text("Where are you on the spectrum right now?")
                        .font(AppFont.cormorant(size: 15, italic: true))
                        .foregroundColor(.charcoal)
                        .padding(.bottom, 15)

                    HStack {
                        Text("\u{1F630} Fear")
                        Spacer()
                        Text("\u{1F499} Love")
                    }
                    .font(.system(size: 11))
                    .foregroundColor(.muted)
                    .padding(.bottom, 8)

                    Slider(value: $store.currentEntry.meterValue, in: 0...100, step: 1)
                        .tint(.gold)
                        .disabled(store.isReadOnly)

                    Text(label)
                        .font(AppFont.cormorant(size: 15, italic: true))
                        .foregroundColor(.gold)
                        .frame(maxWidth: .infinity, alignment: .center)
                        .multilineTextAlignment(.center)
                        .padding(.top, 9).padding(.bottom, 20)
                        .animation(.easeInOut, value: label)

                    GoldDivider().padding(.bottom, 20)

                    PromptField(
                        question: "What brought me to this place today?",
                        hint: nil,
                        text: $store.currentEntry.meterNote,
                        placeholder: "I am here because\u{2026}",
                        short: true,
                        disabled: store.isReadOnly
                    )
                }
            }
        }
    }
}
