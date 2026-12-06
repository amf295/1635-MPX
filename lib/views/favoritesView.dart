import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewModels/catListVM.dart';
import '../viewModels/catListState.dart';
import '../viewModels/favoritesVM.dart';
import '../widgets/loadingWidget.dart';
import '../widgets/errorStateWidget.dart';
import '../widgets/emptyStateWidget.dart';
import '../widgets/catTileWidget.dart';
import 'catDetailView.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesVM>();
    final catVm = context.watch<CatListVM>();
    final listState = catVm.state;

    final saved =
        listState.cats.where((c) => favs.ids.contains(c.id)).toList();

    Widget body;
    if (!favs.loaded || listState.status == LoadStatus.loading) {
      body = const LoadingWidget();
    } else if (listState.status == LoadStatus.error) {
      body = ErrorStateWidget(
        message: listState.errorMessage ?? 'Unknown error',
        onRetry: catVm.load,
      );
    } else if (saved.isEmpty) {
      body = const EmptyStateWidget(
          message: 'No favorites yet. Swipe right on a cat!');
    } else {
      body = ListView.separated(
        itemCount: saved.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (_, i) => CatTileWidget(
          cat: saved[i],
          isFavorite: true,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CatDetailView(cat: saved[i]),
            ),
          ),
          onFavorite: () => favs.toggle(saved[i].id),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [Icon(Icons.favorite), SizedBox(width: 8), Text('Favorites')],
        ),
      ),
      body: body,
    );
  }
}