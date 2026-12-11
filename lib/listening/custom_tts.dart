import 'dart:typed_data';

// Stubs added to restore compilation; custom speech is not implemented.
class CustomSpeechConfig {
  const CustomSpeechConfig({this.namespace, this.voiceId, this.locale, this.endpoint, this.apiKey, this.model, this.voice, this.language});
  final String? namespace;
  final String? voiceId;
  final String? locale;
  final String? endpoint;
  final String? apiKey;
  final String? model;
  final String? voice;
  final String? language;
}

class CustomSpeechSettings {
  CustomSpeechSettings({dynamic endpoint, dynamic apiKey, dynamic voice, dynamic model, dynamic language, dynamic rate, dynamic pitch, dynamic enabled, dynamic provider, dynamic url, dynamic token, CustomSpeechConfig? config}) : config = config;
  CustomSpeechConfig? config;
  bool enabled = false;
  Future<void> load() async {}
  Future<void> save() async {}
  Future<void> reload() async {}
  factory CustomSpeechSettings.fromJson(Map<dynamic, dynamic> json) => CustomSpeechSettings();
  Map<String, dynamic> toJson() => const {};
}

class CustomSpeechClient {
  CustomSpeechClient({dynamic settings, dynamic client, dynamic endpoint});
  Future<Uint8List> synthesize({dynamic text, dynamic config, dynamic settings, dynamic voice, dynamic voiceId, dynamic locale, dynamic language, dynamic rate, dynamic pitch, dynamic model, dynamic onProgress}) async => Uint8List(0);
  Future<void> dispose() async {}
  void close() {}
}
