abstract final class GeminiConstants {
  // gemini-1.5-flash was retired (requests now 404) — gemini-2.5-flash is
  // the current stable equivalent (fast + vision-capable), not on
  // Google's near-term deprecation list at time of writing.
  static const String modelName = 'gemini-2.5-flash';

  static const String apiKey = String.fromEnvironment('GEMINI_API_KEY');

  static const String receiptExtractionPrompt = '''
You are a receipt data extraction assistant.
Analyze this receipt image carefully.
Return ONLY a valid JSON object. No markdown.
No explanation. No code blocks.

{
  "merchant_name": "business name shown on receipt",
  "total_amount": 0.00,
  "currency": "INR",
  "date": "YYYY-MM-DD",
  "category": "Food|Transport|Shopping|Entertainment|Health|Utilities|Other",
  "items": [{"name": "item name", "amount": 0.00}],
  "confidence": 0.95
}

Rules:
- total_amount must be a number, not a string
- date must be ISO 8601 format
- category must be exactly one from the list above
- confidence 0.0-1.0 based on image clarity
- If any field unreadable, use null
- If this is NOT a receipt image, return exactly:
  {"error": "not_a_receipt"}''';
}
