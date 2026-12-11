// Stubs added to restore compilation; custom speech is not implemented.
class CustomSpeechSettings {
  CustomSpeechSettings({dynamic endpoint, dynamic apiKey, dynamic voice, dynamic model, dynamic language, dynamic rate, dynamic pitch, dynamic enabled, dynamic provider, dynamic url, dynamic token});
  factory CustomSpeechSettings.fromJson(Map<dynamic, dynamic> json) => CustomSpeechSettings();
  Map<String, dynamic> toJson() => const {};
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class CustomSpeechClient {
  CustomSpeechClient({dynamic settings, dynamic client, dynamic endpoint});
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
