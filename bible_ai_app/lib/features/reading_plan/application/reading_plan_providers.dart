import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/app_providers.dart';
import '../../../data/repositories/reading_plan_repository.dart';
import '../../../data/repositories/repository_providers.dart';
import '../../../models/reading_plan.dart';

class CurrentPlanNotifier extends AsyncNotifier<String?> {
  CurrentPlanNotifier();

  static const _prefsKey = 'current_plan_id';

  @override
  Future<String?> build() async {
    final prefs = ref.watch(sharedPreferencesProvider);
    return prefs.getString(_prefsKey);
  }

  Future<void> setPlanId(String? planId) async {
    final prefs = ref.watch(sharedPreferencesProvider);
    if (planId == null) {
      await prefs.remove(_prefsKey);
    } else {
      await prefs.setString(_prefsKey, planId);
    }
    state = AsyncData(planId);
  }
}

final currentPlanIdProvider = AsyncNotifierProvider<CurrentPlanNotifier, String?>(CurrentPlanNotifier.new);

final readingPlanDaysProvider = StreamProvider.autoDispose<List<ReadingPlanDay>>((ref) {
  final planIdAsync = ref.watch(currentPlanIdProvider);
  final uid = ref.watch(firebaseAuthProvider).currentUser?.uid;
  return planIdAsync.when(
    data: (planId) {
      if (planId == null || uid == null) return const Stream.empty();
      return ref.watch(readingPlanRepositoryProvider).watchPlan(uid: uid, planId: planId);
    },
    loading: () => const Stream.empty(),
    error: (_, __) => const Stream.empty(),
  );
});

final createPlanProvider = FutureProvider.family<String, CreatePlanPayload>((ref, payload) async {
  final repo = ref.watch(readingPlanRepositoryProvider);
  final uid = ref.watch(firebaseAuthProvider).currentUser?.uid;
  if (uid == null) throw Exception('User not signed in');
  final planId = await repo.createPerDayPlan(
    uid: uid,
    chaptersPerDay: payload.chaptersPerDay,
    startDate: payload.startDate,
  );
  await ref.read(currentPlanIdProvider.notifier).setPlanId(planId);
  return planId;
});

class CreatePlanPayload {
  CreatePlanPayload({
    required this.chaptersPerDay,
    required this.startDate,
  });

  final int chaptersPerDay;
  final DateTime startDate;
}

