import 'package:flutter/material.dart';
import 'app_assets.dart';

/// One selectable icon for a custom income/expense category: the SVG asset
/// rendered for it and the accent color it's tinted/badged with in the
/// transaction list, charts and category pickers.
///
/// [key] is the stable identifier persisted in
/// [ThemeViewModel.categoryIcons] (see theme_view_model.dart) — it survives
/// a category rename, unlike guessing the icon from the category name.
class CategoryIconOption {
  final String key;
  final String asset;
  final Color color;

  const CategoryIconOption(this.key, this.asset, this.color);
}

/// The fixed palette of icons a user can assign to a custom Income/Expense
/// category from the settings "manage items" dialog.
class CategoryIconOptions {
  CategoryIconOptions._();

  static const List<CategoryIconOption> all = [
    CategoryIconOption('food', SvgAppIcons.foodIcon, Colors.orange),
    CategoryIconOption(
        'groceries', SvgAppIcons.groceriesIcon, Colors.lightGreen),
    CategoryIconOption('transport', SvgAppIcons.transportIcon, Colors.blue),
    CategoryIconOption('fuel', SvgAppIcons.fuelIcon, Colors.amber),
    CategoryIconOption('travel', SvgAppIcons.travelIcon, Colors.cyan),
    CategoryIconOption('shopping', SvgAppIcons.shoppingIcon, Colors.purple),
    CategoryIconOption('bills', SvgAppIcons.billIcon, Colors.red),
    CategoryIconOption('rent', SvgAppIcons.rentIcon, Colors.blueGrey),
    CategoryIconOption(
        'entertainment', SvgAppIcons.entertainmentIcon, Colors.pink),
    CategoryIconOption('health', SvgAppIcons.healthIcon, Colors.green),
    CategoryIconOption('education', SvgAppIcons.educationIcon, Colors.indigo),
    CategoryIconOption(
        'maintenance', SvgAppIcons.maintenanceIcon, Colors.brown),
    CategoryIconOption(
        'insurance', SvgAppIcons.insuranceIcon, Colors.blueAccent),
    CategoryIconOption(
        'subscription', SvgAppIcons.subscriptionIcon, Colors.redAccent),
    CategoryIconOption(
        'personalCare', SvgAppIcons.personalCareIcon, Colors.pinkAccent),
    CategoryIconOption('tax', SvgAppIcons.taxIcon, Colors.deepPurple),
    CategoryIconOption('charity', SvgAppIcons.charityIcon, Colors.redAccent),
    CategoryIconOption('gift', SvgAppIcons.giftIcon, Colors.deepOrange),
    CategoryIconOption('loan', SvgAppIcons.loanIcon, Colors.indigoAccent),
    CategoryIconOption(
        'loanRepayment', SvgAppIcons.loanRepaymentIcon, Colors.blue),
    CategoryIconOption('salary', SvgAppIcons.salaryIcon, Colors.teal),
    CategoryIconOption('freelance', SvgAppIcons.freelanceIcon, Colors.amber),
    CategoryIconOption(
        'business', SvgAppIcons.businessIcon, Colors.deepOrange),
    CategoryIconOption('investment', SvgAppIcons.investmentIcon, Colors.cyan),
    CategoryIconOption('interest', SvgAppIcons.interestIcon, Colors.indigo),
    CategoryIconOption(
        'cashback', SvgAppIcons.cashbackIcon, Colors.lightBlue),
    CategoryIconOption('refund', SvgAppIcons.refundIcon, Colors.lightGreen),
    CategoryIconOption('other', SvgAppIcons.otherIcon, Colors.grey),
  ];

  static CategoryIconOption? byKey(String? key) {
    if (key == null) return null;
    for (final option in all) {
      if (option.key == key) return option;
    }
    return null;
  }
}
