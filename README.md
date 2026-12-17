# ☕ YOVA Assistant – Modern SwiftUI Personal Assistant

YOVA Assistant is a modern, AI-ready personal productivity application built entirely with **SwiftUI**.

Designed with a warm mocha, cream, peach, and amber visual language, the app combines an interactive assistant, task management, notes, daily planning, and profile customization into one seamless experience.

This project focuses on creating a functional multi-screen iOS application with smooth animations, reusable components, local persistence, and an architecture ready for future AI integration.

## 📱 App Preview

<!-- Add your project screenshots here -->

<a href="https://postimg.cc/Yhfc2HdQ" target="_blank"><img src="https://i.postimg.cc/Yhfc2HdQ/Simulator-Screenshot-i-Phone-17-Pro-2026-12-17-at-18-11-01.png" alt="Simulator-Screenshot-i-Phone-17-Pro-2026-12-17-at-18-11-01"></a><br><br>
<a href="https://postimg.cc/k2fk8y3r" target="_blank"><img src="https://i.postimg.cc/k2fk8y3r/Simulator-Screenshot-i-Phone-17-Pro-2026-12-17-at-18-11-08.png" alt="Simulator-Screenshot-i-Phone-17-Pro-2026-12-17-at-18-11-08"></a><br><br>
<a href="https://postimg.cc/212Pvxpc" target="_blank"><img src="https://i.postimg.cc/212Pvxpc/Simulator-Screenshot-i-Phone-17-Pro-2026-12-17-at-18-11-14.png" alt="Simulator-Screenshot-i-Phone-17-Pro-2026-12-17-at-18-11-14"></a><br><br>

## ✨ Key Features

### 🏠 Home Dashboard
- Modern productivity dashboard.
- Warm mocha, cream, peach, and amber color palette.
- Floating animated tab bar.
- Functional animated assistant orb.
- Smooth entrance animations and transitions.

### 🤖 AI-Ready Assistant
- Interactive local chat experience.
- Smart demo-based assistant replies.
- Simulated microphone interaction.
- Animated assistant orb.
- Extensible chat architecture designed for future AI API integration.

### ✅ Task Management
- Create new tasks.
- Mark tasks as completed.
- Delete existing tasks.
- Manage daily productivity.

### 📝 Notes Management
- Create and manage personal notes.
- Delete unwanted notes.
- Persistent local data storage.

### 📅 Daily Planner
- Add planner events.
- Manage scheduled activities.
- Delete existing events.
- Organize daily plans.

### 👤 Profile & Settings
- Editable profile name.
- Haptic feedback setting.
- Compact-mode setting.
- Personalized app experience.

### 💾 Local Data Persistence
- UserDefaults-based storage.
- Codable models for data serialization.
- Persistent tasks, notes, planner events, and settings.

## 🛠 Tech Stack

| Technology | Purpose |
|---|---|
| Swift | Core programming language |
| SwiftUI | Declarative UI development |
| UserDefaults | Local data persistence |
| Codable | Model serialization and decoding |
| State Management | Managing application state |
| Animations | Smooth transitions and interactions |
| Gradients & Materials | Modern visual design |
| Haptic Feedback | Enhanced interaction experience |

## 🏗 Project Architecture

The project follows a modular, feature-oriented structure with separate views, models, application state, and reusable UI components.

| File | Responsibility |
|---|---|
| `YovaAssistantApp.swift` | Application entry point |
| `RootView.swift` | Root navigation and screen coordination |
| `HomeView.swift` | Main productivity dashboard |
| `AssistantChatView.swift` | Assistant conversation interface |
| `PlannerView.swift` | Daily planner and event management |
| `ProfileView.swift` | Profile and settings |
| `NewNoteSheet.swift` | Note creation interface |
| `AppState.swift` | Centralized application state and business logic |
| `Models.swift` | Data models and Codable support |
| `ReusableViews.swift` | Reusable SwiftUI components |
| `AssistantTheme.swift` | Centralized colors and visual styling |

## 🚀 Getting Started

### Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+
- macOS compatible with your Xcode version.

### Installation

1. Create a new iOS App project in Xcode using SwiftUI.
2. Remove the default `ContentView.swift` and default App entry-point file.
3. Add all Swift files from this project to your Xcode project.
4. Ensure all files are included in your application target.
5. Set the deployment target to iOS 17.0 or later.
6. Build and run the application.

## 🎨 Design Philosophy

YOVA Assistant focuses on creating a calm, approachable, and visually engaging productivity experience.

Key design elements include:

- Warm mocha and cream color combinations.
- Peach and amber gradient accents.
- Floating navigation elements.
- Soft shadows and layered surfaces.
- Glass-inspired interactive controls.
- Smooth entrance and micro-interaction animations.
- Consistent reusable design components.

## 🧠 Future AI Integration

The current assistant uses local demo responses to demonstrate the conversation experience without requiring an external API.

The architecture is prepared for future AI integration.

The `AppState.sendMessage(_:)` method can be extended with a network/API layer to connect an AI service without rebuilding the chat interface.

Potential future enhancements:

- Real AI-powered conversations.
- Context-aware task suggestions.
- Voice input and speech responses.
- Smart daily planning.
- AI-powered note summaries.
- Personalized productivity recommendations.

## 💡 Engineering Highlights

This project demonstrates practical SwiftUI development concepts:

1. Building a complete multi-screen application.
2. Managing shared application state.
3. Implementing CRUD operations for tasks, notes, and planner events.
4. Persisting structured data using UserDefaults and Codable.
5. Creating reusable and maintainable SwiftUI components.
6. Building animated navigation and interactive UI elements.
7. Designing an extensible assistant chat architecture.
8. Applying consistent design tokens across multiple screens.

## 🚀 Built With

**Swift • SwiftUI • UserDefaults • Codable • Animations • State Management • iOS**

## 🔗 Connect & Explore

If you like this project, don't forget to ⭐ star the repository!

---

**Designed & Developed with ❤️ using SwiftUI**

