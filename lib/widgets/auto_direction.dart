import 'package:flutter/widgets.dart';
import 'package:planetxt/utils/text_direction.dart';

/// Lays [child] out in the direction of the paragraph [text]: a line that
/// starts in Persian is right-aligned, with its bullet or checkbox on the
/// right, even in an app shown left to right.
class AutoDirection extends StatelessWidget {
  final String text;
  final Widget child;

  const AutoDirection({super.key, required this.text, required this.child});

  @override
  Widget build(BuildContext context) {
    final direction = paragraphDirectionOf(text);
    if (direction == null) return child;
    return Directionality(textDirection: direction, child: child);
  }
}
