import '../const/app_currencies.dart';
import '../models/transaction.dart';
import '../repositories/settings_repository.dart';
import '../services/currency_service.dart';

/// Knows which currency each wallet holds and how to express any wallet's
/// amounts in the app's base currency.
///
/// A transaction's amount is always in the currency of the wallet it was
/// made in. Anything that adds amounts from more than one wallet — the
/// total balance, budgets, charts — must add [toBase] values, or it would
/// be summing dollars and rupees as if they were the same thing.
///
/// Rates are entered by the user (the app has no network access). A rate
/// is how many units of the base currency one unit of that currency is
/// worth. A wallet with no currency set uses the base currency, so an
/// install that never touches this feature converts everything at exactly 1.
class CurrencyConverter {
  final AppCurrency base;

  /// Normalised account name → ISO currency code.
  final Map<String, String> _accountCurrency;

  /// ISO currency code → base units per one unit.
  final Map<String, double> _rates;

  CurrencyConverter({
    required this.base,
    Map<String, String> accountCurrencies = const {},
    Map<String, double> rates = const {},
  })  : _accountCurrency = {
          for (final e in accountCurrencies.entries) _norm(e.key): e.value,
        },
        _rates = {
          for (final e in rates.entries)
            if (e.value.isFinite && e.value > 0) e.key: e.value,
        };

  factory CurrencyConverter.fromSettings(SettingsRepository settings) =>
      CurrencyConverter(
        base: CurrencyService.resolveCurrency(settings),
        accountCurrencies: settings.getAccountCurrencies(),
        rates: settings.getExchangeRates(),
      );

  /// The converter every money aggregation reads. Kept current by the view
  /// models whenever settings load or change — the same pattern the app
  /// already uses for category icon overrides — so `transaction.baseAmount`
  /// works anywhere without each call site having to be handed a converter.
  static CurrencyConverter current =
      CurrencyConverter(base: AppCurrencies.fallback);

  static String _norm(String account) => account.trim().toLowerCase();

  /// The currency [account] holds: its own if one is set, else the base.
  AppCurrency currencyOf(String? account) {
    final code = account == null ? null : _accountCurrency[_norm(account)];
    return code == null ? base : AppCurrencies.byCode(code);
  }

  String symbolFor(String? account) => currencyOf(account).symbol;

  bool isForeign(String? account) => currencyOf(account).code != base.code;

  /// Base units per one unit of [code]. The base currency is always 1; a
  /// currency without a usable rate also falls back to 1 rather than
  /// dropping its wallet out of every total.
  double rateOf(String code) =>
      code == base.code ? 1.0 : (_rates[code] ?? 1.0);

  /// The stored rate for [code], or null if the user hasn't entered one.
  double? storedRate(String code) => _rates[code];

  double toBase(double amount, String? account) =>
      amount * rateOf(currencyOf(account).code);

  /// [amount] in [fromAccount]'s currency expressed in [toAccount]'s — what
  /// arrives when money is transferred between two wallets.
  double convert(double amount, String? fromAccount, String? toAccount) {
    final from = currencyOf(fromAccount).code;
    final to = currencyOf(toAccount).code;
    if (from == to) return amount;
    return amount * rateOf(from) / rateOf(to);
  }
}

extension TransactionMoney on Transaction {
  /// This transaction's amount in the base currency.
  double get baseAmount => CurrencyConverter.current.toBase(amount, account);

  /// What this transaction does to the total balance, in the base
  /// currency: positive for income, negative for spending, nothing for a
  /// transfer between the user's own wallets.
  double get baseEffect =>
      isTransfer ? 0.0 : (isIncome ? baseAmount : -baseAmount);
}
