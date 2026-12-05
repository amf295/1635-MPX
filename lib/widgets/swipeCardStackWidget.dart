import 'package:flutter/material.dart';
import '../models/catModel.dart';
import 'catCardWidget.dart';

class SwipeCardStackWidget extends StatefulWidget {
  final List<CatModel> cats; // first item is the top card
  final ValueChanged<CatModel> onLike;
  final ValueChanged<CatModel> onSkip;
  final ValueChanged<CatModel> onTap;

  const SwipeCardStackWidget({
    super.key,
    required this.cats,
    required this.onLike,
    required this.onSkip,
    required this.onTap,
  });

  @override
  State<SwipeCardStackWidget> createState() => _SwipeCardStackWidgetState();
}

class _SwipeCardStackWidgetState extends State<SwipeCardStackWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  Animation<Offset>? _anim;
  Offset _drag = Offset.zero;
  bool _animating = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 250))
      ..addListener(() {
        final a = _anim;
        if (a != null) setState(() => _drag = a.value);
      });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _animateTo(Offset target) async {
    _anim = Tween<Offset>(begin: _drag, end: target)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _animating = true;
    await _ctrl.forward(from: 0);
    _animating = false;
  }

  /// Fly the top card off screen, then tell the parent.
  Future<void> _fling(bool like, double width) async {
    if (_animating || widget.cats.isEmpty) return;
    final cat = widget.cats.first;
    await _animateTo(Offset((like ? 1 : -1) * width * 1.5, _drag.dy));
    if (!mounted) return;
    setState(() => _drag = Offset.zero);
    like ? widget.onLike(cat) : widget.onSkip(cat);
  }

  void _onDragEnd(double width) {
    if (_animating) return;
    if (_drag.dx.abs() > width * 0.3) {
      _fling(_drag.dx > 0, width);
    } else {
      _animateTo(Offset.zero); // spring back
    }
  }

  Widget _card(CatModel cat, int depth, double width) {
    if (depth > 0) {
      // Cards behind the top one are smaller and shifted down a bit.
      return Positioned.fill(
        key: ValueKey(cat.id),
        child: Transform.translate(
          offset: Offset(0, 12.0 * depth),
          child: Transform.scale(
            scale: 1 - 0.05 * depth,
            child: CatCardWidget(cat: cat),
          ),
        ),
      );
    }
    final progress = (_drag.dx / (width * 0.3)).clamp(-1.0, 1.0).toDouble();
    return Positioned.fill(
      key: ValueKey(cat.id),
      child: GestureDetector(
        onPanUpdate: (d) {
          if (!_animating) setState(() => _drag += d.delta);
        },
        onPanEnd: (_) => _onDragEnd(width),
        onTap: () => widget.onTap(cat),
        child: Transform.translate(
          offset: _drag,
          child: Transform.rotate(
            angle: _drag.dx / width * 0.35,
            child: CatCardWidget(
              cat: cat,
              likeOpacity: progress > 0 ? progress : 0,
              nopeOpacity: progress < 0 ? -progress : 0,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final width = c.maxWidth;
      final visible = widget.cats.take(3).toList();
      return Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: Stack(
                children: [
                  // Draw the back cards first so the top card is last (on top).
                  for (int i = visible.length - 1; i >= 0; i--)
                    _card(visible[i], i, width),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton.filledTonal(
                  iconSize: 32,
                  tooltip: 'Skip',
                  onPressed: () => _fling(false, width),
                  icon: const Icon(Icons.close, color: Colors.red),
                ),
                const SizedBox(width: 32),
                IconButton.filledTonal(
                  iconSize: 32,
                  tooltip: 'Like',
                  onPressed: () => _fling(true, width),
                  icon: const Icon(Icons.favorite, color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}