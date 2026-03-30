import 'package:google_generative_ai/google_generative_ai.dart';

class AiService {
  static const String apiKey = '';
  static final GenerativeModel model = GenerativeModel(
    model: 'gemini-2.5-flash',
    apiKey: apiKey,
    generationConfig: GenerationConfig(
      temperature: 0.7,
      topP: 0.8,
      topK: 40,
    ),
  );

  static Future<String> getRouteInfo(String query) async {
    try {
      String prompt;
      
      // Smart query detection (Tagalog/Taglish/English) - Handles single/multiple questions
      query = query.toLowerCase();
      bool hasRoute = query.contains('route') || query.contains('daan') || query.contains('grab') || query.contains('jeep') || query.contains('lrt') || query.contains('sasakyan');
      bool hasTime = query.contains('time') || query.contains('tagal') || query.contains('gaano katagal') || query.contains('makakadating');
      bool hasPrice = query.contains('price') || query.contains('cost') || query.contains('magkano') || query.contains('magagastos') || query.contains('₱');

      if (hasRoute && !hasTime && !hasPrice) {
        prompt = '''
ROUTE expert. Support Tagalog/Taglish/English.
Query: "$query"
ROUTES ONLY (Grab/Jeep/LRT/JEEPNEY)
Format: **Grab**: full route | **Jeep**: full route
Short.
''';
      } else if (hasTime && !hasRoute && !hasPrice) {
        prompt = '''
TIME expert. Support Tagalog/Taglish/English.
Query: "$query"
TIMES ONLY.
Format: **Grab**: 25-35 mins | **Jeep**: 40 mins
Short.
''';
      } else if (hasPrice && !hasRoute && !hasTime) {
        prompt = '''
PRICE expert. Support Tagalog/Taglish/English.
Query: "$query"
PRICES ONLY.
Format: **Grab**: ₱250-350 | **Jeep**: ₱45
Short.
''';
      } else {
        // Multiple/complex (routes + price + time)
        prompt = '''
Manila transport expert. Support Tagalog/Taglish/English.
Query: "$query" (can be multiple questions)
Give COMPLETE answer: Best ROUTES + PRICE(₱) + TIME.
Format: **Grab**: ₱250-350, 25-35 mins, route details
**Jeep+LRT**: ₱45, 40 mins, route details
Short & specific.
''';
      }

      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      return response.text ?? 'Tanong ulit tungkol sa route, presyo, o oras.';
    } catch (e) {
      return 'Connection error. Check internet.';
    }
  }
}

