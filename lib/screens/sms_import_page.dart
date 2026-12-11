import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/const/app_colors.dart';
import '../core/const/app_dimensions.dart';
import '../core/const/app_typography.dart';
import '../core/models/transaction.dart';
import '../core/services/native_bridge.dart';
import '../core/services/sms_import_service.dart';
import '../core/utils/app_haptics.dart';
import '../core/utils/error_handler.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_back_button.dart';
import '../widgets/sms_import_range_sheet.dart';

/// "Import from SMS": scans the inbox, lists what auto-detection recognised
/// and adds only the transactions the user confirms.
class SmsImportPage extends StatefulWidget {
  /// Only messages received from this moment on are scanned; null scans the
  /// whole inbox.
  final DateTime? since;

  const SmsImportPage({super.key, this.since});

  /// Asks which messages to scan, then opens the review screen.
  static Future<void> open(BuildContext context) async {
    final range = await pickSmsImportRange(context);
    if (range == null || !context.mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SmsImportPage(since: range.since)),
    );
  }

  @override
  State<SmsImportPage> createState() => _SmsImportPageState();
}

class _SmsImportPageState extends State<SmsImportPage>
    with WidgetsBindingObserver {
  static final _dateFormat = DateFormat('dd MMM yyyy, hh:mm a');

  bool _scanning = true;
  bool _needsPermission = false;
  bool _saving = false;
  List<Transaction> _found = const [];
  final Set<Transaction> _selected = {};

  bool get _allSelected => _selected.length == _found.length;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scan();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // The system permission dialog has no result callback, so rescan once the
  // user is back in the app and access has been granted.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed || !_needsPermission) return;
    NativeBridge.checkSmsPermission().then((granted) {
      if (!granted || !mounted) return;
      setState(() {
        _needsPermission = false;
        _scanning = true;
      });
      _scan();
    });
  }

  Future<void> _scan() async {
    try {
      final granted = await NativeBridge.checkSmsPermission();
      final found = granted
          ? await SmsImportService.scan(since: widget.since)
          : <Transaction>[];
      if (!mounted) return;
      setState(() {
        _scanning = false;
        _needsPermission = !granted;
        _found = found;
        _selected
          ..clear()
          ..addAll(found);
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _scanning = false);
      ErrorHandler.handleError(context, e,
          customMessage: AppLocalizations.of(context)!.errorProcessingData);
    }
  }

  void _toggle(Transaction tx) {
    AppHaptics.lightImpact();
    setState(() {
      if (!_selected.remove(tx)) _selected.add(tx);
    });
  }

  void _toggleAll() {
    AppHaptics.lightImpact();
    setState(() {
      if (_allSelected) {
        _selected.clear();
      } else {
        _selected.addAll(_found);
      }
    });
  }

  Future<void> _import() async {
    final l10n = AppLocalizations.of(context)!;
    final vm = context.read<TransactionViewModel>();
    // _found is newest-first; insert oldest-first to keep storage chronological.
    final chosen = _found.where(_selected.contains).toList().reversed.toList();

    AppHaptics.mediumImpact();
    setState(() => _saving = true);
    try {
      await vm.addTransactions(chosen);
      if (!mounted) return;
      ErrorHandler.showSuccessSnackBar(context, l10n.importDone(chosen.length));
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ErrorHandler.handleError(context, e,
          customMessage: l10n.errorProcessingData);
    }
  }

  double _selectedTotal({required bool income}) => _selected
      .where((t) => t.isIncome == income)
      .fold(0.0, (sum, t) => sum + t.amount);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final symbol =
        context.select<ThemeViewModel, String>((vm) => vm.currencySymbol);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          GlassAppBar(
            title: l10n.importSmsTitle,
            centerTitle: true,
            leading: const GlassBackButton(),
          ),
          ..._buildBody(l10n, symbol),
        ],
      ),
      bottomNavigationBar:
          _found.isEmpty ? null : _buildConfirmBar(context, l10n),
    );
  }

  List<Widget> _buildBody(AppLocalizations l10n, String symbol) {
    if (_scanning) return [_buildScanning(l10n)];
    if (_needsPermission) return [_buildPermissionState(l10n)];
    if (_found.isEmpty) return [_buildNothingFound(l10n)];

    return [
      SliverToBoxAdapter(child: _buildSummary(l10n, symbol)),
      SliverToBoxAdapter(child: _buildListHeader(context, l10n)),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(AppDimensions.paddingStandard, 0,
            AppDimensions.paddingStandard, AppDimensions.paddingStandard),
        sliver: SliverList.builder(
          itemCount: _found.length,
          itemBuilder: (context, i) {
            final tx = _found[i];
            return _ImportRow(
              transaction: tx,
              selected: _selected.contains(tx),
              currencySymbol: symbol,
              dateText: _dateFormat.format(tx.date),
              onToggle: () => _toggle(tx),
            );
          },
        ),
      ),
    ];
  }

  Widget _buildScanning(AppLocalizations l10n) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: AppDimensions.paddingStandard),
            Text(
              l10n.importScanning,
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall,
                fontWeight: AppTypography.fontWeightSemiBold,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermissionState(AppLocalizations l10n) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: EmptyStateView(
        icon: Icons.sms_outlined,
        title: l10n.importPermissionTitle,
        description: l10n.importPermissionDesc,
        action: FilledButton(
          onPressed: NativeBridge.requestSmsPermission,
          child: Text(l10n.grant),
        ),
      ),
    );
  }

  Widget _buildNothingFound(AppLocalizations l10n) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: EmptyStateView(
        icon: Icons.inbox_outlined,
        title: l10n.importNothingFound,
        description: l10n.importNothingFoundDesc,
      ),
    );
  }

  Widget _buildSummary(AppLocalizations l10n, String symbol) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingStandard,
          AppDimensions.paddingStandard,
          AppDimensions.paddingStandard,
          AppDimensions.paddingSmall),
      child: Row(
        children: [
          Expanded(
            child: _SummaryTile(
              label: l10n.income,
              amount: _selectedTotal(income: true),
              symbol: symbol,
              color: AppColors.accentGreen,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _SummaryTile(
              label: l10n.expense,
              amount: _selectedTotal(income: false),
              symbol: symbol,
              color: AppColors.accentRed,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListHeader(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppDimensions.paddingXStandard, AppDimensions.paddingSmall,
          AppDimensions.paddingSmall, AppDimensions.paddingXSmall),
      child: Row(
        children: [
          Expanded(
            child: Text(
              l10n.importFoundCount(_found.length),
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeSmall,
                fontWeight: AppTypography.fontWeightBold,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.6),
              ),
            ),
          ),
          TextButton(
            onPressed: _toggleAll,
            child: Text(
                _allSelected ? l10n.importDeselectAll : l10n.importSelectAll),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmBar(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          top: BorderSide(color: theme.dividerColor.withValues(alpha: 0.1)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingStandard),
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: _selected.isEmpty || _saving ? null : _import,
              child: _saving
                  ? const SizedBox.square(
                      dimension: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : Text(
                      l10n.importConfirmButton(_selected.length),
                      style: GoogleFonts.dmSans(
                        fontSize: AppTypography.fontSizeMedium,
                        fontWeight: AppTypography.fontWeightBold,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  final String label;
  final double amount;
  final String symbol;
  final Color color;

  const _SummaryTile({
    required this.label,
    required this.amount,
    required this.symbol,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusMedium),
        border: Border.all(color: color.withValues(alpha: 0.15), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: GoogleFonts.dmSans(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              NumberFormat.currency(symbol: symbol).format(amount),
              style: GoogleFonts.dmSans(
                fontSize: AppTypography.fontSizeRegular,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImportRow extends StatelessWidget {
  final Transaction transaction;
  final bool selected;
  final String currencySymbol;
  final String dateText;
  final VoidCallback onToggle;

  const _ImportRow({
    required this.transaction,
    required this.selected,
    required this.currencySymbol,
    required this.dateText,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color =
        transaction.isIncome ? AppColors.accentGreen : AppColors.accentRed;
    final amount = NumberFormat.currency(symbol: currencySymbol)
        .format(transaction.amount);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 8),
      color: color.withValues(alpha: selected ? 0.07 : 0.02),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.borderRadiusRegular),
        side: BorderSide(color: color.withValues(alpha: selected ? 0.3 : 0.1)),
      ),
      child: CheckboxListTile(
        value: selected,
        onChanged: (_) => onToggle(),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        title: Text(
          transaction.note,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.dmSans(
            fontSize: AppTypography.fontSizeMedium,
            fontWeight: AppTypography.fontWeightBold,
          ),
        ),
        subtitle: Text(
          '$dateText · ${transaction.account}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.dmSans(
            fontSize: AppTypography.fontSizeXSmall,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        secondary: Text(
          '${transaction.isIncome ? '+' : '-'}$amount',
          style: GoogleFonts.dmSans(
            fontSize: AppTypography.fontSizeMedium,
            fontWeight: AppTypography.fontWeightBold,
            color: color,
          ),
        ),
      ),
    );
  }
}
