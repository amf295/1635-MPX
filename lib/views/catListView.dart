import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewModels/catListVM.dart';
import '../viewModels/catListState.dart';
import '../viewModels/favoritesVM.dart';
import '../widgets/loadingWidget.dart';
import '../widgets/errorStateWidget.dart';
import '../widgets/swipeCardStackWidget.dart';
import '../widgets/animatedHeartWidget.dart';
import '../widgets/animatedXWidget.dart';
import 'catDetailView.dart';
import 'package:flutter/services.dart';

class CatListView extends StatefulWidget {
  const CatListView({super.key});

  @override
  State<CatListView> createState() => _CatListViewState();
}

class _CatListViewState extends State<CatListView> {
  int _burst = 0; // each increase plays the heart animation once
  int _skipBurst = 0; // each increase plays the X animation once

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
    final deck = s.deckFor(favs.ids);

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
              onPressed: vm.resetSkipped,
              child: const Text('Bring back skipped cats')),
        ]),
      );
    } else {
      body = SwipeCardStackWidget(
        cats: deck,
        onLike: (cat) {
          HapticFeedback.mediumImpact();
          favs.toggle(cat.id);
          setState(() => _burst++); // play the heart animation
        },
        onSkip: (cat) {
          HapticFeedback.lightImpact();
          vm.skip(cat.id);
          setState(() => _skipBurst++); // play the X animation
        },
        onTap: (cat) => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CatDetailView(cat: cat)),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Purrfect Match')),
      body: Stack(
        children: [
          body,
          // Animations float over everything and ignore touches.
          Positioned.fill(
            child: IgnorePointer(child: AnimatedHeartWidget(trigger: _burst)),
          ),
          Positioned.fill(
            child: IgnorePointer(child: AnimatedXWidget(trigger: _skipBurst)),
          ),
        ],
      ),
    );
  }
}