// Stubs added to restore compilation; batch import is not implemented.
typedef LocalImportNotice = ({String name, String message});

class LocalImportReport {
  const LocalImportReport({this.bookIds = const [], this.added = 0, this.existing = 0, this.failures = const [], this.notices = const [], this.skipped = 0, this.duplicates = 0, this.total = 0, this.imported = 0, this.books = const [], this.groups = const []});
  final List<dynamic> bookIds;
  final int added;
  final int existing;
  final List<dynamic> failures;
  final List<LocalImportNotice> notices;
  final int skipped;
  final int duplicates;
  final int total;
  final int imported;
  final List<dynamic> books;
  final List<dynamic> groups;
  String get summary => '';
}

class LocalImportVolume {
  const LocalImportVolume({this.bookId = '', this.id = '', this.name = '', this.title = '', this.path = '', this.index = 0, this.book});
  final String bookId;
  final String id;
  final String name;
  final String title;
  final String path;
  final int index;
  final dynamic book;
}

class LocalImportGroup {
  const LocalImportGroup({this.name = '', this.title = '', this.label = '', this.key = '', this.seed = '', this.targetId, this.needsTarget = false, this.volumes = const [], this.books = const [], this.bookIds = const [], this.ids = const [], this.count = 0, this.total = 0, this.author, this.series});
  final String name;
  final String title;
  final String label;
  final String key;
  final String seed;
  final String? targetId;
  final bool needsTarget;
  final List<LocalImportVolume> volumes;
  final List<dynamic> books;
  final List<dynamic> bookIds;
  final List<dynamic> ids;
  final int count;
  final int total;
  final dynamic author;
  final dynamic series;
}

List<LocalImportGroup> localImportGroups(dynamic books, dynamic bookIds) => const [];

Future<LocalImportReport> importLocalDocuments({dynamic documents, dynamic files, dynamic paths, dynamic uris, dynamic sources, dynamic selections, dynamic selection, dynamic repository, dynamic importer, dynamic context, dynamic books, dynamic directory, dynamic onProgress, dynamic onChanged, dynamic prepare, dynamic preparer, dynamic settings}) async => const LocalImportReport();
