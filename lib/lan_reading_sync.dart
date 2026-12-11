import 'package:flutter/widgets.dart';

// Stub added to restore compilation; LAN reading sync is not implemented.
class LanHandoff {
  dynamic received;
  void dismissReceipt() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class LanReadingSync {
  LanReadingSync({dynamic preferences, dynamic state, dynamic repository, dynamic book, dynamic novel, dynamic settings, dynamic context, dynamic onChanged, dynamic onStateChanged, dynamic onProgress, dynamic onError, dynamic deviceName, dynamic port, dynamic store, dynamic library, dynamic onReceived, dynamic onHandoff});
  final LanHandoff handoff = LanHandoff();
  void dispose() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class LanSyncScope extends InheritedWidget {
  const LanSyncScope({super.key, this.sync, required super.child});
  final LanReadingSync? sync;
  static LanReadingSync? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<LanSyncScope>()?.sync;
  static LanReadingSync? of(BuildContext context) => maybeOf(context);
  @override
  bool updateShouldNotify(LanSyncScope oldWidget) => sync != oldWidget.sync;
}
