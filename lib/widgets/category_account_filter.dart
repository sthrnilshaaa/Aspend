import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/view_models/theme_view_model.dart';
import '../core/view_models/transaction_view_model.dart';
import '../l10n/generated/app_localizations.dart';

/// Category/account filter row shared by Home and History's sort sheets —
/// separate from Sort, which only ever reorders the same full list.
class CategoryAccountFilterRow extends StatelessWidget {
  const CategoryAccountFilterRow({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final vm = context.watch<TransactionViewModel>();
    final tvm = context.watch<ThemeViewModel>();
    final allCategories =
        {...tvm.incomeCategories, ...tvm.expenseCategories}.toList()..sort();

    return Row(
      children: [
        Expanded(
          child: DropdownButtonFormField<String?>(
            initialValue: vm.filterCategory,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.category,
              border: const OutlineInputBorder(),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.allCategories)),
              ...allCategories
                  .map((c) => DropdownMenuItem(value: c, child: Text(c))),
            ],
            onChanged: (v) =>
                context.read<TransactionViewModel>().setCategoryFilter(v),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: DropdownButtonFormField<String?>(
            initialValue: vm.filterAccount,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.account,
              border: const OutlineInputBorder(),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: [
              DropdownMenuItem(value: null, child: Text(l10n.allAccounts)),
              ...tvm.accounts
                  .map((a) => DropdownMenuItem(value: a, child: Text(a))),
            ],
            onChanged: (v) =>
                context.read<TransactionViewModel>().setAccountFilter(v),
          ),
        ),
      ],
    );
  }
}
