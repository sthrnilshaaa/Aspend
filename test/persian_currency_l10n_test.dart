import 'dart:ui';

import 'package:aspends_tracker/core/const/app_currencies.dart';
import 'package:aspends_tracker/core/utils/currency_converter.dart';
import 'package:aspends_tracker/core/utils/voice_parser.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Persian language and Iran currencies (Issue #4)', () {
    test('AppCurrencies includes Iranian Rial (IRR) and Toman (IRT)', () {
      final irr = AppCurrencies.byCode('IRR');
      final irt = AppCurrencies.byCode('IRT');

      expect(irr.code, 'IRR');
      expect(irr.symbol, '﷼');
      expect(irr.name, 'Iranian Rial');
      expect(irr.flag, '🇮🇷');

      expect(irt.code, 'IRT');
      expect(irt.symbol, 'تومان');
      expect(irt.name, 'Iranian Toman');
      expect(irt.flag, '🇮🇷');

      expect(AppCurrencies.all, containsAll([irr, irt]));
    });

    test('CurrencyConverter converts between IRR and IRT wallets', () {
      final converter = CurrencyConverter(
        base: AppCurrencies.irr,
        accountCurrencies: const {'Toman Wallet': 'IRT'},
        rates: const {'IRT': 10.0},
      );

      expect(converter.toBase(50000, 'Toman Wallet'), 500000);
      expect(converter.convert(100000, null, 'Toman Wallet'), 10000);
    });

    test('AppLocalizations supports Persian (fa)', () {
      const locale = Locale('fa');
      expect(AppLocalizations.supportedLocales, contains(locale));
      expect(AppLocalizations.delegate.isSupported(locale), isTrue);

      final l10n = lookupAppLocalizations(locale);
      expect(l10n.localeName, 'fa');
      expect(l10n.currency, 'ارز');
      expect(l10n.language, 'زبان');
    });

    test('VoiceParser recognizes Persian income and expense keywords', () {
      final income = VoiceParser.parse('دریافت 500000 حقوق');
      expect(income.amount, 500000);
      expect(income.isIncome, isTrue);

      final expense = VoiceParser.parse('پرداخت 25000 خرید');
      expect(expense.amount, 25000);
      expect(expense.isIncome, isFalse);
    });
  });
}
