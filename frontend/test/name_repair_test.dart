import 'package:flutter_test/flutter_test.dart';
import 'package:tamil/services/name_repair_service.dart';
import 'package:tamil/services/tamil_transliteration_service.dart';

void main() {
  group('NameRepairService.englishFor', () {
    test('restores an English name that was auto-converted to Tamil', () {
      for (final english in ['Karthik', 'selva', 'Priya', 'Ramesh Kumar']) {
        final converted = TamilTransliterationService.toTamil(english);
        expect(NameRepairService.englishFor(converted, [english]), english);
      }
    });

    test('keeps a name the user typed in Tamil', () {
      expect(NameRepairService.englishFor('அருண்', ['Karthik']), isNull);
    });

    test('ignores English names and missing candidates', () {
      expect(NameRepairService.englishFor('Karthik', ['Karthik']), isNull);
      expect(NameRepairService.englishFor('கார்த்திக்', [null, '', 'செல்வா']), isNull);
    });

    test('preferTyped falls back to the given name', () {
      final converted = TamilTransliterationService.toTamil('Karthik');
      expect(NameRepairService.preferTyped(converted, ['Karthik']), 'Karthik');
      expect(NameRepairService.preferTyped('அருண்', ['Karthik']), 'அருண்');
    });
  });
}
