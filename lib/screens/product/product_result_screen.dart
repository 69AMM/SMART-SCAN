import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/product.dart';

class FavoriteStore {
  static final ValueNotifier<List<Product>> favorites =
      ValueNotifier<List<Product>>([]);

  static bool isFavorite(Product product) {
    return favorites.value.any(
      (item) => item.barcode == product.barcode,
    );
  }

  static void toggle(Product product) {
    final current = List<Product>.from(favorites.value);

    final index = current.indexWhere(
      (item) => item.barcode == product.barcode,
    );

    if (index >= 0) {
      current.removeAt(index);
    } else {
      current.add(product);
    }

    favorites.value = current;
  }

  static void remove(Product product) {
    final current = List<Product>.from(favorites.value);

    current.removeWhere(
      (item) => item.barcode == product.barcode,
    );

    favorites.value = current;
  }
}

class ProductResultScreen extends StatefulWidget {
  final Product product;

  const ProductResultScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductResultScreen> createState() =>
      _ProductResultScreenState();
}

class _ProductResultScreenState
    extends State<ProductResultScreen> {
  Product get product => widget.product;

  void _toggleFavorite() {
    FavoriteStore.toggle(product);

    final isFavorite = FavoriteStore.isFavorite(product);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite
              ? '${product.productName} added to favorites'
              : '${product.productName} removed from favorites',
        ),
        backgroundColor: AppColors.primaryDark,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = theme.scaffoldBackgroundColor;
    final surfaceColor = theme.cardColor;
    final textColor =
        theme.textTheme.bodyLarge?.color ??
        (isDark ? Colors.white : AppColors.textPrimary);
    final secondaryTextColor =
        theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7) ??
        (isDark ? Colors.white70 : AppColors.textSecondary);

    final isFavorite = FavoriteStore.isFavorite(product);

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,

        title: Text(
          'Product Analysis',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: textColor,
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: _toggleFavorite,
              tooltip: isFavorite
                  ? 'Remove from favorites'
                  : 'Add to favorites',
              icon: Icon(
                isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: isFavorite
                    ? Colors.red
                    : AppColors.primary,
                size: 27,
              ),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            20,
            12,
            20,
            32,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              _productHeader(
                surfaceColor,
                textColor,
                secondaryTextColor,
              ),

              const SizedBox(height: 26),

              Text(
                'Smart Scan Analysis',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 14),

              _predictionCard(
                icon: Icons.health_and_safety_rounded,
                title: 'Health',
                prediction: product.health,
                fallbackStatus:
                    product.healthLevel ?? 'Unavailable',
                surfaceColor: surfaceColor,
                textColor: textColor,
                secondaryTextColor: secondaryTextColor,
                isDark: isDark,
              ),

              const SizedBox(height: 12),

              _predictionCard(
                icon: Icons.verified_rounded,
                title: 'Halal',
                prediction: product.halal,
                fallbackStatus:
                    product.halalStatus ?? 'Unavailable',
                surfaceColor: surfaceColor,
                textColor: textColor,
                secondaryTextColor: secondaryTextColor,
                isDark: isDark,
              ),

              const SizedBox(height: 12),

              _predictionCard(
                icon: Icons.eco_rounded,
                title: 'Eco-Friendly',
                prediction: product.eco,
                fallbackStatus:
                    product.ecoLevel ?? 'Unavailable',
                surfaceColor: surfaceColor,
                textColor: textColor,
                secondaryTextColor: secondaryTextColor,
                isDark: isDark,
              ),

              const SizedBox(height: 12),

              _predictionCard(
                icon: Icons.balance_rounded,
                title: 'Ethics',
                prediction: product.ethics,
                fallbackStatus:
                    product.ethicalLabel ??
                    product.overallEthics ??
                    'Unavailable',
                surfaceColor: surfaceColor,
                textColor: textColor,
                secondaryTextColor: secondaryTextColor,
                isDark: isDark,
              ),

              const SizedBox(height: 28),

              Text(
                'Overall Smart Scan Score',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 12),

              _overallScoreCard(),

              const SizedBox(height: 26),

              Text(
                'Product Information',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 12),

              _productInformation(
                surfaceColor,
                textColor,
                secondaryTextColor,
              ),

              const SizedBox(height: 26),

              Text(
                'Why This Result?',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 12),

              _explanationCard(
                textColor,
                secondaryTextColor,
              ),

              const SizedBox(height: 26),

              Text(
                'Recommendation',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 12),

              _recommendationCard(
                surfaceColor,
                secondaryTextColor,
              ),

              const SizedBox(height: 26),

              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Alternative products will be connected later.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.swap_horiz_rounded,
                  ),
                  label: const Text(
                    'View Better Alternatives',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // PRODUCT HEADER
  // ============================================================

  Widget _productHeader(
    Color surfaceColor,
    Color textColor,
    Color secondaryTextColor,
  ) {
    final isFavorite =
        FavoriteStore.isFavorite(product);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius:
            BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withValues(alpha: 0.05),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: AppColors.primary
                  .withValues(alpha: 0.08),
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.shopping_bag_rounded,
              color: AppColors.primary,
              size: 42,
            ),
          ),

          const SizedBox(width: 16),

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
                    fontSize: 19,
                    fontWeight:
                        FontWeight.w800,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  product.brand,
                  style: TextStyle(
                    fontSize: 14,
                    color:
                        secondaryTextColor,
                    fontWeight:
                        FontWeight.w500,
                  ),
                ),

                if (product.category !=
                    null) ...[
                  const SizedBox(height: 8),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration:
                        BoxDecoration(
                      color: AppColors.primary
                          .withValues(alpha: 0.08),
                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),
                    child: Text(
                      product.category!,
                      maxLines: 1,
                      overflow:
                          TextOverflow.ellipsis,
                      style: const TextStyle(
                        color:
                            AppColors.primary,
                        fontSize: 11,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          GestureDetector(
            onTap: _toggleFavorite,
            child: Container(
              width: 42,
              height: 42,
              decoration:
                  BoxDecoration(
                color: isFavorite
                    ? Colors.red.withValues(
                        alpha: 0.10,
                      )
                    : Colors.grey.withValues(
                        alpha: 0.08,
                      ),
                borderRadius:
                    BorderRadius.circular(13),
              ),
              child: Icon(
                isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: isFavorite
                    ? Colors.red
                    : secondaryTextColor,
                size: 23,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PREDICTION CARD
  // ============================================================

  Widget _predictionCard({
    required IconData icon,
    required String title,
    required ModelPrediction prediction,
    required String fallbackStatus,
    required Color surfaceColor,
    required Color textColor,
    required Color secondaryTextColor,
    required bool isDark,
  }) {
    final bool success =
        prediction.isSuccess;

    final String status =
        success &&
                prediction.prediction !=
                    null
            ? prediction.prediction!
            : fallbackStatus;

    final double? confidence =
        prediction.confidence;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary
              .withValues(alpha: 0.10),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary
                      .withValues(alpha: 0.09),
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color:
                      AppColors.primary,
                  size: 26,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w600,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      status,
                      style:
                          const TextStyle(
                        color:
                            AppColors.primary,
                        fontSize: 17,
                        fontWeight:
                            FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),

              if (confidence !=
                  null)
                Text(
                  '${confidence.toStringAsFixed(1)}%',
                  style:
                      const TextStyle(
                    color:
                        AppColors.primary,
                    fontSize: 19,
                    fontWeight:
                        FontWeight.w900,
                  ),
                ),
            ],
          ),

          if (confidence != null) ...[
            const SizedBox(height: 14),

            ClipRRect(
              borderRadius:
                  BorderRadius.circular(10),
              child:
                  LinearProgressIndicator(
                value: (confidence / 100)
                    .clamp(0.0, 1.0),
                minHeight: 7,
                backgroundColor: isDark
                    ? Colors.white12
                    : Colors.grey.shade200,
                color:
                    AppColors.primaryLight,
              ),
            ),
          ],

          if (!success &&
              prediction.message !=
                  null) ...[
            const SizedBox(height: 10),

            Align(
              alignment:
                  Alignment.centerLeft,
              child: Text(
                prediction.message!,
                style: TextStyle(
                  fontSize: 12,
                  color:
                      secondaryTextColor,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ============================================================
  // OVERALL SCORE
  // ============================================================

  Widget _overallScoreCard() {
    final score =
        product.smartscanScore;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient:
            const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primaryLight,
          ],
        ),
        borderRadius:
            BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration:
                BoxDecoration(
              color: Colors.white
                  .withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                score == null
                    ? '--'
                    : score.toStringAsFixed(0),
                style:
                    const TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight:
                      FontWeight.w900,
                ),
              ),
            ),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Smart Scan Score',
                  style:
                      TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight:
                        FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 5),

                if (product.productGrade !=
                    null)
                  Text(
                    'Grade ${product.productGrade}',
                    style:
                        const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),

                if (product.scanVerdict !=
                    null)
                  Text(
                    product.scanVerdict!,
                    style:
                        const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PRODUCT INFORMATION
  // ============================================================

  Widget _productInformation(
    Color surfaceColor,
    Color textColor,
    Color secondaryTextColor,
  ) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _infoRow(
            Icons.qr_code_2_rounded,
            'Barcode',
            product.barcode,
            textColor,
            secondaryTextColor,
          ),

          _divider(),

          _infoRow(
            Icons.category_rounded,
            'Category',
            product.category ??
                'Not available',
            textColor,
            secondaryTextColor,
          ),

          _divider(),

          _infoRow(
            Icons.restaurant_rounded,
            'Nutrition Grade',
            product.nutritionGrade ??
                'Not available',
            textColor,
            secondaryTextColor,
          ),

          _divider(),

          _infoRow(
            Icons.inventory_2_rounded,
            'Packaging',
            product.packaging ??
                'Not available',
            textColor,
            secondaryTextColor,
          ),

          _divider(),

          _infoRow(
            Icons.eco_rounded,
            'Eco Level',
            product.ecoLevel ??
                'Not available',
            textColor,
            secondaryTextColor,
          ),

          _divider(),

          _infoRow(
            Icons.balance_rounded,
            'Ethics',
            product.overallEthics ??
                'Not available',
            textColor,
            secondaryTextColor,
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
    IconData icon,
    String title,
    String value,
    Color textColor,
    Color secondaryTextColor,
  ) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 21,
          color:
              AppColors.primary,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color:
                      secondaryTextColor,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight:
                      FontWeight.w600,
                  height: 1.35,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 14,
      ),
      child: Divider(
        height: 1,
        color: isDark
            ? Colors.white12
            : Colors.grey.shade200,
      ),
    );
  }

  // ============================================================
  // EXPLANATION
  // ============================================================

  Widget _explanationCard(
    Color textColor,
    Color secondaryTextColor,
  ) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primary
            .withValues(alpha: 0.06),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          if (product.halalReason !=
              null)
            _reasonRow(
              Icons.verified_rounded,
              'Halal',
              product.halalReason!,
              textColor,
              secondaryTextColor,
            ),

          if (product.nutritionWarning !=
              null) ...[
            const SizedBox(height: 14),
            _reasonRow(
              Icons.health_and_safety_rounded,
              'Health',
              product.nutritionWarning!,
              textColor,
              secondaryTextColor,
            ),
          ],

          if (product.packaging !=
              null) ...[
            const SizedBox(height: 14),
            _reasonRow(
              Icons.eco_rounded,
              'Environment',
              'Packaging: ${product.packaging!}',
              textColor,
              secondaryTextColor,
            ),
          ],

          if (product.overallEthics !=
              null) ...[
            const SizedBox(height: 14),
            _reasonRow(
              Icons.balance_rounded,
              'Ethics',
              'Ethical level: ${product.overallEthics!}',
              textColor,
              secondaryTextColor,
            ),
          ],
        ],
      ),
    );
  }

  Widget _reasonRow(
    IconData icon,
    String title,
    String text,
    Color textColor,
    Color secondaryTextColor,
  ) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 21,
          color:
              AppColors.primary,
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight:
                      FontWeight.w700,
                  fontSize: 13,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                text,
                style: TextStyle(
                  color:
                      secondaryTextColor,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ============================================================
  // RECOMMENDATION
  // ============================================================

  Widget _recommendationCard(
    Color surfaceColor,
    Color secondaryTextColor,
  ) {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary
              .withValues(alpha: 0.12),
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.auto_awesome_rounded,
            color:
                AppColors.primary,
            size: 25,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              product.recommendation ??
                  'No recommendation is available for this product.',
              style: TextStyle(
                color:
                    secondaryTextColor,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}