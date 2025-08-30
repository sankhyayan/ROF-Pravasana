import 'package:flutter/material.dart';
import 'scalable_char.dart';

/// HoverableText splits text into characters and lets each character
/// handle its own scaling based on mouse position.
class HoverableText extends StatefulWidget {
  const HoverableText({
    super.key,
    required this.text,
    required this.style,
  });

  final String text;
  final TextStyle? style;

  @override
  State<HoverableText> createState() => _HoverableTextState();
}

class _HoverableTextState extends State<HoverableText> {
  final GlobalKey _parentKey = GlobalKey();
  late List<GlobalKey> _charKeys;
  late List<Offset> _centers;
  Offset? _mouseLocal;

  @override
  void initState() {
    super.initState();
    _setupKeys();
  }

  @override
  void didUpdateWidget(covariant HoverableText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text.length != widget.text.length) {
      _setupKeys();
    }
  }

  void _setupKeys() {
    _charKeys = List.generate(widget.text.length, (_) => GlobalKey());
    _centers = List.filled(widget.text.length, Offset.zero);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureCenters());
  }

  void _measureCenters() {
    final parentBox = _parentKey.currentContext?.findRenderObject() as RenderBox?;
    if (parentBox == null) return;

    for (int i = 0; i < _charKeys.length; i++) {
      final box = _charKeys[i].currentContext?.findRenderObject() as RenderBox?;
      if (box == null || !box.hasSize) continue;

      final globalCenter = box.localToGlobal(box.size.center(Offset.zero));
      _centers[i] = parentBox.globalToLocal(globalCenter);
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _measureCenters());

    return MouseRegion(
      onHover: (e) => setState(() => _mouseLocal = e.localPosition),
      onExit: (_) => setState(() => _mouseLocal = null),
      child: Container(
        key: _parentKey,
        alignment: Alignment.center,
        child: Wrap(
          alignment: WrapAlignment.center,
          runAlignment: WrapAlignment.center,
          children: List.generate(widget.text.length, (i) {
            return ScalableChar(
              key: _charKeys[i],
              char: widget.text[i],
              style: widget.style,
              center: _centers[i],
              mouseLocal: _mouseLocal,
            );
          }),
        ),
      ),
    );
  }
}
