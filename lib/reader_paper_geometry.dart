import 'dart:typed_data';
import 'dart:ui';

// Stubs added to restore compilation; paper geometry is not implemented.
class ReaderPaperMesh {
  ReaderPaperMesh({Float32List? positions, Uint16List? indices, Int32List? colors, Float32List? uv, this.vertices, this.uvs, this.normals, this.rows = 0, this.columns = 0}) : positions = positions ?? Float32List(0), indices = indices ?? Uint16List(0), colors = colors ?? Int32List(0), uv = uv ?? Float32List(0);
  final Float32List positions;
  final Uint16List indices;
  final Int32List colors;
  final Float32List uv;
  final dynamic vertices;
  final dynamic uvs;
  final dynamic normals;
  final int rows;
  final int columns;
  Path get outline => Path();
  int get vertexCount => positions.length ~/ 2;
  int get triangleCount => indices.length ~/ 3;
  bool get isEmpty => positions.isEmpty;
}

class ReaderPaperGeometry {
  ReaderPaperGeometry({Size? size, double? gap, double? width, double? height, this.progress = 0, this.touchY = 0, this.touchX = 0}) : size = size ?? Size(width ?? 0, height ?? 0), gap = gap ?? 0;
  final Size size;
  final double gap;
  final double progress;
  final double touchY;
  final double touchX;
  double get lift => 0;
  Path get sheet => Path();
  ReaderPaperMesh get front => ReaderPaperMesh();
  ReaderPaperMesh get back => ReaderPaperMesh();
  ReaderPaperMesh get frontInk => ReaderPaperMesh();
  ReaderPaperMesh get backInk => ReaderPaperMesh();
  ReaderPaperMesh get paperMesh => front;
  ReaderPaperMesh get inkMesh => frontInk;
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
}
