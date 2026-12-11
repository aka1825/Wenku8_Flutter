// Stubs added to restore compilation; local scan is not implemented.
class LocalScanCandidate {
  const LocalScanCandidate({this.path = '', this.name = '', this.title = '', this.size = 0, this.modified, this.extension = '', this.uri, this.document, this.file});
  final String path;
  final String name;
  final String title;
  final int size;
  final dynamic modified;
  final String extension;
  final dynamic uri;
  final dynamic document;
  final dynamic file;
}

class LocalScanResult {
  const LocalScanResult({this.candidates = const [], this.books = const [], this.files = const [], this.documents = const [], this.entries = const [], this.snapshot, this.report, this.current, this.total = 0, this.scanned = 0, this.skipped = 0, this.errors = const [], this.notices = const [], this.warnings = const [], this.changes = const [], this.pending = 0, this.directory, this.root, this.granted = false, this.unchanged = 0, this.changed = 0});
  final List<dynamic> candidates;
  final List<dynamic> books;
  final List<dynamic> files;
  final List<dynamic> documents;
  final List<dynamic> entries;
  final dynamic snapshot;
  final dynamic report;
  final dynamic current;
  final int total;
  final int scanned;
  final int skipped;
  final List<dynamic> errors;
  final List<dynamic> notices;
  final List<dynamic> warnings;
  final List<dynamic> changes;
  final int pending;
  final dynamic directory;
  final dynamic root;
  final bool granted;
  final int unchanged;
  final int changed;
  String get summary => '';
  bool get isEmpty => candidates.isEmpty;
  bool get isNotEmpty => candidates.isNotEmpty;
  int get length => candidates.length;
}

Future<LocalScanResult> scanLocalBooks({dynamic context, dynamic repository, dynamic directory, dynamic root, dynamic documents, dynamic snapshot, dynamic current, dynamic selectedTokens, dynamic linkText, dynamic importSource, dynamic onProgress, dynamic existing, dynamic books, dynamic extensions, dynamic recursive, dynamic settings}) async => const LocalScanResult();
