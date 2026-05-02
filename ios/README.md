# Soul Journal — iOS App

A SwiftUI iOS journal app with AI-powered reflections via the Claude API.

## Requirements

- Xcode 15+
- iOS 16+ deployment target
- An Anthropic API key (get one at console.anthropic.com)

## Xcode Project Setup

1. Open Xcode → **File → New → Project**
2. Choose **iOS → App**, click Next
3. Set:
   - Product Name: `SoulJournal`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Minimum Deployments: **iOS 16.0**
4. Save the project somewhere on your machine
5. Delete the auto-generated `ContentView.swift`
6. Drag **all files from this folder** into your Xcode project (check "Copy items if needed")
   - Make sure all `.swift` files are added to the `SoulJournal` target
7. Build and run on a simulator or device

## Optional: Custom Fonts

The app uses **Cormorant Garamond** and **Crimson Pro** (both free on Google Fonts).
Without them SwiftUI falls back to a system serif — the app still looks great.

To add them:
1. Download `.ttf` files from fonts.google.com
2. Drag them into the Xcode project (add to target)
3. Open `Info.plist` → add `Fonts provided by application` array with each filename

## Using the App

- Tap the **⚙️** gear icon → enter your Anthropic API key
- The AI guidance card at the top, plus "Get a reflection" buttons, all call Claude
- If no key is set, the daily insight falls back to a curated offline message
- Entries auto-save when you tap **Save Today's Entry** and are stored on-device

## File Structure

```
SoulJournalApp/
├── SoulJournalApp.swift          # App entry point
├── Theme.swift                   # Colors, fonts, button styles
├── Models/
│   └── JournalEntry.swift        # Codable data model
├── Stores/
│   └── JournalStore.swift        # ObservableObject — persistence + state
├── Services/
│   └── ClaudeService.swift       # Claude API calls
└── Views/
    ├── ContentView.swift          # Root navigation
    ├── HomeView.swift             # Main scrollable journal
    ├── HistoryView.swift          # Past entries sheet
    ├── SettingsView.swift         # API key input
    ├── Components/
    │   ├── FlowLayout.swift       # Wrapping layout (iOS 16+)
    │   ├── SectionCard.swift      # Card + SectionHeader + GoldDivider
    │   ├── PromptField.swift      # Question + TextEditor with placeholder
    │   ├── ReflectionArea.swift   # "Get a reflection" button + response
    │   ├── InsightCard.swift      # Top AI insight card
    │   ├── MoodRow.swift          # Mood pill selector
    │   └── SaveButton.swift       # Save button + status
    └── Sections/
        ├── MorningSection.swift
        ├── BreathingSection.swift
        ├── AffirmationsSection.swift
        ├── EveningSection.swift
        ├── MeterSection.swift
        └── WeeklySection.swift
```
