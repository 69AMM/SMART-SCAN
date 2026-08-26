import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/product.dart';
import '../product/product_result_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  // Temporary frontend data.
  // Later this list will come from the Flask API/database.
  final List<Product> _favorites = [
    Product.dummy(),
    Product(
      barcode: '4559',
      productName: 'Peanuts',
      brand: 'Torn & Glasser',
      category: 'Snacks',
      ingredients: 'Peanuts, wheat flour, sugar, rice flour, salt.',
      nutritionGrade: 'B',
      halalStatus: 'Halal',
      halalReason: 'No haram ingredient detected',
      ecoLevel: 'Very Poor',
      packaging: 'Plastic',
      ethicalLabel: 'Average',
      overallEthics: 'Average',
      healthLevel: 'Good',
      nutritionWarning: 'High Sugar, High Fat',
      smartscanScore: 75.90,
      productGrade: 'B',
      recommendation: 'Recommended',
      scanVerdict: 'Good Choice',
      halal: ModelPrediction.dummy('Halal', 96.1),
      eco: ModelPrediction.dummy('Poor', 71.0),
      ethics: ModelPrediction.dummy('Average', 60.2),
      health: ModelPrediction.dummy('Good', 88.5),
    ),
    Product(
      barcode: '16087',
      productName: 'Organic Salted Nut Mix',
      brand: 'Grizzlies',
      category: 'Snacks',
      ingredients:
          'Organic hazelnuts, organic cashews, organic walnuts, almonds, organic sunflower oil, sea salt.',
      nutritionGrade: 'D',
      halalStatus: 'Halal',
      halalReason: 'No haram ingredient detected',
      ecoLevel: 'Very Poor',
      packaging: 'Plastic',
      ethicalLabel: 'Average',
      overallEthics: 'Average',
      healthLevel: 'Poor',
      nutritionWarning: 'High Fat',
      smartscanScore: 72.22,
      productGrade: 'B',
      recommendation: 'Recommended',
      scanVerdict: 'Good Choice',
      halal: ModelPrediction.dummy('Halal', 94.7),
      eco: ModelPrediction.dummy('Poor', 69.3),
      ethics: ModelPrediction.dummy('Average', 58.9),
      health: ModelPrediction.dummy('Poor', 80.1),
    ),
  ];

  // ==============================================================
  // REMOVE FAVORITE
  // ==============================================================

  void _removeFavorite(int index) {
    final product = _favorites[index];

    setState(() {
      _favorites.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${product.productName} removed from favorites',
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.primaryDark,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ==============================================================
  // OPEN PRODUCT
  // ==============================================================

  void _openProduct(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductResultScreen(product: product),
      ),
    );
  }

  // ==============================================================
  // BUILD
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isDark =
        theme.brightness == Brightness.dark;

    final backgroundColor =
        theme.scaffoldBackgroundColor;

    final primaryText =
        theme.textTheme.titleLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,

        title: Text(
          'Favorites',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: primaryText,
          ),
        ),

        actions: [
          if (_favorites.isNotEmpty)
            Padding(
              padding:
                  const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary
                        .withValues(
                      alpha: isDark ? 0.16 : 0.10,
                    ),
                    borderRadius:
                        BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_favorites.length} saved',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),

      body: _favorites.isEmpty
          ? const _EmptyFavorites()
          : ListView.separated(
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                8,
                20,
                30,
              ),
              itemCount: _favorites.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final product =
                    _favorites[index];

                return _FavoriteCard(
                  product: product,
                  onTap: () =>
                      _openProduct(product),
                  onRemove: () =>
                      _removeFavorite(index),
                );
              },
            ),
    );
  }
}

// ================================================================
// FAVORITE CARD
// ================================================================

