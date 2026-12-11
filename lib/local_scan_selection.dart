import 'package:flutter/widgets.dart';

// Stub added to restore compilation; scan selection is not implemented.
class LocalScanSelection extends StatelessWidget {
  const LocalScanSelection({super.key, this.snapshot, this.result, this.candidates = const [], this.selected = const {}, this.paths = const {}, this.onChanged, this.onSelected, this.reduceMotion});
  final dynamic snapshot;
  final dynamic result;
  final List<dynamic> candidates;
  final Set<dynamic> selected;
  final Set<dynamic> paths;
  final dynamic onChanged;
  final dynamic onSelected;
  final dynamic reduceMotion;
  int get length => selected.length;
  bool get isEmpty => selected.isEmpty;
  bool get isNotEmpty => selected.isNotEmpty;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
