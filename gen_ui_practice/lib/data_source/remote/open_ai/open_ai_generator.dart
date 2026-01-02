import 'package:dartantic_ai/dartantic_ai.dart' as antic;
import 'package:genui/genui.dart';
import 'package:genui_dartantic/genui_dartantic.dart';

final class OpenAiGenerator {
  static const _apiKey = String.fromEnvironment('OPENAI_API_KEY');
  static final DartanticContentGenerator instance = DartanticContentGenerator(
    provider: antic.OpenAIResponsesProvider(apiKey: _apiKey),
    modelName: 'gpt-5-mini',
    catalog: CoreCatalogItems.asCatalog(),
  );
}
