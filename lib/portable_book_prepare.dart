// Stubs added to restore compilation; portable prepare is not implemented.
class PreparedBookDocument {
  const PreparedBookDocument({this.path = '', this.name = '', this.title = '', this.file, this.document, this.uri, this.bytes, this.size = 0, this.extension = '', this.source, this.original});
  final String path;
  final String name;
  final String title;
  final dynamic file;
  final dynamic document;
  final dynamic uri;
  final dynamic bytes;
  final int size;
  final String extension;
  final dynamic source;
  final dynamic original;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class PortableBookPreparer {
  PortableBookPreparer({dynamic directory, dynamic root, dynamic repository, dynamic onProgress, dynamic settings});
  static Future<void> clearPreviousRuns(dynamic directory) async {}
  Future<List<PreparedBookDocument>> prepare(dynamic documents) async => const [];
  Future<void> dispose() async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
