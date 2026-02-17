import 'package:flutter/material.dart';

final class DebouncedGestureDetector extends StatefulWidget {
  const DebouncedGestureDetector({
    super.key,
    required this.child,
    required this.onTap,
    this.debounceTime = const Duration(milliseconds: 500),
    this.behavior,
  });

  final Widget child;
  final VoidCallback onTap;
  final Duration debounceTime;
  final HitTestBehavior? behavior;

  @override
  State<DebouncedGestureDetector> createState() =>
      _DebouncedGestureDetectorState();
}

class _DebouncedGestureDetectorState extends State<DebouncedGestureDetector> {
  int _lastTapTime = 0;

  void _handleTap() {
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - _lastTapTime < widget.debounceTime.inMilliseconds) {
      return;
    }
    _lastTapTime = now;
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: widget.behavior ?? HitTestBehavior.opaque,
      onTap: _handleTap,
      child: widget.child,
    );
  }
}
