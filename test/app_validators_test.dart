import 'package:flutter_test/flutter_test.dart';
import 'package:pukaar_assessment/app/core/utils/app_validators.dart';

void main() {
  group('AppValidators Tests', () {
    test('email validator returns error on empty input', () {
      expect(AppValidators.email(''), 'Please enter your email');
      expect(AppValidators.email(null), 'Please enter your email');
    });

    test('email validator returns error on invalid formatting', () {
      expect(
        AppValidators.email('invalid-email'),
        'Please enter a valid email',
      );
      expect(AppValidators.email('test@.com'), 'Please enter a valid email');
    });

    test('email validator returns null on valid email', () {
      expect(AppValidators.email('test@example.com'), null);
    });

    test('number validator catches empty and invalid inputs', () {
      expect(AppValidators.number('', 'Empty!'), 'Empty!');
      expect(AppValidators.number('abc', 'Empty!'), 'Must be a valid number');
    });

    test('number validator catches negative inputs', () {
      expect(AppValidators.number('-5', 'Empty!'), 'Cannot be negative');
    });

    test('number validator returns null on valid inputs', () {
      expect(AppValidators.number('100', 'Empty!'), null);
      expect(AppValidators.number('0', 'Empty!'), null);
    });
  });
}
