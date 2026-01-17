# Xcode Build Instructions

This file documents how to properly set up the Xcode project since it needs to be created in Xcode's project structure.

## Steps to Create the Project in Xcode

1. **Create a new project in Xcode**

   - File → New → Project
   - Choose "iOS"
   - Choose "App" template
   - Project name: `WordOfTheDay`
   - Team: Select your team
   - Organization: Your organization
   - Bundle Identifier: `com.yourname.wordoftheday`
   - Language: Swift
   - SwiftUI: Yes
   - Core Data: No

2. **Add a Widget Extension Target**

   - File → New → Target
   - Choose "Widget Extension"
   - Product Name: `WordOfTheDayWidget`
   - Bundle ID suffix: `widget`
   - Include Configuration Intent: No

3. **Create Shared Framework (Optional but recommended)**

   - File → New → Target
   - Choose "Framework"
   - Product Name: `WordOfTheDayShared`
   - Language: Swift

4. **Configure App Groups**

   - Select main target → Signing & Capabilities
   - Click "+ Capability"
   - Add "App Groups"
   - Enter: `group.com.wordoftheday.app`

   - Select widget target → Signing & Capabilities
   - Click "+ Capability"
   - Add "App Groups"
   - Enter: `group.com.wordoftheday.app`

5. **Replace the generated files with the code provided**

   - Copy content from `WordOfTheDay/WordOfTheDayApp.swift`
   - Copy content from `WordOfTheDay/Views/ContentView.swift`
   - Copy content from `WordOfTheDay/Models/AppState.swift`
   - Copy content from `WordOfTheDayWidget/WordOfTheDayWidget.swift`
   - Copy content from `Shared/Word.swift`
   - Copy content from `Shared/WordService.swift`

6. **Build and Run**
   - Select iPhone simulator running iOS 16+
   - Cmd+B to build
   - Cmd+R to run

## Important Configuration Notes

### Minimum Deployment Target

- Main App: iOS 16.0
- Widget Extension: iOS 16.0

### Swift Version

- Swift 5.9 or later

### Capability Requirements

- Both targets need "App Groups" capability
- Use the same App Group identifier: `group.com.wordoftheday.app`

## Testing the Widget

1. Run the main app first so it syncs data
2. Open Widget Gallery (lock screen long-press → Customize)
3. Search for "Word of the Day"
4. Add to lock screen or home screen

## If Building from Command Line

```bash
cd WordOfTheDay
xcodebuild -scheme WordOfTheDay -destination 'generic/platform=iOS' build
```
