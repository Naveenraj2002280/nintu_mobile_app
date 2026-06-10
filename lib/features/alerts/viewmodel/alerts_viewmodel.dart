import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/providers.dart';
import '../../../core/models/models.dart';

class AlertsViewModel extends Notifier<List<BusinessAlert>> {
  @override
  List<BusinessAlert> build() => ref.read(repositoryProvider).alerts;

  void markRead(String id) {
    state = [
      for (final a in state) a.id == id ? a.copyWith(read: true) : a,
    ];
  }

  void markAllRead() {
    state = [for (final a in state) a.copyWith(read: true)];
  }
}

final alertsViewModelProvider =
    NotifierProvider<AlertsViewModel, List<BusinessAlert>>(AlertsViewModel.new);

final unreadAlertCountProvider = Provider<int>(
  (ref) => ref.watch(alertsViewModelProvider).where((a) => !a.read).length,
);