class _FavoriteCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _FavoriteCard({
    required this.product,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isDark =
        theme.brightness == Brightness.dark;

    final score =
        product.smartscanScore ?? 0;

    final verdict =
        product.scanVerdict ?? 'Unknown';

    final textPrimary =
        theme.textTheme.bodyLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    final textSecondary =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    final cardColor = theme.cardColor;

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE7EDE9);

    return Material(
      color: cardColor,
      borderRadius:
          BorderRadius.circular(20),

      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(20),

        child: Container(
          padding:
              const EdgeInsets.all(14),

          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(20),

            border: Border.all(
              color: borderColor,
            ),
          ),

          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              // ==================================================
              // PRODUCT IMAGE
              // ==================================================

              Container(
                width: 70,
                height: 70,

                decoration:
                    BoxDecoration(
                  color: AppColors.primary
                      .withValues(
                    alpha: isDark
                        ? 0.16
                        : 0.10,
                  ),

                  borderRadius:
                      BorderRadius.circular(17),
                ),

                child: const Icon(
                  Icons.fastfood_rounded,
                  size: 32,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(width: 13),

              // ==================================================
              // PRODUCT INFORMATION
              // ==================================================

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Text(
                      product.productName,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            FontWeight.w800,
                        color: textPrimary,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      product.brand,
                      maxLines: 1,
                      overflow:
                          TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: 12,
                        color: textSecondary,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        _MiniBadge(
                          icon:
                              Icons.verified_rounded,
                          text:
                              product.halalStatus ??
                                  'Unknown',
                        ),

                        const SizedBox(width: 6),

                        _MiniBadge(
                          icon:
                              Icons.eco_rounded,
                          text:
                              product.ecoLevel ??
                                  'Unknown',
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        const Icon(
                          Icons
                              .auto_awesome_rounded,
                          size: 15,
                          color:
                              AppColors.primary,
                        ),

                        const SizedBox(width: 4),

                        Flexible(
                          child: Text(
                            'Score ${score.toStringAsFixed(1)}',

                            style: TextStyle(
                              fontSize: 11,
                              fontWeight:
                                  FontWeight.w700,
                              color:
                                  textSecondary,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Flexible(
                          child: Text(
                            verdict,

                            maxLines: 1,
                            overflow:
                                TextOverflow.ellipsis,

                            style:
                                const TextStyle(
                              fontSize: 11,
                              fontWeight:
                                  FontWeight.w700,
                              color:
                                  AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // ==================================================
              // FAVORITE BUTTON
              // ==================================================

              GestureDetector(
                onTap: onRemove,
                behavior:
                    HitTestBehavior.opaque,

                child: Container(
                  width: 38,
                  height: 38,

                  decoration:
                      BoxDecoration(
                    color: Colors.red
                        .withValues(
                      alpha: isDark
                          ? 0.14
                          : 0.08,
                    ),

                    borderRadius:
                        BorderRadius.circular(12),
                  ),

                  child: const Icon(
                    Icons.favorite_rounded,
                    color: Colors.red,
                    size: 21,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================
// MINI BADGE
// ================================================================

class _MiniBadge extends StatelessWidget {
  final IconData icon;
  final String text;

  const _MiniBadge({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Flexible(
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 7,
          vertical: 5,
        ),

        decoration:
            BoxDecoration(
          color: AppColors.primary
              .withValues(
            alpha: isDark ? 0.16 : 0.08,
          ),

          borderRadius:
              BorderRadius.circular(8),
        ),

        child: Row(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            Icon(
              icon,
              size: 12,
              color: AppColors.primary,
            ),

            const SizedBox(width: 4),

            Flexible(
              child: Text(
                text,
                maxLines: 1,
                overflow:
                    TextOverflow.ellipsis,

                style:
                    const TextStyle(
                  fontSize: 9,
                  fontWeight:
                      FontWeight.w700,
                  color:
                      AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// EMPTY FAVORITES
// ================================================================

class _EmptyFavorites
    extends StatelessWidget {
  const _EmptyFavorites();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final isDark =
        theme.brightness ==
            Brightness.dark;

    final primaryText =
        theme.textTheme.titleLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    final secondaryText =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(30),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [
            Container(
              width: 90,
              height: 90,

              decoration:
                  BoxDecoration(
                color: AppColors.primary
                    .withValues(
                  alpha:
                      isDark ? 0.16 : 0.10,
                ),

                shape:
                    BoxShape.circle,
              ),

              child: const Icon(
                Icons
                    .favorite_border_rounded,
                size: 42,
                color:
                    AppColors.primary,
              ),
            ),

            const SizedBox(height: 22),

            Text(
              'No Favorites Yet',

              style: TextStyle(
                fontSize: 20,
                fontWeight:
                    FontWeight.w800,
                color: primaryText,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Products you save will appear here so you can quickly check them again.',

              textAlign:
                  TextAlign.center,

              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: secondaryText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}