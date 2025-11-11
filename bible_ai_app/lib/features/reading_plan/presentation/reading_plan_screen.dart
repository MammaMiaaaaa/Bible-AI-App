import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/widgets/async_value_widget.dart';
import '../../../data/repositories/reading_plan_repository.dart';
import '../../../data/repositories/repository_providers.dart';
import '../../../models/reading_plan.dart';
import '../application/reading_plan_providers.dart';

class ReadingPlanScreen extends ConsumerStatefulWidget {
  const ReadingPlanScreen({super.key});

  @override
  ConsumerState<ReadingPlanScreen> createState() => _ReadingPlanScreenState();
}

class _ReadingPlanScreenState extends ConsumerState<ReadingPlanScreen> {
  int chaptersPerDay = 3;
  DateTime startDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final planId = ref.watch(currentPlanIdProvider);
    final days = ref.watch(readingPlanDaysProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reading Plan', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Create plan', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Chapters per day'),
                              Slider(
                                value: chaptersPerDay.toDouble(),
                                min: 1,
                                max: 6,
                                label: chaptersPerDay.toString(),
                                divisions: 5,
                                onChanged: (value) => setState(() {
                                  chaptersPerDay = value.toInt();
                                }),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            const Text('Start date'),
                            Text(DateFormat('dd MMM').format(startDate)),
                            TextButton(
                              onPressed: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: startDate,
                                  firstDate: DateTime.now().subtract(const Duration(days: 30)),
                                  lastDate: DateTime.now().add(const Duration(days: 365)),
                                );
                                if (picked != null) {
                                  setState(() => startDate = picked);
                                }
                              },
                              child: const Text('Change'),
                            ),
                          ],
                        )
                      ],
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () async {
                        await ref.read(createPlanProvider(CreatePlanPayload(
                          chaptersPerDay: chaptersPerDay,
                          startDate: startDate,
                        )).future);
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Plan generated & synced')),
                        );
                      },
                      icon: const Icon(Icons.flag),
                      label: const Text('Generate plan'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            planId.when(
              data: (id) {
                if (id == null) return const Text('Create a plan to start tracking.');
                return Expanded(
                  child: AsyncValueWidget<List<ReadingPlanDay>>(
                    value: days,
                    builder: (items) {
                      if (items.isEmpty) {
                        return const Center(child: Text('Plan exists but no days downloaded yet.'));
                      }
                      return ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final day = items[index];
                          return _PlanDayTile(planId: id, day: day);
                        },
                      );
                    },
                  ),
                );
              },
              loading: () => const Expanded(child: Center(child: CircularProgressIndicator())),
              error: (err, _) => Text(err.toString()),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlanDayTile extends ConsumerWidget {
  const _PlanDayTile({required this.planId, required this.day});

  final String planId;
  final ReadingPlanDay day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = ref.watch(firebaseAuthProvider).currentUser?.uid;
    final repo = ref.watch(readingPlanRepositoryProvider);
    return ListTile(
      tileColor: day.done ? Colors.green.withOpacity(0.1) : null,
      leading: Checkbox(
        value: day.done,
        onChanged: uid == null
            ? null
            : (_) async {
                await repo.toggleDay(
                  uid: uid,
                  planId: planId,
                  day: day,
                );
              },
      ),
      title: Text(day.date),
      subtitle: Text(day.chapters.join(', ')),
      trailing: day.done ? const Icon(Icons.check_circle, color: Colors.green) : null,
    );
  }
}
