import 'package:flutter_test/flutter_test.dart';
import 'package:mini_project_auth_ui_app/core/validators.dart';

void main() {
  group('AppValidators.requiredField & fullName', () {
    test('rejects null, empty, and whitespace-only values', () {
      expect(AppValidators.requiredField(null), isNotNull);
      expect(AppValidators.requiredField(''), isNotNull);
      expect(AppValidators.requiredField('   '), isNotNull);
      expect(AppValidators.fullName(null), isNotNull);
      expect(AppValidators.fullName('   '), isNotNull);
    });

    test('accepts English and Khmer full names', () {
      expect(AppValidators.requiredField('Demo User'), isNull);
      expect(AppValidators.requiredField('ជួប គន្ធឫទ្ធិ'), isNull);
      expect(AppValidators.fullName('Choub Khunrithy'), isNull);
      expect(AppValidators.fullName('ជួប គន្ធឫទ្ធិ'), isNull);
    });
  });

  group('AppValidators.email', () {
    test('rejects empty and malformed emails', () {
      expect(AppValidators.email(null), isNotNull);
      expect(AppValidators.email(''), isNotNull);
      expect(AppValidators.email('not-an-email'), isNotNull);
      expect(AppValidators.email('user@'), isNotNull);
      expect(AppValidators.email('@example.com'), isNotNull);
      expect(AppValidators.email('user@example'), isNotNull);
    });

    test('accepts valid emails (with surrounding whitespace)', () {
      expect(AppValidators.email('demo@example.com'), isNull);
      expect(AppValidators.email('  user.name+1@sub.domain.co  '), isNull);
    });
  });

  group('AppValidators.password', () {
    test('rejects empty, short, letters-only, or numbers-only passwords', () {
      expect(AppValidators.password(null), isNotNull);
      expect(AppValidators.password(''), isNotNull);
      expect(AppValidators.password('abc1234'), isNotNull); // 7 chars
      expect(AppValidators.password('abcdefgh'), isNotNull); // no numbers
      expect(AppValidators.password('12345678'), isNotNull); // no letters
    });

    test('accepts passwords with >= 8 chars, letters, and numbers', () {
      expect(AppValidators.password('Password123'), isNull);
      expect(AppValidators.password('abc12345'), isNull);
    });
  });

  group('AppValidators.confirmPassword', () {
    test('rejects empty or non-matching confirmation', () {
      expect(AppValidators.confirmPassword(null, 'Password123'), isNotNull);
      expect(AppValidators.confirmPassword('', 'Password123'), isNotNull);
      expect(
        AppValidators.confirmPassword('Password124', 'Password123'),
        isNotNull,
      );
    });

    test('accepts matching confirmation', () {
      expect(
        AppValidators.confirmPassword('Password123', 'Password123'),
        isNull,
      );
    });
  });

  group('AppValidators.verificationCode', () {
    test('rejects empty, non-6-digit, or non-numeric codes', () {
      expect(AppValidators.verificationCode(null), isNotNull);
      expect(AppValidators.verificationCode(''), isNotNull);
      expect(AppValidators.verificationCode('12345'), isNotNull);
      expect(AppValidators.verificationCode('1234567'), isNotNull);
      expect(AppValidators.verificationCode('12345a'), isNotNull);
    });

    test('accepts 6-digit code', () {
      expect(AppValidators.verificationCode('123456'), isNull);
      expect(AppValidators.verificationCode(' 123456 '), isNull);
    });
  });
}
