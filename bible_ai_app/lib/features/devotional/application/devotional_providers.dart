import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/devotional_repository.dart';
import '../../../data/repositories/repository_providers.dart';
import '../../../models/devotional.dart';

final todayDevotionalProvider = StreamProvider<DevotionalEntry?>((ref) {
  return ref.watch(devotionalRepositoryProvider).watchToday();
});

final devotionalGenerationProvider = FutureProviderFamily<void, DevotionalGenerationRequest>((ref, request) async {
  await ref.watch(devotionalRepositoryProvider).triggerGeneration(
        verseRef: request.verseRef,
        verseText: request.verseText,
      );
});

class DevotionalGenerationRequest {
  DevotionalGenerationRequest({
    required this.verseRef,
    required this.verseText,
  });

  final String verseRef;
  final String verseText;
}

