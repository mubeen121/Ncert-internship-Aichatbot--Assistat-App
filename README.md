# 🤖 AI Chatbot Assistant — Flutter App

A clean, professional chat-style AI assistant app built with **Flutter & Dart**,
styled entirely in a **Red & Black** theme with smooth gradients.

Uses the **free Groq API** (Llama 3 model) — no credit card required.

---

## 📁 Project Structure

```
ai_chatbot_app/
├── lib/
│   ├── main.dart                 # App entry point
│   ├── models/
│   │   └── message.dart          # Message data model (text, isUser, isError)
│   ├── services/
│   │   ├── api_config.dart       # <-- PASTE YOUR API KEY HERE
│   │   └── chat_service.dart     # Handles the HTTP call to the AI API
│   ├── theme/
│   │   └── app_theme.dart        # Red & Black color palette + gradients
│   ├── widgets/
│   │   ├── chat_app_bar.dart     # Gradient top app bar
│   │   ├── chat_bubble.dart      # User / bot message bubble
│   │   ├── message_input.dart    # Text field + send button
│   │   └── typing_indicator.dart # Animated "typing..." dots
│   └── screens/
│       └── chat_screen.dart      # Main chat screen (ties everything together)
├── pubspec.yaml
└── README.md
```

---

## 🚀 How to Run on Your Laptop

### 1. Prerequisites
- Install Flutter SDK: https://docs.flutter.dev/get-started/install
- Run `flutter doctor` in a terminal to confirm everything is set up.

### 2. Get your FREE Groq API Key
1. Go to **https://console.groq.com**
2. Sign up with Google/email — no credit card needed.
3. Go to **API Keys** → **Create API Key**.
4. Copy the key.

### 3. Add your API key to the project
Open `lib/services/api_config.dart` and replace:
```dart
static const String groqApiKey = "YOUR_GROQ_API_KEY_HERE";
```
with your actual key:
```dart
static const String groqApiKey = "gsk_xxxxxxxxxxxxxxxxxxxxx";
```

### 4. Install dependencies
From the project root folder, run:
```bash
flutter pub get
```

### 5. Run the app
Connect a device/emulator (or use Chrome for web) and run:
```bash
flutter run
```
Or target a specific platform:
```bash
flutter run -d chrome     # Run in browser
flutter run -d windows    # Run as Windows desktop app
```

---

## ✨ Features
- 💬 Chat UI with distinct user (red) and bot (black) message bubbles
- ⌨️ Text input with a gradient send button
- ⏳ Animated 3-dot typing indicator while the AI is responding
- 🕓 Chat history kept on-screen for the whole session
- 📜 Auto-scroll to the latest message
- ⚠️ Friendly error handling (no internet, invalid key, rate limits, etc.)
- 🧹 "Clear chat" button in the app bar
- 🎨 Strict Red & Black gradient design system — no other colors used

## 🔧 Switching to Gemini instead of Groq
If you'd rather use Google Gemini's free API:
1. Get a key from https://aistudio.google.com
2. Update `lib/services/api_config.dart` with Gemini's endpoint
3. Update the request/response parsing in `lib/services/chat_service.dart`
   to match Gemini's JSON format (`contents` / `candidates` instead of
   `messages` / `choices`).

---

## 🛠️ Troubleshooting
| Problem | Fix |
|---|---|
| "No API key found" error | Paste your key in `api_config.dart` |
| "Network error" | Check your internet connection |
| "Rate limit reached" | Wait a few seconds and try again (free tier limits) |
| Build errors after cloning | Run `flutter clean && flutter pub get` |
