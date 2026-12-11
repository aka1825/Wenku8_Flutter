// Stubs added to restore compilation; enhancement is not implemented.
class ListeningEnhancementPreference {
  const ListeningEnhancementPreference({this.enabled = false, this.level = 0, this.mode, this.preset, this.strength, this.volume, this.bass, this.treble, this.clarity, this.noiseReduction});
  final bool enabled;
  final num level;
  final dynamic mode;
  final dynamic preset;
  final dynamic strength;
  final dynamic volume;
  final dynamic bass;
  final dynamic treble;
  final dynamic clarity;
  final dynamic noiseReduction;
  factory ListeningEnhancementPreference.fromJson(dynamic json) => const ListeningEnhancementPreference();
  Map<String, dynamic> toJson() => const {};
  ListeningEnhancementPreference copyWith({bool? enabled, num? level, dynamic mode, dynamic preset, dynamic strength, dynamic volume, dynamic bass, dynamic treble, dynamic clarity, dynamic noiseReduction}) => ListeningEnhancementPreference(enabled: enabled ?? this.enabled, level: level ?? this.level, mode: mode ?? this.mode, preset: preset ?? this.preset, strength: strength ?? this.strength, volume: volume ?? this.volume, bass: bass ?? this.bass, treble: treble ?? this.treble, clarity: clarity ?? this.clarity, noiseReduction: noiseReduction ?? this.noiseReduction);
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class ListeningEnhancement {
  ListeningEnhancement({dynamic preference, dynamic preferences, dynamic controller, dynamic enabled});
  final ListeningEnhancementPreference preference = const ListeningEnhancementPreference();
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
