import 'package:flutter_riverpod/flutter_riverpod.dart';

enum UploadStep { idle, uploading, processing, done }

class UploadState {
  final UploadStep step;
  final double progress;
  final String? fileName;

  const UploadState({
    this.step = UploadStep.idle,
    this.progress = 0,
    this.fileName,
  });

  UploadState copyWith({UploadStep? step, double? progress, String? fileName}) =>
      UploadState(
        step: step ?? this.step,
        progress: progress ?? this.progress,
        fileName: fileName ?? this.fileName,
      );
}

class UploadViewModel extends Notifier<UploadState> {
  @override
  UploadState build() => const UploadState();

  /// Mock upload + AI processing pipeline. Replace with Firebase Storage
  /// upload and FastAPI processing call later.
  Future<void> upload(String fileName) async {
    state = UploadState(step: UploadStep.uploading, fileName: fileName);
    for (var p = 0.0; p <= 1.0; p += 0.1) {
      await Future<void>.delayed(const Duration(milliseconds: 120));
      state = state.copyWith(progress: p);
    }
    state = state.copyWith(step: UploadStep.processing);
    await Future<void>.delayed(const Duration(seconds: 2));
    state = state.copyWith(step: UploadStep.done);
  }

  void reset() => state = const UploadState();
}

final uploadViewModelProvider =
    NotifierProvider<UploadViewModel, UploadState>(UploadViewModel.new);
