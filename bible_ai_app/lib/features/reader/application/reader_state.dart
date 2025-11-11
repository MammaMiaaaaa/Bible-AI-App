import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/local/bible_database.dart';
import '../../../data/local/database_providers.dart';

class ReaderSelection {
  const ReaderSelection({
    required this.bookId,
    required this.chapter,
  });

  final int bookId;
  final int chapter;

  ReaderSelection copyWith({int? bookId, int? chapter}) {
    return ReaderSelection(
      bookId: bookId ?? this.bookId,
      chapter: chapter ?? this.chapter,
    );
  }
}

class ReaderSelectionNotifier extends StateNotifier<ReaderSelection> {
  ReaderSelectionNotifier() : super(const ReaderSelection(bookId: 1, chapter: 1));

  void setBook(int bookId, {int? chapter}) {
    state = ReaderSelection(bookId: bookId, chapter: chapter ?? 1);
  }

  void setChapter(int chapter) {
    state = state.copyWith(chapter: chapter);
  }

  void nextChapter(int maxChapter) {
    if (state.chapter < maxChapter) {
      setChapter(state.chapter + 1);
    }
  }

  void previousChapter() {
    if (state.chapter > 1) {
      setChapter(state.chapter - 1);
    }
  }
}

final readerSelectionProvider = StateNotifierProvider<ReaderSelectionNotifier, ReaderSelection>((ref) {
  return ReaderSelectionNotifier();
});

final booksProvider = FutureProvider<List<Book>>((ref) {
  return ref.watch(bibleDaoProvider).getBooks();
});

final chapterVersesProvider = StreamProvider.autoDispose<List<VerseDetail>>((ref) {
  final selection = ref.watch(readerSelectionProvider);
  return ref.watch(bibleDaoProvider).watchChapter(selection.bookId, selection.chapter);
});
