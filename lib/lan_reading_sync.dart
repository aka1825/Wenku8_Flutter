import 'package:flutter/widgets.dart';

// Stub added to restore compilation; LAN reading sync is not implemented.
class LanHandoff {
  dynamic received;
  void dismissReceipt() {}
  Future<dynamic> resolveReceipt(dynamic receipt) async => null;
}

class LanReadingSync {
  LanReadingSync({this.preferences, this.state, this.repository, this.books, this.book, this.novel, this.settings, this.context, this.onChanged, this.onStateChanged, this.onProgress, this.onError, this.deviceName, this.port, this.store, this.library, this.onReceived, this.onHandoff});
  final dynamic preferences;
  final dynamic state;
  final dynamic repository;
  final dynamic books;
  final dynamic book;
  final dynamic novel;
  final dynamic settings;
  final dynamic context;
  final dynamic onChanged;
  final dynamic onStateChanged;
  final dynamic onProgress;
  final dynamic onError;
  final dynamic deviceName;
  final dynamic port;
  final dynamic store;
  final dynamic library;
  final dynamic onReceived;
  final dynamic onHandoff;
  final LanHandoff handoff = LanHandoff();
  Future<void> initialize() async {}
  void dispose() {}
}

class LanSyncScope extends InheritedWidget {
  const LanSyncScope({super.key, this.sync, required super.child});
  final LanReadingSync? sync;
  static LanReadingSync? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<LanSyncScope>()?.sync;
  static LanReadingSync? of(BuildContext context) => maybeOf(context);
  @override
  bool updateShouldNotify(LanSyncScope oldWidget) => sync != oldWidget.sync;
}
