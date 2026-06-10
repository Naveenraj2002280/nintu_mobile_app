import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'mock_repository.dart';

final repositoryProvider = Provider<MockRepository>((ref) => const MockRepository());
