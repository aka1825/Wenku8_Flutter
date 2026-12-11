import 'package:flutter/widgets.dart';

// Stubs added to restore compilation; LAN handoff is not implemented.
class LanHandoffReceipt {
  LanHandoffReceipt({dynamic book, dynamic novel, dynamic bookId, dynamic title, dynamic deviceName, dynamic receivedAt, dynamic progress, dynamic chapter, dynamic page});
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class LanHandoffMonitor extends StatelessWidget {
  const LanHandoffMonitor({super.key, this.handoff, this.onContinue, this.onReceived, this.onDismiss, required this.child});
  final dynamic handoff;
  final dynamic onContinue;
  final dynamic onReceived;
  final dynamic onDismiss;
  final Widget child;
  @override
  Widget build(BuildContext context) => child;
}

class LanSendBookSheet extends StatelessWidget {
  const LanSendBookSheet({super.key, this.sync, this.book, this.novel, this.state, this.repository, this.onSent, this.onClose});
  final dynamic sync;
  final dynamic book;
  final dynamic novel;
  final dynamic state;
  final dynamic repository;
  final dynamic onSent;
  final dynamic onClose;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
