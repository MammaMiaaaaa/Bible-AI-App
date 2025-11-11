import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../core/widgets/async_value_widget.dart';
import '../../../data/repositories/repository_providers.dart';
import '../../../models/devotional.dart';
import '../../../services/notification_service.dart';
import '../application/devotional_providers.dart';

class DevotionalScreen extends HookConsumerWidget {
  const DevotionalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final devotional = ref.watch(todayDevotionalProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Renungan Hari Ini', style: Theme.of(context).textTheme.headlineSmall),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.notifications_active_outlined),
                  tooltip: 'Atur pengingat 06:00 WIB',
                  onPressed: () async {
                    final notif = ref.read(notificationServiceProvider);
                    await notif.init();
                    await notif.scheduleDailyDevotionalReminder();
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pengingat harian diaktifkan')));
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: AsyncValueWidget<DevotionalEntry?>(
                value: devotional,
                builder: (entry) {
                  if (entry == null) {
                    return const Center(child: Text('Belum ada renungan untuk hari ini.'));
                  }
                  return _DevotionalView(entry: entry);
                },
              ),
            ),
            FilledButton.icon(
              onPressed: () => _showGenerationSheet(context, ref),
              icon: const Icon(Icons.auto_awesome),
              label: const Text('Minta Renungan Baru'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showGenerationSheet(BuildContext context, WidgetRef ref) async {
    final verseRefController = TextEditingController();
    final verseTextController = TextEditingController();
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Generate dengan ayat pilihanmu', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              TextField(
                controller: verseRefController,
                decoration: const InputDecoration(labelText: 'Referensi ayat (contoh: Mazmur 23:1)'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: verseTextController,
                minLines: 2,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Teks ayat'),
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () async {
                  final refText = verseRefController.text.trim();
                  final verseText = verseTextController.text.trim();
                  if (refText.isEmpty || verseText.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lengkapi ayat terlebih dahulu')));
                    return;
                  }
                  Navigator.of(context).pop();
                  await ref.read(devotionalGenerationProvider(DevotionalGenerationRequest(
                    verseRef: refText,
                    verseText: verseText,
                  )).future);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Permintaan renungan dikirim')),
                  );
                },
                child: const Text('Kirim'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }
}

class _DevotionalView extends StatelessWidget {
  const _DevotionalView({required this.entry});

  final DevotionalEntry entry;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(entry.title, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(entry.verseRef, style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: 8),
                Text(entry.verseText),
              ],
            ),
          ),
        ),
        _DevotionalSection(title: 'Key Message', body: entry.keyMessage),
        _DevotionalSection(title: 'Application', body: entry.application),
        _DevotionalSection(title: 'Encouragement', body: entry.encouragement),
        _DevotionalSection(title: 'Prayer', body: entry.prayer),
      ],
    );
  }
}

class _DevotionalSection extends StatelessWidget {
  const _DevotionalSection({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(body),
          ],
        ),
      ),
    );
  }
}
