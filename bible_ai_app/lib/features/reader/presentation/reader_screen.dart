import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/async_value_widget.dart';
import '../../../data/local/bible_database.dart';
import '../../../data/local/database_providers.dart';
import '../application/reader_state.dart';

class ReaderScreen extends ConsumerWidget {
  const ReaderScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selection = ref.watch(readerSelectionProvider);
    final books = ref.watch(booksProvider);
    final verses = ref.watch(chapterVersesProvider);

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: AsyncValueWidget<List<Book>>(
              value: books,
              builder: (data) {
                if (data.isEmpty) {
                  return const Text('No books available.');
                }
                final current = data.firstWhere(
                  (book) => book.id == selection.bookId,
                  orElse: () => data.first,
                );
                final int maxChapters = current.chapters > 0 ? current.chapters : 1;
                final int selectedChapter = selection.chapter.clamp(1, maxChapters);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<int>(
                            initialValue: current.id,
                            decoration: const InputDecoration(labelText: 'Book'),
                            items: [
                              for (final book in data)
                                DropdownMenuItem(
                                  value: book.id,
                                  child: Text(book.name),
                                )
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                ref.read(readerSelectionProvider.notifier).setBook(value);
                              }
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 100,
                          child: DropdownButtonFormField<int>(
                            initialValue: selectedChapter,
                            decoration: const InputDecoration(labelText: 'Chapter'),
                            items: [
                              for (int i = 1; i <= maxChapters; i++)
                                DropdownMenuItem(
                                  value: i,
                                  child: Text(i.toString()),
                                ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                ref.read(readerSelectionProvider.notifier).setChapter(value);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('Chapter ${selection.chapter} • ${current.name}'),
                        const Spacer(),
                        IconButton(
                          onPressed: selection.chapter > 1
                              ? () => ref.read(readerSelectionProvider.notifier).previousChapter()
                              : null,
                          icon: const Icon(Icons.chevron_left),
                        ),
                        IconButton(
                          onPressed: selection.chapter < current.chapters
                              ? () => ref.read(readerSelectionProvider.notifier).nextChapter(current.chapters)
                              : null,
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
          const Divider(height: 0),
          Expanded(
            child: AsyncValueWidget<List<VerseDetail>>(
              value: verses,
              builder: (data) {
                if (data.isEmpty) {
                  return const Center(child: Text('No verses found.'));
                }
                return ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  itemCount: data.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final verse = data[index];
                    return _VerseCard(detail: verse);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _VerseCard extends ConsumerWidget {
  const _VerseCard({required this.detail});

  final VerseDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${detail.verse.chapter}:${detail.verse.verse}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              detail.verse.verseText,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                IconButton(
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: detail.verse.verseText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Verse copied')),
                    );
                  },
                  icon: const Icon(Icons.copy),
                ),
                IconButton(
                  onPressed: () => ref.read(bibleDaoProvider).toggleBookmark(detail.verse.id),
                  icon: Icon(detail.bookmarked ? Icons.bookmark : Icons.bookmark_border),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => _shareVerse(context, detail.verse),
                  icon: const Icon(Icons.ios_share_outlined),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _shareVerse(BuildContext context, Verse verse) {
    Clipboard.setData(ClipboardData(text: verse.verseText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Verse copied. Share it anywhere!')),
    );
  }
}
