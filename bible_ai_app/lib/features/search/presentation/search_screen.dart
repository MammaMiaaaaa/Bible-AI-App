import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/widgets/async_value_widget.dart';
import '../../reader/application/reader_state.dart';
import '../application/search_providers.dart';

class SearchScreen extends HookConsumerWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController(text: ref.read(verseSearchQueryProvider));
    final results = ref.watch(verseSearchResultsProvider);

    useEffect(() {
      void listener() => ref.read(verseSearchQueryProvider.notifier).state = controller.text;
      controller.addListener(listener);
      return () => controller.removeListener(listener);
    }, [controller]);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: 'Search verses (e.g. “gembalaku”)',
                prefixIcon: Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: AsyncValueWidget<List<VerseSearchResult>>(
                value: results,
                builder: (items) {
                  if (items.isEmpty) {
                    return const Center(child: Text('Type a keyword to search.'));
                  }
                  return ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final result = items[index];
                      return ListTile(
                        title: Text('${result.bookName} ${result.chapter}:${result.verse}'),
                        subtitle: Text(result.text),
                        onTap: () {
                          ref.read(readerSelectionProvider.notifier).setBook(
                                result.bookId,
                                chapter: result.chapter,
                              );
                          context.go('/');
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
