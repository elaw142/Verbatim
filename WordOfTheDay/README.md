# Word of the Day iOS App

A beautiful iOS app that displays a word of the day with definitions and examples, featuring lock screen and home screen widgets.

## Features

- 📱 **Main App**: Browse today's word with definition, pronunciation, and example usage
- 🔒 **Lock Screen Widget**: Quick view of the word on your lock screen (iOS 16+)
- 🏠 **Home Screen Widget**: Medium and small widget sizes for your home screen
- 🎨 **Beautiful UI**: Gradient backgrounds and smooth animations
- 🔄 **Auto-refresh**: Automatically updates with a new word every day
- 📊 **Shared Data**: App and widget share data via App Groups

## Project Structure

```
WordOfTheDay/
├── WordOfTheDay/              # Main App Target
│   ├── Models/
│   │   └── AppState.swift     # View model for app state
│   ├── Views/
│   │   └── ContentView.swift  # Main app UI
│   └── WordOfTheDayApp.swift  # App entry point
│
├── WordOfTheDayWidget/        # Widget Extension Target
│   └── WordOfTheDayWidget.swift
│
├── Shared/                    # Shared Framework
│   ├── Word.swift             # Data models
│   └── WordService.swift      # Networking & data management
│
└── README.md
```

## Requirements

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/WordOfTheDay.git
   cd WordOfTheDay
   ```

2. **Set up API Key (Optional)**

   - Get a free API key from [Merriam-Webster Developer](https://www.dictionaryapi.com/)
   - Copy `Secrets.plist.example` to `Secrets.plist`
   - Open `Secrets.plist` and replace `YOUR_API_KEY_HERE` with your actual key
   - **Note**: `Secrets.plist` is gitignored and won't be committed to the repository

3. **Open in Xcode**

   ```bash
   open WordOfTheDay.xcodeproj
   ```

4. **Build and Run**

   - Select the "WordOfTheDay" scheme
   - Select your target device or simulator (iOS 16.0 or later)
   - Press ⌘R to build and run

   **Without API Key**: The app will work with demo data if `Secrets.plist` is not configured

## Adding the Widget

### Lock Screen Widget (iOS 16+)

1. Long-press your lock screen
2. Tap "Customize"
3. Tap the "+" button
4. Search for "Word of the Day"
5. Select and add the widget

### Home Screen Widget

1. Long-press your home screen
2. Tap the "+" button in the top-left corner
3. Search for "Word of the Day"
4. Select the medium or small widget size
5. Add to your home screen

## Architecture

### Models

- **Word**: Data structure representing a word with definition, pronunciation, example, and part of speech

### Services

- **WordService**: Singleton service that handles:
  - Fetching words from the API
  - Caching using UserDefaults with App Groups
  - Ensuring one word per day across app and widget

### Views

- **ContentView**: Main app interface with word display
- **WordOfTheDayWidgetLockScreenView**: Lock screen widget UI
- **WordOfTheDayWidgetHomeView**: Home screen widget UI

## Data Source

Currently uses demo data with a rotating set of interesting words. To integrate with Merriam-Webster API:

1. Visit [Merriam-Webster Developer](https://www.dictionaryapi.com/)
2. Get an API key
3. Update `WordService.swift`:
   ```swift
   private let merriam_webster_api_key = "YOUR_API_KEY"
   ```
4. Implement the `fetchWordFromAPI()` method to call the actual API

### Alternative Data Sources

- **Merriam-Webster API**: Most comprehensive, requires API key
- **Oxford Dictionary API**: Professional quality, requires authentication
- **Random Word API**: Free, limited features
- **Dictionary.com API**: Good coverage, free tier available

## UserDefaults Setup

The app uses App Groups to share data between the main app and widget:

**In Xcode:**

1. Main Target → Signing & Capabilities
2. Widget Target → Signing & Capabilities
3. Add "App Groups" to both targets
4. Set the same identifier: `group.com.wordoftheday.app`

This is already configured in the code with:

```swift
UserDefaults(suiteName: "group.com.wordoftheday.app")
```

## Widget Timeline

The widget timeline is configured to:

- Refresh at midnight daily (since the word changes daily)
- Retry every hour if there's an error
- Use cached data for quick updates

## Customization

### Change App Colors

Edit the gradient colors in:

- [ContentView.swift](WordOfTheDay/Views/ContentView.swift) - Line 13
- [WordOfTheDayWidget.swift](WordOfTheDayWidget/WordOfTheDayWidget.swift) - Line 81

### Add More Demo Words

Update the `demoWords` array in [WordService.swift](Shared/WordService.swift)

### Change the Word Selection Logic

Modify the logic in `generateDemoWord()` to use date-based or random selection

## Troubleshooting

### Widget Not Showing

1. Ensure both targets have the same App Group identifier
2. Run the main app first so data is synced
3. Restart the device or simulator

### Widget Not Updating

1. Check that the timeline refresh time is set correctly
2. Ensure UserDefaults writes are successful
3. Check Xcode console for errors

### API Integration Issues

1. Verify your Merriam-Webster API key is correct
2. Check network connectivity
3. Ensure the API response format matches the `MerriamWebsterEntry` model

## Future Enhancements

- [ ] Merriam-Webster API integration
- [ ] Word history/favorites
- [ ] Share word via social media
- [ ] Notifications for new words
- [ ] Multiple widget sizes
- [ ] Dark mode optimization
- [ ] Haptic feedback
- [ ] Local notifications for reminders
- [ ] Search similar words
- [ ] Pronunciation audio playback

## License

This project is open source and available under the MIT License.

## Support

For issues or suggestions, please create an issue in the repository.
