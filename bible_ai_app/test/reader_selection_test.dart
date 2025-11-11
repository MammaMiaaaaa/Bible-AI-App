import 'package:bible_ai_app/features/reader/application/reader_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('changing book resets chapter to 1 by default', () {
    final notifier = ReaderSelectionNotifier();
    notifier.setChapter(5);
    notifier.setBook(2);
    expect(notifier.debugState.bookId, 2);
    expect(notifier.debugState.chapter, 1);
  });

  test('setBook accepts custom chapter', () {
    final notifier = ReaderSelectionNotifier();
    notifier.setBook(3, chapter: 4);
    expect(notifier.debugState.chapter, 4);
  });

  test('nextChapter respects max', () {
    final notifier = ReaderSelectionNotifier();
    notifier.nextChapter(1);
    expect(notifier.debugState.chapter, 1);
  });
}

extension on ReaderSelectionNotifier {
  ReaderSelection get debugState => state;
}

