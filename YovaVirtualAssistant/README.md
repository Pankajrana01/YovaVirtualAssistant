# YOVA Assistant – Complete SwiftUI Demo

This build expands the original screenshot-inspired dashboard into a functional multi-screen app.

## Included
- Home dashboard with the same warm mocha / cream / peach / amber visual language
- Floating animated tab bar
- Functional animated assistant orb
- Local assistant chat with smart demo replies
- Simulated microphone interaction
- Add / complete / delete tasks
- Add / delete notes
- Add / delete planner events
- Persistent local storage using UserDefaults + Codable
- Editable profile name
- Haptic / compact-mode setting toggles
- Entrance animations, gradients, shadows and modern glass controls

## Setup
1. Create a new iOS App in Xcode using SwiftUI.
2. Recommended deployment target: iOS 17+.
3. Remove the default `ContentView.swift` and default `App` file.
4. Drag all Swift files from this folder into the Xcode project and ensure your app target is checked.
5. Build and run.

## Main files
- `YovaAssistantApp.swift`
- `RootView.swift`
- `HomeView.swift`
- `AssistantChatView.swift`
- `PlannerView.swift`
- `ProfileView.swift`
- `NewNoteSheet.swift`
- `AppState.swift`
- `Models.swift`
- `ReusableViews.swift`
- `AssistantTheme.swift`

## AI integration later
Replace the local reply logic in `AppState.sendMessage(_:)` with your network/API layer. The chat UI does not need to change.
