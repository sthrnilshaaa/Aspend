/// The parent/child arrangement of one list of categories (expense or
/// income).
///
/// Transactions keep storing a plain category name; the hierarchy lives
/// beside them as a child → parent map. That keeps every existing record
/// valid as-is and makes a sub-category nothing more than a category that
/// has a parent.
///
/// The tree is one level deep by design: a sub-category can't have
/// sub-categories of its own. Names are matched without regard to case or
/// surrounding spaces.
class CategoryTree {
  /// Normalised child name → parent name as the user typed it.
  final Map<String, String> _parentOf;

  /// Normalised parent name → its children, in list order.
  final Map<String, List<String>> _childrenOf;

  final List<String> _ordered;

  const CategoryTree._(this._parentOf, this._childrenOf, this._ordered);

  static const CategoryTree empty = CategoryTree._({}, {}, []);

  static String _norm(String name) => name.trim().toLowerCase();

  /// Builds a tree from the [categories] list and a stored child → parent
  /// map. Entries that would break the rules are ignored rather than
  /// trusted, since [parents] may come from an older version or a restored
  /// backup: a link to a category that no longer exists, a category that is
  /// its own parent, and a link that would create a second level.
  factory CategoryTree(List<String> categories, Map<String, String> parents) {
    final known = {for (final c in categories) _norm(c): c};
    final raw = <String, String>{};
    parents.forEach((child, parent) {
      final c = _norm(child), p = _norm(parent);
      if (c != p && known.containsKey(c) && known.containsKey(p)) raw[c] = p;
    });

    final parentOf = <String, String>{};
    final childrenOf = <String, List<String>>{};
    for (final category in categories) {
      final c = _norm(category);
      final p = raw[c];
      // The parent must itself be top-level, and this category must not
      // already be someone's parent.
      if (p == null || raw.containsKey(p) || raw.containsValue(c)) continue;
      parentOf[c] = known[p]!;
      childrenOf.putIfAbsent(p, () => []).add(category);
    }

    final ordered = <String>[];
    for (final category in categories) {
      if (parentOf.containsKey(_norm(category))) continue;
      ordered.add(category);
      ordered.addAll(childrenOf[_norm(category)] ?? const []);
    }
    return CategoryTree._(parentOf, childrenOf, ordered);
  }

  /// Every category, each parent immediately followed by its children.
  List<String> get ordered => List.unmodifiable(_ordered);

  String? parentOf(String category) => _parentOf[_norm(category)];

  bool isChild(String category) => _parentOf.containsKey(_norm(category));

  List<String> childrenOf(String category) =>
      List.unmodifiable(_childrenOf[_norm(category)] ?? const []);

  bool hasChildren(String category) =>
      _childrenOf[_norm(category)]?.isNotEmpty ?? false;

  /// The top-level category [category] rolls up into — itself when it has
  /// no parent. Unknown names (a category deleted since the transaction was
  /// made) are returned unchanged.
  String rootOf(String category) => parentOf(category) ?? category;

  /// [category] plus its sub-categories: what a budget or filter on it
  /// should cover.
  Set<String> expand(String category) =>
      {category, ...childrenOf(category)};

  /// True when a transaction in [transactionCategory] belongs under
  /// [selected] — the same category, or one of its sub-categories.
  bool covers(String selected, String transactionCategory) {
    final t = _norm(transactionCategory);
    final s = _norm(selected);
    return t == s || _norm(_parentOf[t] ?? '') == s;
  }

  /// Categories that [category] may be placed under: top-level ones other
  /// than itself. Empty when [category] already has children, because that
  /// would create a second level.
  List<String> eligibleParents(String? category) {
    if (category != null && hasChildren(category)) return const [];
    final self = category == null ? null : _norm(category);
    return [
      for (final c in _ordered)
        if (!_parentOf.containsKey(_norm(c)) && _norm(c) != self) c,
    ];
  }

  /// The label for pickers and lists: `Parent › Child` for a sub-category.
  String displayName(String category) {
    final parent = parentOf(category);
    return parent == null ? category : '$parent › $category';
  }
}
