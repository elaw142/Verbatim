# Word of the Day App - Complete Setup Guide

## Quick Start

This iOS app requires Xcode to build and run. Follow these steps to get started:

### Prerequisites

- macOS with Xcode 15.0 or later
- iOS 16.0+ device or simulator
- Apple Developer Account (for device testing)

### Building the App

1. **Create the Xcode Project**

   - Open Xcode
   - File → New → Project
   - iOS → App template
   - Name: `WordOfTheDay`
   - Language: Swift
   - Interface: SwiftUI

2. **Copy the Source Files**

   - Replace `WordOfTheDayApp.swift` with the provided version
   - Replace `ContentView.swift` with the provided version
   - Add new files:
     - `Models/AppState.swift`
     - `Services/WordService.swift`
     - `Views/Extensions.swift`
     - `Shared/Word.swift`

3. **Add Widget Extension Target**

   - File → New → Target
   - Select "Widget Extension"
   - Name: `WordOfTheDayWidget`
   - Copy widget code to the generated file

4. **Configure App Groups**

   - Main target: Signing & Capabilities → +Capability → App Groups
   - Widget target: Signing & Capabilities → +Capability → App Groups
   - Both should use: `group.com.wordoftheday.app`

5. **Build and Run**
   - Select iPhone simulator (iOS 16+)
   - Product → Run (⌘R)

## Features

### Main App

- 📖 **Word Display**: Shows the word of the day with pronunciation
- 📝 **Definition**: Clear, concise definition
- 💬 **Example**: Sentence showing how the word is used
- 🔄 **Refresh**: Manually refresh (next new word appears tomorrow)
- 🎨 **Beautiful UI**: Gradient background with smooth animations

### Widgets

#### Lock Screen Widget (iOS 16+)

- Small widget showing word and definition
- Updates daily at midnight
- Appears on lock screen

#### Home Screen Widgets

- **Small**: Word title and abbreviated definition
- **Medium**: Full word, definition, and example
- Updates daily at midnight

## Data Source Options

### Current Implementation (Demo)

The app currently uses rotating demo words. Each day, a different word from the built-in list is shown.

### Merriam-Webster API (Recommended)

Most comprehensive English dictionary with daily word of the day API.

**Steps:**

1. Go to https://www.dictionaryapi.com/
2. Register for a free API key
3. In `Shared/WordService.swift`, update:
   ```swift
   private let merriam_webster_api_key = "YOUR_API_KEY"
   ```
4. Implement the API call in `fetchWordFromAPI()`

**Example API Integration:**

```swift
private func fetchWordFromAPI() async throws -> Word {
    let urlString = "https://www.dictionaryapi.com/api/v3/references/collegiate/json/word?key=\(merriam_webster_api_key)"
    guard let url = URL(string: urlString) else { throw URLError(.badURL) }

    let (data, _) = try await URLSession.shared.data(from: url)
    let entries = try JSONDecoder().decode([MerriamWebsterEntry].self, from: data)

    // Parse and return Word object
    return parseEntryToWord(entries[0])
}
```

### Alternative Data Sources

- **Oxford Dictionary API**: Academic quality
- **Random Word API**: Free, simple format
- **WordsAPI**: Extensive word data
- **Free Dictionary API**: No authentication required

## File Structure Explained

```
WordOfTheDay/
├── Models/
│   └── AppState.swift          # ObservableObject for view state management
├── Views/
│   ├── ContentView.swift       # Main app UI with word display
│   └── Extensions.swift        # Helper extensions
├── Services/
│   └── WordService.swift       # Networking, caching, and data management
└── WordOfTheDayApp.swift       # App entry point and scene configuration

WordOfTheDayWidget/
└── WordOfTheDayWidget.swift    # Widget provider and UI views

Shared/
├── Word.swift                  # Data models (Word, MerriamWebsterEntry)
└── WordService.swift           # Shared service for data access
```

## Key Classes

### Word

Data model representing a word with:

- `word`: The word itself
- `partOfSpeech`: noun, verb, adjective, etc.
- `definition`: What the word means
- `example`: Sentence using the word
- `pronunciation`: Phonetic spelling

### WordService

Singleton service handling:

- Fetching words from API or demo data
- Caching via UserDefaults with App Groups
- Ensuring one word per day
- Syncing between app and widget

### AppState

ObservableObject managing:

- `currentWord`: The displayed word
- `isLoading`: Loading state
- `errorMessage`: Error display
- `loadTodayWord()`: Fetch and update word

## Customization

### Change Colors

Edit the gradient in [ContentView.swift](WordOfTheDay/Views/ContentView.swift):

```swift
LinearGradient(
    gradient: Gradient(colors: [
        Color(red: 0.1, green: 0.4, blue: 0.8),
        Color(red: 0.3, green: 0.6, blue: 0.9)
    ]),
    ...
)
```

### Add More Words

Update `demoWords` array in [WordService.swift](Shared/WordService.swift):

```swift
let demoWords = [
    Word(word: "YourWord", ...),
    // Add more words here
]
```

### Change Update Frequency

In `WordOfTheDayWidget.swift`, modify the timeline:

```swift
let updateTime = calendar.startOfDay(for: Date().addingTimeInterval(86400))
```

## Troubleshooting

### Widget Not Appearing

1. Ensure App Groups are configured identically in both targets
2. Run the main app first to initialize data
3. Restart the simulator or device

### Build Errors

1. Verify iOS deployment target is 16.0 or higher
2. Check that all files are added to the correct targets
3. Clean build folder: Cmd+Shift+K

### Widget Not Updating

1. Check that UserDefaults writes are successful
2. Verify timeline refresh time is set correctly
3. Look at device console for errors

### App Crashes on Launch

1. Verify all imports are correct
2. Check that @main attribute is on WordOfTheDayApp
3. Ensure no circular dependencies between modules

## Testing

### Test on Simulator

- iOS 16+ simulator
- Select device in Product → Destination
- Run with Cmd+R

### Test Widget on Lock Screen

1. Unlock simulator and open home screen
2. Long-press lock screen
3. Tap "Customize"
4. Tap "+" at bottom
5. Search "Word of the Day"
6. Tap to add

### Test Widget on Home Screen

1. Long-press home screen
2. Tap "+" in top-left corner
3. Search "Word of the Day"
4. Select size (Small/Medium)
5. Tap "Add Widget"

## Next Steps

- [ ] Integrate Merriam-Webster API
- [ ] Add word history/favorites feature
- [ ] Implement share functionality
- [ ] Add audio pronunciation
- [ ] Create app icon and widget preview
- [ ] Set up push notifications
- [ ] Optimize for iPad
- [ ] Add dark mode
- [ ] Implement word statistics

## Support & Resources

- [Apple SwiftUI Documentation](https://developer.apple.com/xcode/swiftui/)
- [WidgetKit Documentation](https://developer.apple.com/documentation/widgetkit)
- [Merriam-Webster Dictionary API](https://www.dictionaryapi.com/)
- [App Groups](https://developer.apple.com/documentation/foundation/userdefaults)

## License

MIT License - Feel free to modify and distribute
