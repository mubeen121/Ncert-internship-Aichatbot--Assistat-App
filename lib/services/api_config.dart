/// ============================================================
///  API CONFIGURATION
/// ============================================================
/// This app uses Groq's FREE API (https://console.groq.com) to
/// power the AI assistant. Groq gives free API access to fast
/// open-source models (Llama 3, etc.) with NO credit card needed.
///
/// HOW TO GET YOUR FREE API KEY:
///   1. Go to https://console.groq.com
///   2. Sign up with Google/email (free, no card required)
///   3. Open "API Keys" from the left menu -> "Create API Key"
///   4. Copy the key and paste it below, replacing the placeholder.
///
/// NOTE: Never commit your real key to a public GitHub repo.
/// For a real production app, keep this key in a .env file or
/// a backend server instead of hardcoding it in the client.
/// ============================================================

class ApiConfig {
  // 👇 PASTE YOUR FREE GROQ API KEY HERE
  static const String groqApiKey = "use your api key";

  // Groq's OpenAI-compatible chat completion endpoint
  static const String groqEndpoint =
      "https://api.groq.com/openai/v1/chat/completions";

  // Free, fast Llama 3 model hosted on Groq
  static const String model = "llama-3.1-8b-instant";
}
