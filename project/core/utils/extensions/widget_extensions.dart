// core/utils/extensions/widget_extensions.dart

import 'package:flutter/material.dart';

// NOT: DebouncedGestureDetector, kendi `common/widgets` katmanında tanımlanmalı.
// Buradaki import yolu yeni projede `lib/common/widgets/debounced_gesture_detector.dart`
// olacak şekilde ayarlanmıştır.
import '../../../common/widgets/debounced_gesture_detector.dart';

extension WidgetTapExtension on Widget {
  Widget onDebounceTap(VoidCallback onTap, {Duration? duration}) {
    return DebouncedGestureDetector(
      onTap: onTap,
      debounceTime: duration ?? const Duration(milliseconds: 500),
      child: this,
    );
  }
}
