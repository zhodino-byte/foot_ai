class ApiConfig {
  static const String endpoint =
      "https://openrouter.ai/api/v1/chat/completions";

  static const String apiKey = String.fromEnvironment("LLM_KEY");

  static const String modelName = String.fromEnvironment(
    "MODEL_NAME",
    defaultValue: "openai/gpt-oss-20b",
  );
}
