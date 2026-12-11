// Stubs added to restore compilation; portable prepare is not implemented.
typedef PreparedBookDocument = ({String? error, String name, String? path});

class PortableBookPreparer {
  PortableBookPreparer({dynamic directory, dynamic root, dynamic repository, dynamic onProgress, dynamic settings, dynamic textCodecToken, dynamic decodeNames, dynamic convert, dynamic convertFile, dynamic extractKindle, dynamic extractPdf});
  static Future<void> clearPreviousRuns(dynamic directory) async {}
  Future<dynamic> prepare(dynamic documents, dynamic options) async => const [];
  Future<void> releasePaths(dynamic paths) async {}
  Future<void> dispose() async {}
}
