import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/product.dart';
import '../product/product_result_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = theme.scaffoldBackgroundColor;

    final primaryText =
        theme.textTheme.titleLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    final products = Product.dummyList();

    // Dummy grouping — later this will come from real scan timestamps.
    final today = [products[0]];
    final yesterday = [products[1]];
    final earlier = [products[2]];

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                20,
                12,
                20,
                8,
              ),
              child: Row(
                children: [
                  Text(
                    'Scan History',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: primaryText,
                    ),
                  ),

                  const Spacer(),

                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Clear All',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        color: AppColors.primary,
                        fontWeight:
                            FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding:
                    const EdgeInsets.fromLTRB(
                  20,
                  0,
                  20,
                  20,
                ),
                children: [
                  _DateSection(
                    title: 'Today',
                    products: today,
                  ),
                  _DateSection(
                    title: 'Yesterday',
                    products: yesterday,
                  ),
                  _DateSection(
                    title: 'Earlier',
                    products: earlier,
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

// ================================================================
// DATE SECTION
// ================================================================

class _DateSection extends StatelessWidget {
  final String title;
  final List<Product> products;

  const _DateSection({
    required this.title,
    required this.products,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final secondaryText =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),

        Text(
          title,
          style: TextStyle(
            fontFamily: 'Roboto',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: secondaryText,
          ),
        ),

        const SizedBox(height: 10),

        ...products.map(
          (product) => Padding(
            padding:
                const EdgeInsets.only(
              bottom: 10,
            ),
            child: _HistoryTile(
              product: product,
            ),
          ),
        ),
      ],
    );
  }
}

// ================================================================
// HISTORY TILE
// ================================================================

class _HistoryTile extends StatelessWidget {
  final Product product;

  const _HistoryTile({
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final verdictColor =
        AppTheme.statusColorFor(
      product.scanVerdict,
    );

    final cardColor = theme.cardColor;

    final primaryText =
        theme.textTheme.bodyLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    final secondaryText =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE7EDE9);

    return Dismissible(
      key: ValueKey(product.barcode),

      direction:
          DismissDirection.endToStart,

      background: Container(
        alignment:
            Alignment.centerRight,
        padding:
            const EdgeInsets.only(
          right: 20,
        ),

        decoration:
            BoxDecoration(
          color: AppColors.statusBad,
          borderRadius:
              BorderRadius.circular(18),
        ),

        child: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.white,
        ),
      ),

      child: Material(
        color: cardColor,
        borderRadius:
            BorderRadius.circular(18),

        child: InkWell(
          borderRadius:
              BorderRadius.circular(18),

          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ProductResultScreen(
                  product: product,
                ),
              ),
            );
          },

          child: Container(
            padding:
                const EdgeInsets.all(12),

            decoration:
                BoxDecoration(
              borderRadius:
                  BorderRadius.circular(18),

              border: Border.all(
                color: borderColor,
              ),
            ),

            child: Row(
              children: [
                // ==================================================
                // PRODUCT ICON
                // ==================================================

                Container(
                  width: 52,
                  height: 52,

                  decoration:
                      BoxDecoration(
                    color: AppColors.primary
                        .withValues(
                      alpha:
                          isDark ? 0.16 : 0.10,
                    ),

                    borderRadius:
                        BorderRadius.circular(14),
                  ),

                  child: const Icon(
                    Icons.fastfood_rounded,
                    color:
                        AppColors.primary,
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
                        overflow:
                            TextOverflow.ellipsis,

                        style: TextStyle(
                          fontFamily:
                              'Roboto',
                          fontSize: 14,
                          fontWeight:
                              FontWeight.w700,
                          color:
                              primaryText,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Row(
                        children: [
                          Icon(
                            Icons
                                .access_time_rounded,
                            size: 12,
                            color:
                                secondaryText,
                          ),

                          const SizedBox(
                            width: 4,
                          ),

                          Expanded(
                            child: Text(
                              product.brand,

                              maxLines: 1,
                              overflow:
                                  TextOverflow
                                      .ellipsis,

                              style:
                                  TextStyle(
                                fontFamily:
                                    'Roboto',
                                fontSize: 12,
                                color:
                                    secondaryText,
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
                // VERDICT
                // ==================================================

                Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),

                  decoration:
                      BoxDecoration(
                    color: verdictColor
                        .withValues(
                      alpha:
                          isDark ? 0.18 : 0.12,
                    ),

                    borderRadius:
                        BorderRadius.circular(10),
                  ),

                  child: Text(
                    product.scanVerdict ??
                        '—',

                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 11,
                      fontWeight:
                          FontWeight.w700,
                      color:
                          verdictColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}