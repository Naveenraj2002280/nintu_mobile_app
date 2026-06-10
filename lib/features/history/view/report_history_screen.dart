import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme.dart';
import '../../../core/data/providers.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';

class ReportHistoryScreen extends ConsumerWidget {
  const ReportHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reports = ref.watch(repositoryProvider).reports;
    return Scaffold(
      appBar: AppBar(title: const Text('Report History')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push(AppRoutes.upload),
        child: const Icon(Icons.add),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: reports.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, i) => _ReportTile(report: reports[i]),
      ),
    );
  }
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.report});

  final BusinessReport report;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final typeIcon = switch (report.type) {
      ReportType.excel => Icons.table_chart_outlined,
      ReportType.csv => Icons.grid_on_outlined,
      ReportType.pdf => Icons.picture_as_pdf_outlined,
    };
    final (statusLabel, statusColor) = switch (report.status) {
      ReportStatus.completed => ('Completed', AppColors.success),
      ReportStatus.processing => ('Processing', AppColors.warning),
      ReportStatus.failed => ('Failed', AppColors.danger),
    };
    return Card(
      child: ListTile(
        onTap: report.status == ReportStatus.completed
            ? () => context.push(AppRoutes.summary)
            : null,
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(typeIcon, color: scheme.onPrimaryContainer),
        ),
        title: Text(report.fileName,
            style: const TextStyle(fontWeight: FontWeight.w600),
            maxLines: 1,
            overflow: TextOverflow.ellipsis),
        subtitle: Text(
            '${report.sizeLabel} · ${relativeTime(report.uploadedAt)}'),
        trailing: StatusPill(label: statusLabel, color: statusColor),
      ),
    );
  }
}
