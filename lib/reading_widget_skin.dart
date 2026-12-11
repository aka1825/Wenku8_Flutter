// Stubs added to restore compilation; widget skins are not implemented.
enum ReadingWidgetSkin {
  original('original'),
  seasons('seasons');
  const ReadingWidgetSkin(this.id);
  final String id;
  String get label => switch (this) { ReadingWidgetSkin.original => 'Original', ReadingWidgetSkin.seasons => 'Seasons' };
  String get title => label;
  String get description => '';
  static ReadingWidgetSkin fromId(String? id) => values.firstWhere((skin) => skin.id == id, orElse: () => ReadingWidgetSkin.original);
}

enum ReadingDesktopSize {
  small('small', 2, 2),
  medium('medium', 4, 2),
  large('large', 4, 4);
  const ReadingDesktopSize(this.id, this.columns, this.rows);
  final String id;
  final int columns;
  final int rows;
  String get label => id;
  String get title => id;
  double get width => columns * 80.0;
  double get height => rows * 80.0;
  static ReadingDesktopSize fromId(String? id) => values.firstWhere((size) => size.id == id, orElse: () => ReadingDesktopSize.medium);
}

int readingDailyGoal(int? minutes) => (minutes == null || minutes <= 0) ? 30 : minutes;

String readingGoalCaption(dynamic goal, [dynamic progress]) => '';
