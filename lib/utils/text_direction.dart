import 'package:flutter/painting.dart';
import 'package:intl/intl.dart' as intl;

/// The base direction the Unicode bidi algorithm gives a paragraph of
/// [text]: that of its first letter with a direction of its own, so a line
/// that starts in Persian, Arabic or Hebrew reads right to left whatever
/// the app's language. Null when no letter has one, such as for a time or
/// a number: the surrounding direction holds.
TextDirection? paragraphDirectionOf(String text) {
  if (intl.Bidi.startsWithRtl(text)) return TextDirection.rtl;
  if (intl.Bidi.startsWithLtr(text)) return TextDirection.ltr;
  return null;
}

/// The direction most of [text]'s words are written in, for a text field:
/// it has a single direction for all its paragraphs. Null when no word has
/// a direction of its own.
TextDirection? documentDirectionOf(String text) {
  final estimate = intl.Bidi.estimateDirectionOfText(text);
  if (estimate == intl.TextDirection.RTL) return TextDirection.rtl;
  if (estimate == intl.TextDirection.LTR) return TextDirection.ltr;
  return null;
}
