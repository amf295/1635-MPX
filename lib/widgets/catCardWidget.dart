import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../models/catModel.dart';

class CatCardWidget extends StatelessWidget {
  final CatModel cat;
  final double likeOpacity; // 0 to 1
  final double nopeOpacity; // 0 to 1, also controls how gray the photo is

  const CatCardWidget({
    super.key,
    required this.cat,
    this.likeOpacity = 0,
    this.nopeOpacity = 0,
  });

  /// 0 = normal color, 1 = fully black and white.
  static ColorFilter _grayFilter(double t) {
    const identity = <double>[
      1, 0, 0, 0, 0,
      0, 1, 0, 0, 0,
      0, 0, 1, 0, 0,
      0, 0, 0, 1, 0,
    ];
    const gray = <double>[
      0.2126, 0.7152, 0.0722, 0, 0,
      0.2126, 0.7152, 0.0722, 0, 0,
      0.2126, 0.7152, 0.0722, 0, 0,
      0, 0, 0, 1, 0,
    ];
    final m = List<double>.generate(
        20, (i) => identity[i] + (gray[i] - identity[i]) * t);
    return ColorFilter.matrix(m);
  }

  @override
  Widget build(BuildContext context) {
    const placeholder = Center(child: Icon(Icons.pets, size: 64));
    final double gray =
        nopeOpacity.isFinite ? nopeOpacity.clamp(0.0, 1.0).toDouble() : 0.0;

    Widget photo = cat.imageUrl != null
        ? Image.network(
            cat.imageUrl!,
            fit: BoxFit.cover,
            webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
            errorBuilder: (_, __, ___) => placeholder,
            loadingBuilder: (_, child, progress) => progress == null
                ? child
                : const Center(child: CircularProgressIndicator()),
          )
        : placeholder;

    if (gray > 0) {
      photo = ColorFiltered(colorFilter: _grayFilter(gray), child: photo);
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          photo,
          // Chrome draws the photo as a browser <img>, which Flutter filters
          // can't touch, so on web we also fade a gray wash over the photo.
          if (kIsWeb && gray > 0)
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(
                  color: Color.fromRGBO(128, 128, 128, 0.7 * gray),
                ),
              ),
            ),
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
        opacity: opacity.clamp(0.0, 1.0).toDouble(),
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