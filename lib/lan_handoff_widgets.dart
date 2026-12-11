import 'package:flutter/widgets.dart';

// Stubs added to restore compilation; LAN handoff is not implemented.
class LanHandoffReceipt {
  LanHandoffReceipt({this.book, this.novel, this.bookId, this.title, this.deviceName, this.receivedAt, this.progress, this.chapter, this.page, this.online, this.position});
  final dynamic book;
  final dynamic novel;
  final dynamic bookId;
  final dynamic title;
  final dynamic deviceName;
  final dynamic receivedAt;
  final dynamic progress;
  final dynamic chapter;
  final dynamic page;
  final dynamic online;
  final dynamic position;
}

class LanHandoffMonitor extends StatelessWidget {
  const LanHandoffMonitor({super.key, this.handoff, this.onContinue, this.onReceived, this.onDismiss, this.reduceMotion, this.noticeWrapper, required this.child});
  final dynamic handoff;
  final dynamic onContinue;
  final dynamic onReceived;
  final dynamic onDismiss;
  final dynamic reduceMotion;
  final dynamic noticeWrapper;
  final Widget child;
  @override
  Widget build(BuildContext context) => child;
}

class LanSendBookSheet extends StatelessWidget {
  const LanSendBookSheet({super.key, this.sync, this.book, this.novel, this.state, this.repository, this.onSent, this.onClose, this.position, this.reduceMotion});
  final dynamic sync;
  final dynamic book;
  final dynamic novel;
  final dynamic state;
  final dynamic repository;
  final dynamic onSent;
  final dynamic onClose;
  final dynamic position;
  final dynamic reduceMotion;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
