import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/catModel.dart';
import '../viewModels/favoritesVM.dart';

class CatDetailView extends StatelessWidget {
  final CatModel cat;
  const CatDetailView({super.key, required this.cat});

  @override
  Widget build(BuildContext context) {
    final favs = context.watch<FavoritesVM>();
    final isFav = favs.isFavorite(cat.id);
    final theme = Theme.of(context);
    final traits = (cat.temperament ?? '')
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(cat.name),
        actions: [
          IconButton(
            tooltip: isFav ? 'Remove from favorites' : 'Add to favorites',
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
            onPressed: () => favs.toggle(cat.id),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              height: 300,
              width: double.infinity,
              child: cat.imageUrl != null
                  ? Image.network(
                      cat.imageUrl!,
                      fit: BoxFit.cover,
                      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                      errorBuilder: (_, __, ___) =>
                          const Center(child: Icon(Icons.pets, size: 64)),
                      loadingBuilder: (_, child, progress) => progress == null
                          ? child
                          : const Center(child: CircularProgressIndicator()),
                    )
                  : const Center(child: Icon(Icons.pets, size: 64)),
            ),
          ),
          const SizedBox(height: 16),
          Text(cat.name,
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              _InfoChip(Icons.public, cat.origin ?? 'Unknown origin'),
              _InfoChip(
                  Icons.favorite_outline,
                  cat.lifeSpan != null
                      ? '${cat.lifeSpan} years'
                      : 'Lifespan unknown'),
              _InfoChip(
                  Icons.monitor_weight_outlined,
                  cat.weightMetric != null
                      ? '${cat.weightMetric} kg'
                      : 'Weight unknown'),
              if (cat.hypoallergenic)
                const _InfoChip(Icons.spa, 'Hypoallergenic'),
              if (cat.indoor) const _InfoChip(Icons.home, 'Indoor'),
            ],
          ),
          if (traits.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('Traits', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [for (final t in traits) Chip(label: Text(t))],
            ),
          ],
          const SizedBox(height: 16),
          Text('About', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(cat.description ?? 'No description available.'),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip(this.icon, this.text);

  @override
  Widget build(BuildContext context) => Chip(
        avatar: Icon(icon, size: 18),
        label: Text(text),
      );
}