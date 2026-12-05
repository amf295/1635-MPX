import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../viewModels/catListVM.dart';
import '../viewModels/catListState.dart';
import '../viewModels/favoritesVM.dart';
import '../widgets/loadingWidget.dart';
import '../widgets/errorStateWidget.dart';
import '../widgets/swipeCardStackWidget.dart';

class CatListView extends StatefulWidget {
  const CatListView({super.key});

  @override
  State<CatListView> createState() => _CatListViewState();
}

class _CatListViewState extends State<CatListView> {
  static const _filters = {
    'hypoallergenic': 'Hypoallergenic',
    'indoor': 'Indoor',
    'childFriendly': 'Child friendly',
    'lowShedding': 'Low shedding',
  };

  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<CatListVM>().load());
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CatListVM>();
    final favs = context.watch<FavoritesVM>();
    final s = vm.state;

    // The deck is every visible cat you haven't already liked.
    final deck = s.visibleCats.where((c) => !favs.isFavorite(c.id)).toList();

    Widget body;
    if (s.status == LoadStatus.loading) {
      body = const LoadingWidget();
    } else if (s.status == LoadStatus.error) {
      body = ErrorStateWidget(
          message: s.errorMessage ?? 'Unknown error', onRetry: vm.load);
    } else if (deck.isEmpty) {
      body = Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.pets, size: 48),
          const SizedBox(height: 8),
          const Text("You're out of cats!"),
          const SizedBox(height: 12),
          FilledButton(
              onPressed: vm.resetSkipped, child: const Text('Bring back skipped cats')),
        ]),
      );
    } else {
      body = SwipeCardStackWidget(
        cats: deck,
        onLike: (cat) {
          HapticFeedback.mediumImpact();
          favs.toggle(cat.id);
        },
        onSkip: (cat) {
          HapticFeedback.lightImpact();
          vm.skip(cat.id);
        },
        onTap: (cat) {}, // detail screen comes next
      );
    }

    final showFilters =
        s.status == LoadStatus.success || s.status == LoadStatus.empty;

    return Scaffold(
      appBar: AppBar(title: const Text('Purrfect Match')),
      body: Column(
        children: [
          if (showFilters)
            SizedBox(
              height: 52,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  for (final e in _filters.entries)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                      child: FilterChip(
                        label: Text(e.value),
                        selected: s.activeFilters.contains(e.key),
                        onSelected: (_) => vm.toggleFilter(e.key),
                      ),
                    ),
                ],
              ),
            ),
          Expanded(child: body),
        ],
      ),
    );
  }
}