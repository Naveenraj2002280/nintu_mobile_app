import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/data/providers.dart';
import '../../../core/models/models.dart';

class HomeState {
  final List<Kpi> kpis;
  final List<TrendPoint> salesTrend;
  final ExecutiveSummary summary;
  final List<BusinessAlert> topAlerts;

  const HomeState({
    required this.kpis,
    required this.salesTrend,
    required this.summary,
    required this.topAlerts,
  });
}

class HomeViewModel extends AsyncNotifier<HomeState> {
  @override
  Future<HomeState> build() async {
    // Simulate network latency so loading states are visible.
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final repo = ref.read(repositoryProvider);
    return HomeState(
      kpis: repo.kpis,
      salesTrend: repo.salesTrend,
      summary: repo.executiveSummary,
      topAlerts: repo.alerts.where((a) => !a.read).toList(),
    );
  }
}

final homeViewModelProvider =
    AsyncNotifierProvider<HomeViewModel, HomeState>(HomeViewModel.new);
