import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/local/database_providers.dart';

final verseSearchQueryProvider = StateProvider<String>((ref) => '');

final verseSearchResultsProvider = FutureProvider.autoDispose<List<VerseSearchResult>>((ref) async {
  final query = ref.watch(verseSearchQueryProvider);
  if (query.trim().isEmpty) {
    return [];
  }
  final rows = await ref.watch(bibleDaoProvider).searchVerses(query.trim());
  return rows
      .map(
        (row) => VerseSearchResult(
          id: row['id'] as int,
          bookId: row['book_id'] as int,
          bookName: row['book_name'] as String,
          chapter: row['chapter'] as int,
          verse: row['verse'] as int,
          text: row['text'] as String,
        ),
      )
      .toList();
});

class VerseSearchResult {
  VerseSearchResult({
    required this.id,
    required this.bookId,
    required this.bookName,
    required this.chapter,
    required this.verse,
    required this.text,
  });

  final int id;
  final int bookId;
  final String bookName;
  final int chapter;
  final int verse;
  final String text;
}

