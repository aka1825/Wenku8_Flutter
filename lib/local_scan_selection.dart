// Stub added to restore compilation; scan selection is not implemented.
class LocalScanSelection {
  LocalScanSelection({this.snapshot, this.result, this.candidates = const [], this.selected = const {}, this.paths = const {}});
  final dynamic snapshot;
  final dynamic result;
  final List<dynamic> candidates;
  final Set<dynamic> selected;
  final Set<dynamic> paths;
  int get length => selected.length;
  bool get isEmpty => selected.isEmpty;
  bool get isNotEmpty => selected.isNotEmpty;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
