import 'package:flutter_test/flutter_test.dart';
import 'package:myteam_multiplepage_website/utils/validators.dart';

void main() {
  group('Validators.required', () {
    test('rejects null, empty and blank values', () {
      for (final value in [null, '', '   ', '\n']) {
        expect(Validators.required(value), Validators.requiredMessage, reason: 'value: "$value"');
      }
    });

    test('accepts any non-blank text', () {
      expect(Validators.required('Ada'), isNull);
    });
  });

  group('Validators.email', () {
    test('asks for a value first', () {
      expect(Validators.email(''), Validators.requiredMessage);
    });

    test('accepts well formed addresses', () {
      for (final email in ['jane@example.com', 'jane.doe+team@mail.example.co.uk', ' padded@example.org ']) {
        expect(Validators.email(email), isNull, reason: email);
      }
    });

    test('rejects malformed addresses', () {
      for (final email in [
        'jane',
        'jane@',
        '@example.com',
        'jane@example',
        'jane@@example.com',
        'jane doe@example.com',
      ]) {
        expect(Validators.email(email), Validators.invalidEmailMessage, reason: email);
      }
    });
  });
}
