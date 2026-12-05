import 'package:flutter/material.dart';
import '../models/catModel.dart';

class CatCardWidget extends StatelessWidget {
  final CatModel cat;
  final double likeOpacity; // 0 to 1
  final double nopeOpacity; // 0 to 1

  const CatCardWidget({
    super.key,
    required this.cat,
    this.likeOpacity = 0,
    this.nopeOpacity = 0,
  });

  @override
  Widget build(BuildContext context) {
    const placeholder = Center(child: Icon(Icons.pets, size: 64));
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (cat.imageUrl != null)
            Image.network(
              cat.imageUrl!,
              fit: BoxFit.cover,
              webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
              errorBuilder: (_, __, ___) => placeholder,
              loadingBuilder: (_, child, progress) => progress == null
                  ? child
                  : const Center(child: CircularProgressIndicator()),
            )
          else
            placeholder,
          // Dark gradient so the text is readable on any photo.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cat.name,
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(cat.origin ?? 'Unknown origin',
                      style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 4),
                  Text(cat.temperament ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ),
          Positioned(top: 24, left: 24, child: _Stamp('LIKE', Colors.green, likeOpacity)),
          Positioned(top: 24, right: 24, child: _Stamp('NOPE', Colors.red, nopeOpacity)),
        ],
      ),
    );
  }
}

class _Stamp extends StatelessWidget {
  final String text;
  final Color color;
  final double opacity;
  const _Stamp(this.text, this.color, this.opacity);

  @override
  Widget build(BuildContext context) => Opacity(
        opacity: opacity,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.black45,
            border: Border.all(color: color, width: 4),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(text,
              style: TextStyle(
                  color: color, fontSize: 28, fontWeight: FontWeight.w900)),
        ),
      );
}