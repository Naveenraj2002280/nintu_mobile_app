import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../viewmodel/upload_viewmodel.dart';

class UploadReportScreen extends ConsumerWidget {
  const UploadReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(uploadViewModelProvider);
    final vm = ref.read(uploadViewModelProvider.notifier);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Report')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: switch (state.step) {
          UploadStep.idle => _Picker(
              onPick: () => vm.upload('Sales_Q2_2026.xlsx'),
            ),
          UploadStep.uploading => _Progress(
              icon: Icons.cloud_upload_outlined,
              title: 'Uploading ${state.fileName}…',
              progress: state.progress,
            ),
          UploadStep.processing => const _Progress(
              icon: Icons.auto_awesome,
              title: 'AI agents are extracting and analyzing your data…',
              progress: null,
            ),
          UploadStep.done => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle, size: 80, color: Colors.green.shade600),
                  const SizedBox(height: 20),
                  Text('Report processed!',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    '${state.fileName} was analyzed. Your executive summary is ready.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 32),
                  FilledButton.icon(
                    onPressed: () {
                      vm.reset();
                      context.pushReplacement(AppRoutes.summary);
                    },
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('View Executive Summary'),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      vm.reset();
                      context.pop();
                    },
                    child: const Text('Back to Dashboard'),
                  ),
                ],
              ),
            ),
        },
      ),
      backgroundColor: scheme.surface,
    );
  }
}

class _Picker extends StatelessWidget {
  const _Picker({required this.onPick});

  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: InkWell(
            onTap: onPick,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: scheme.outlineVariant,
                  width: 2,
                ),
                color: scheme.surfaceContainerLow,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.cloud_upload_outlined,
                      size: 72, color: scheme.primary),
                  const SizedBox(height: 16),
                  Text('Tap to select a report',
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('Excel, CSV, or PDF — up to 25 MB',
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            _FormatChip(label: 'XLSX', icon: Icons.table_chart_outlined),
            SizedBox(width: 10),
            _FormatChip(label: 'CSV', icon: Icons.grid_on_outlined),
            SizedBox(width: 10),
            _FormatChip(label: 'PDF', icon: Icons.picture_as_pdf_outlined),
          ],
        ),
        const SizedBox(height: 20),
        FilledButton.icon(
          onPressed: onPick,
          icon: const Icon(Icons.folder_open),
          label: const Text('Browse Files'),
        ),
      ],
    );
  }
}

class _FormatChip extends StatelessWidget {
  const _FormatChip({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Chip(avatar: Icon(icon, size: 18), label: Text(label));
  }
}

class _Progress extends StatelessWidget {
  const _Progress({required this.icon, required this.title, this.progress});

  final IconData icon;
  final String title;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 24),
          Text(title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 24),
          SizedBox(
            width: 240,
            child: LinearProgressIndicator(value: progress, minHeight: 8),
          ),
        ],
      ),
    );
  }
}
