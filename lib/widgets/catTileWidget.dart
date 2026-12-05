import 'package:flutter/material.dart';
import '../models/catModel.dart';

class CatTileWidget extends StatelessWidget {
  final CatModel cat;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const CatTileWidget({
    super.key,
    required this.cat,
    required this.isFavorite,
    required this.onTap,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) => ListTile(
        leading: cat.imageUrl != null
            ? CircleAvatar(backgroundImage: NetworkImage(cat.imageUrl!))
            : const CircleAvatar(child: Icon(Icons.pets)),
        title: Text(cat.name, maxLines: 1, overflow: TextOverflow.ellipsis),
        subtitle: Text(cat.origin ?? 'Unknown origin',
            maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: IconButton(
          tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : null),
          onPressed: onFavorite,
        ),
        onTap: onTap,
      );
}