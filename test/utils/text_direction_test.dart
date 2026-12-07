import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planetxt/utils/text_direction.dart';

void main() {
  group('paragraphDirectionOf', () {
    test('follows the first letter with a direction (#7)', () {
      expect(paragraphDirectionOf('تست نگارش واژگان English در بین جملات'),
          TextDirection.rtl);
      expect(paragraphDirectionOf('Meet علی at noon'), TextDirection.ltr);
    });

    test('skips markdown, digits and punctuation before the first letter', () {
      expect(paragraphDirectionOf('**۱۲** [پیوند](https://example.org)'),
          TextDirection.rtl);
      expect(paragraphDirectionOf('12:30 - שלום'), TextDirection.rtl);
    });

    test('is null without a letter that has a direction', () {
      expect(paragraphDirectionOf('12:30 - 42 !'), isNull);
      expect(paragraphDirectionOf(''), isNull);
    });
  });

  group('documentDirectionOf', () {
    test('goes right to left when most words are Persian', () {
      expect(
          documentDirectionOf('## Notes\nتست نگارش واژگان English در بین'),
          TextDirection.rtl);
    });

    test('stays left to right when most words are English', () {
      expect(documentDirectionOf('## Notes\nbuy milk, then call علی'),
          TextDirection.ltr);
    });

    test('is null without words that have a direction', () {
      expect(documentDirectionOf('## \n- [ ] '), isNull);
    });
  });
}
