import 'package:flutter_test/flutter_test.dart';
import 'package:test_login/email_validator.dart';


void main() {
  group('EmailValidator', () {
    test('Email valid returns true', () {
      expect(EmailValidator.isValid('test@example.com'), isTrue);
    });

    test('Email invalid returns false', () {
      expect(EmailValidator.isValid('invalid-email'), isFalse);
      expect(EmailValidator.isValid('test@.com'), isFalse);
    });

    test('Email kosong returns false', () {
      expect(EmailValidator.isValid(''), isFalse);
      expect(EmailValidator.isValid(null), isFalse);
    });
  });
}