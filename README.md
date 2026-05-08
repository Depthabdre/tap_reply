# 💬 TapReply

> Write better messages faster, without ever leaving your favorite social apps.

**TapReply** is an innovative Android overlay application built with Flutter that empowers users to generate context-aware, AI-driven responses instantly. Whether you're chatting on WhatsApp, Telegram, or LinkedIn, TapReply lives as a seamless floating bubble on your screen. Tap it, and it smartly reads the current conversation context, takes your typed or voice input, and offers the perfect reply at the tap of a button!

---

## ✨ Key Features

- **🚀 Universal Overlay App:** Accessible from any screen or app via a floating bubble. No need to switch back and forth between apps.
- **🧠 Context-Aware AI:** Uses Android's Accessibility Service to read the on-screen context so you don't even have to summarize what you are replying to.
- **🎙️ Flexible Input:** Supports both classic text input and fast voice-to-text.
- **🎭 Customizable Tone:** Instantly switch between targeted tones: **Professional**, **Friendly**, **Crush**, or **Normal**.
- **⚡ One-Tap Native Native Replacements:** Generates 2-3 tailored options through direct AI API integration. Pick the best one, copy it to your clipboard automatically, and paste it out.
- **🔒 Privacy-Focused & Serverless:** Communicates directly with AI providers (like OpenAI) using your local configuration. No intermediate servers or Firebase setup is required.

---

## 🛠️ How It Works (User Flow)

1. **Activate the Bubble:** The user grants the necessary Overlay and Accessibility permissions, and a floating bubble appears on the screen.
2. **Context Scanning:** Upon tapping the bubble over a chat application, TapReply reads the on-screen messages natively.
3. **Capture Input:** The user provides a brief idea via text or voice.
4. **Select Tone:** The user selects how they want to sound (e.g., Professional or Crush).
5. **AI Generation:** The app constructs a prompt combining the screen context, user input, and tone, then queries the AI API.
6. **Copy & Send:** TapReply presents 2-3 excellent reply options. Tapping one instantly copies it to the clipboard to be pasted right into the active chat box.

---

## 🏗️ Tech Stack & Architecture

TapReply is engineered emphasizing maintainability and testability:
- **Framework:** [Flutter](https://flutter.dev/) & Dart
- **Architecture:** Clean Architecture (Domain, Data, and Presentation layers) 
- **State Management:** [BLoC](https://pub.dev/packages/flutter_bloc) (Business Logic Component) pattern for robust separation of logic from UI.
- **Dependency Injection:** [GetIt](https://pub.dev/packages/get_it) for singleton and factory provisioning.
- **Native Android integration:** 
  - **MethodChannels:** For controlling the System Alert Window (Overlay).
  - **AccessibilityService:** For securely reading on-screen chat text contexts.
- **Backend:** Direct REST calls to AI providers using `.env` for secrets.

---

## 🚀 Setup & Installation Guide

### Prerequisites
- Flutter SDK (`>= 3.0.0`)
- Android Studio or VS Code
- An Android Device (Emulators might not support Accessibility & Overlay flawlessly).

### Step-by-Step

1. **Clone the repository:**
   ```bash
   git clone https://github.com/yourusername/tap_reply.git
   cd tap_reply
   ```

2. **Setup your Environment Variables:**
   TapReply uses direct AI integrations without an intermediary backend. 
   - Create a file named `.env` in the root of the project.
   - Add your API Keys (e.g., OpenAI) as follows:
     ```env
     OPENAI_API_KEY=sk-your-super-secret-api-key-here
     ```
   > ⚠️ **IMPORTANT**: Ensure `.env` is listed in your `.gitignore` to avoid leaking your API keys to public repositories. (This is already set up in the project's default `.gitignore`).

3. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

4. **Run the App:**
   Connect your Android device and run:
   ```bash
   flutter run
   ```

5. **Permissions:**
   On the first launch, the app will request **"Display over other apps"** and **"Accessibility"** permissions. Please enable both to make the floating bubble and context reading work.

---

## 📂 Folder Structure Overview

```text
lib/
├── core/                   # Shared utilities, constants, themes, network clients
├── di/                     # Dependency Injection setup (GetIt locators)
├── features/               # Feature-based clean architecture folders
│   ├── ai_reply/           # Core reply generation feature
│   │   ├── data/           # Models, Repositories implementations, Data Sources
│   │   ├── domain/         # Entities, Use Cases, Repository interfaces
│   │   └── presentation/   # UI Screens, Widgets, BLoC/Cubits
│   ├── overlay/            # Floating widget & Android native communication feature
│   └── settings/           # Tone selections, API configurations, and user preferences
└── main.dart               # App Entrypoint
```

---

*Built with ❤️ to revolutionize how you type!*
