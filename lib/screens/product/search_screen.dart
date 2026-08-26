import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/product.dart';
import 'product_result_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  final FocusNode _focusNode = FocusNode();

  String _query = '';
  String _activeCategory = 'All';

  final List<String> _categories = [
    'All',
    'Snacks',
    'Beverages',
    'Dairy',
    'Bakery',
    'Frozen',
  ];

  final List<String> _recentSearches = [
    'Banana Chips',
    'Peanuts',
    'Organic Nut Mix',
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        FocusScope.of(context).requestFocus(_focusNode);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // ============================================================
  // THEME HELPERS
  // ============================================================

  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  Color get _background =>
      _isDark ? AppColors.darkBackground : AppColors.background;

  Color get _surface =>
      _isDark ? AppColors.darkSurface : AppColors.surface;

  Color get _textPrimary =>
      _isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;

  Color get _textSecondary =>
      _isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;

  Color get _border =>
      _isDark ? AppColors.darkBorder : AppColors.border;

  // ============================================================
  // FILTER PRODUCTS
  // ============================================================

  List<Product> get _filteredProducts {
    final products = Product.dummyList();

    final query = _query.trim().toLowerCase();

    return products.where((product) {
      final productName = product.productName.toLowerCase();
      final brand = product.brand.toLowerCase();
      final category = product.category?.toLowerCase() ?? '';
      final ingredients = product.ingredients?.toLowerCase() ?? '';

      final matchesSearch =
          query.isEmpty ||
          productName.contains(query) ||
          brand.contains(query) ||
          category.contains(query) ||
          ingredients.contains(query);

      final matchesCategory =
          _activeCategory == 'All' ||
          _productMatchesCategory(product, _activeCategory);

      return matchesSearch && matchesCategory;
    }).toList();
  }

  // ============================================================
  // CATEGORY MATCHING
  // ============================================================

  bool _productMatchesCategory(
    Product product,
    String selectedCategory,
  ) {
    final category = product.category?.toLowerCase() ?? '';
    final name = product.productName.toLowerCase();
    final ingredients = product.ingredients?.toLowerCase() ?? '';

    switch (selectedCategory) {
      case 'Snacks':
        return category.contains('snack') ||
            category.contains('confection') ||
            name.contains('chip') ||
            name.contains('peanut') ||
            name.contains('nut') ||
            name.contains('snack');

      case 'Beverages':
        return category.contains('beverage') ||
            category.contains('drink') ||
            name.contains('juice') ||
            name.contains('water') ||
            name.contains('cola') ||
            name.contains('coffee') ||
            name.contains('tea');

      case 'Dairy':
        return category.contains('dairy') ||
            name.contains('milk') ||
            name.contains('cheese') ||
            name.contains('yogurt') ||
            name.contains('butter');

      case 'Bakery':
        return category.contains('bakery') ||
            name.contains('bread') ||
            name.contains('cake') ||
            name.contains('biscuit') ||
            name.contains('cookie') ||
            ingredients.contains('wheat flour');

      case 'Frozen':
        return category.contains('frozen') ||
            name.contains('ice cream') ||
            name.contains('frozen');

      default:
        return true;
    }
  }

  // ============================================================
  // SEARCH
  // ============================================================

  void _onSearchChanged(String value) {
    setState(() {
      _query = value;
    });
  }

  // ============================================================
  // CLEAR SEARCH
  // ============================================================

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _query = '';
    });

    FocusScope.of(context).requestFocus(_focusNode);
  }

  // ============================================================
  // RECENT SEARCH
  // ============================================================

  void _useRecentSearch(String term) {
    _searchController.text = term;

    setState(() {
      _query = term;
    });

    FocusScope.of(context).requestFocus(_focusNode);
  }

  // ============================================================
  // CATEGORY
  // ============================================================

  void _selectCategory(String category) {
    setState(() {
      _activeCategory = category;
    });
  }

  // ============================================================
  // OPEN PRODUCT
  // ============================================================

  void _openProduct(Product product) {
    FocusScope.of(context).unfocus();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProductResultScreen(
          product: product,
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final results = _filteredProducts;

    final bool hasSearch = _query.trim().isNotEmpty;
    final bool hasActiveCategory = _activeCategory != 'All';

    final bool showRecent =
        !hasSearch && !hasActiveCategory;

    return Scaffold(
      backgroundColor: _background,

      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _textPrimary,
        elevation: 0,
        surfaceTintColor: Colors.transparent,

        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: _textPrimary,
          ),
          onPressed: () {
            Navigator.of(context).maybePop();
          },
        ),

        title: Text(
          'Search Products',
          style: TextStyle(
            color: _textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // ====================================================
            // SEARCH BAR
            // ====================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                8,
                16,
                12,
              ),
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                ),
                decoration: BoxDecoration(
                  color: _surface,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: _border,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      color: _textSecondary,
                      size: 21,
                    ),

                    const SizedBox(width: 9),

                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        focusNode: _focusNode,
                        onChanged: _onSearchChanged,
                        textInputAction: TextInputAction.search,

                        decoration: InputDecoration(
                          hintText:
                              'Search products or brands',
                          hintStyle: TextStyle(
                            color: _textSecondary,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),

                        style: TextStyle(
                          fontSize: 14,
                          color: _textPrimary,
                        ),
                      ),
                    ),

                    if (_query.isNotEmpty)
                      IconButton(
                        onPressed: _clearSearch,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        icon: Icon(
                          Icons.close_rounded,
                          color: _textSecondary,
                          size: 19,
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // ====================================================
            // CATEGORY CHIPS
            // ====================================================

            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                itemCount: _categories.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = _categories[index];

                  final bool selected =
                      category == _activeCategory;

                  return GestureDetector(
                    onTap: () => _selectCategory(category),
                    child: AnimatedContainer(
                      duration:
                          const Duration(milliseconds: 180),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primary
                            : _surface,
                        borderRadius:
                            BorderRadius.circular(20),
                        border: Border.all(
                          color: selected
                              ? AppColors.primary
                              : _border,
                        ),
                      ),
                      child: Text(
                        category,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: selected
                              ? Colors.white
                              : _textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 14),

            // ====================================================
            // RESULTS
            // ====================================================

            Expanded(
              child: showRecent
                  ? _EmptySearchState(
                      recentSearches: _recentSearches,
                      onTapRecent: _useRecentSearch,
                    )
                  : results.isEmpty
                      ? _NoResultsState(
                          query: _query,
                          category: _activeCategory,
                        )
                      : Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(
                                16,
                                0,
                                16,
                                10,
                              ),
                              child: Text(
                                '${results.length} product${results.length == 1 ? '' : 's'} found',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: _textSecondary,
                                ),
                              ),
                            ),

                            Expanded(
                              child: ListView.separated(
                                keyboardDismissBehavior:
                                    ScrollViewKeyboardDismissBehavior
                                        .onDrag,
                                padding:
                                    const EdgeInsets.fromLTRB(
                                  16,
                                  0,
                                  16,
                                  24,
                                ),
                                itemCount: results.length,
                                separatorBuilder:
                                    (_, __) =>
                                        const SizedBox(height: 12),
                                itemBuilder:
                                    (context, index) {
                                  final product =
                                      results[index];

                                  return _SearchResultTile(
                                    product: product,
                                    onTap: () =>
                                        _openProduct(product),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================================
// EMPTY SEARCH
// ==================================================================

class _EmptySearchState extends StatelessWidget {
  final List<String> recentSearches;
  final ValueChanged<String> onTapRecent;

  const _EmptySearchState({
    required this.recentSearches,
    required this.onTapRecent,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final surface =
        isDark ? AppColors.darkSurface : AppColors.surface;

    final primaryText =
        isDark
            ? AppColors.darkTextPrimary
            : AppColors.textPrimary;

    final secondaryText =
        isDark
            ? AppColors.darkTextSecondary
            : AppColors.textSecondary;

    final border =
        isDark ? AppColors.darkBorder : AppColors.border;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        20,
        8,
        20,
        30,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Recent Searches',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: primaryText,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: recentSearches.map((term) {
              return GestureDetector(
                onTap: () => onTapRecent(term),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: surface,
                    borderRadius:
                        BorderRadius.circular(18),
                    border: Border.all(
                      color: border,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.history_rounded,
                        size: 15,
                        color: secondaryText,
                      ),

                      const SizedBox(width: 6),

                      Text(
                        term,
                        style: TextStyle(
                          fontSize: 13,
                          color: primaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 55),

          Center(
            child: Column(
              children: [
                Icon(
                  Icons.search_rounded,
                  size: 62,
                  color: secondaryText.withValues(
                    alpha: 0.25,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  'Search for a product',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Search by product name, brand, category or ingredients',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: secondaryText.withValues(
                      alpha: 0.85,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// NO RESULTS
// ==================================================================

class _NoResultsState extends StatelessWidget {
  final String query;
  final String category;

  const _NoResultsState({
    required this.query,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final primaryText =
        isDark
            ? AppColors.darkTextPrimary
            : AppColors.textPrimary;

    final secondaryText =
        isDark
            ? AppColors.darkTextSecondary
            : AppColors.textSecondary;

    String message;

    if (category != 'All' &&
        query.trim().isNotEmpty) {
      message =
          'No $category products match "$query".';
    } else if (category != 'All') {
      message =
          'No products found in $category.';
    } else {
      message =
          'No products found for "$query".';
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 60,
              color: secondaryText.withValues(
                alpha: 0.3,
              ),
            ),

            const SizedBox(height: 14),

            Text(
              'No products found',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: primaryText,
              ),
            ),

            const SizedBox(height: 7),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================================================================
// SEARCH RESULT TILE
// ==================================================================

class _SearchResultTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const _SearchResultTile({
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final surface =
        isDark ? AppColors.darkSurface : AppColors.surface;

    final primaryText =
        isDark
            ? AppColors.darkTextPrimary
            : AppColors.textPrimary;

    final secondaryText =
        isDark
            ? AppColors.darkTextSecondary
            : AppColors.textSecondary;

    final border =
        isDark ? AppColors.darkBorder : AppColors.border;

    final Color verdictColor =
        AppTheme.statusColorFor(product.scanVerdict);

    return Material(
      color: surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: border,
            ),
          ),
          child: Row(
            children: [
              // ==================================================
              // PRODUCT ICON
              // ==================================================

              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(
                    alpha: 0.10,
                  ),
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.fastfood_rounded,
                  color: AppColors.primary,
                  size: 27,
                ),
              ),

              const SizedBox(width: 12),

              // ==================================================
              // PRODUCT INFO
              // ==================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.productName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: primaryText,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      product.brand,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: secondaryText,
                      ),
                    ),

                    if (product.category != null &&
                        product.category!.isNotEmpty) ...[
                      const SizedBox(height: 3),

                      Text(
                        product.category!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          color: secondaryText,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ==================================================
              // VERDICT
              // ==================================================

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: verdictColor.withValues(
                    alpha: 0.12,
                  ),
                  borderRadius:
                      BorderRadius.circular(10),
                ),
                child: Text(
                  product.scanVerdict ?? '—',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: verdictColor,
                  ),
                ),
              ),

              const SizedBox(width: 3),

              Icon(
                Icons.chevron_right_rounded,
                color: secondaryText,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}