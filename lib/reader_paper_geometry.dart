import 'dart:typed_data';
import 'dart:ui';

// Stubs added to restore compilation; paper geometry is not implemented.
class ReaderPaperMesh {
  ReaderPaperMesh({Float32List? positions, Uint16List? indices, Int32List? colors, this.vertices, this.uvs, this.normals, this.rows = 0, this.columns = 0}) : positions = positions ?? Float32List(0), indices = indices ?? Uint16List(0), colors = colors ?? Int32List(0);
  final Float32List positions;
  final Uint16List indices;
  final Int32List colors;
  final dynamic vertices;
  final dynamic uvs;
  final dynamic normals;
  final int rows;
  final int columns;
  int get vertexCount => positions.length ~/ 2;
  int get triangleCount => indices.length ~/ 3;
  bool get isEmpty => positions.isEmpty;
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class ReaderPaperGeometry {
  ReaderPaperGeometry({Size? size, double? gap, double? width, double? height}) : size = size ?? Size(width ?? 0, height ?? 0), gap = gap ?? 0;
  final Size size;
  final double gap;
  double get width => size.width;
  double get height => size.height;
  double get pageWidth => (size.width - gap) / 2;
  double get pageHeight => size.height;
  double get spineX => size.width / 2;
  double get centerX => size.width / 2;
  double get centerY => size.height / 2;
  Rect get rect => Offset.zero & size;
  Rect get bounds => rect;
  Rect get leftPage => Rect.fromLTWH(0, 0, pageWidth, size.height);
  Rect get rightPage => Rect.fromLTWH(pageWidth + gap, 0, pageWidth, size.height);
  ReaderPaperMesh get paperMesh => ReaderPaperMesh();
  ReaderPaperMesh get inkMesh => ReaderPaperMesh();
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
