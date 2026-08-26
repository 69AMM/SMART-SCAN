import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/product.dart';
import '../favorites/favorites_screen.dart';
import '../history/history_screen.dart';
import '../profile/profile_screen.dart';
import '../scanner/scanner_screen.dart';
import '../product/search_screen.dart';
import '../product/product_result_screen.dart';
import '../chatbot/chatbot_screen.dart';
import '../analytics/analytics_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  // ============================================================
  // SEARCH
  // ============================================================

  void _openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SearchScreen(),
      ),
    );
  }

  // ============================================================
  // SCANNER
  // ============================================================

  void _openScanner() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ScannerScreen(),
      ),
    );
  }

  // ============================================================
  // HISTORY
  // ============================================================

  void _openHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const HistoryScreen(),
      ),
    );
  }

  // ============================================================
  // FAVORITES
  // ============================================================

  void _openFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const FavoritesScreen(),
      ),
    );
  }

  // ============================================================
  // PROFILE
  // ============================================================

  void _openProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProfileScreen(),
      ),
    );
  }

  // ============================================================
  // ANALYTICS
  // ============================================================

  void _openAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AnalyticsScreen(),
      ),
    );
  }

  // ============================================================
  // PRODUCT DETAILS
  // ============================================================

  void _openProductDetails(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductResultScreen(
          product: product,
        ),
      ),
    );
  }

  // ============================================================
  // CHATBOT
  // ============================================================

  void _openChatbot() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ChatbotScreen(),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final products = Product.dummyList();

    final theme = Theme.of(context);

    final isDark =
        theme.brightness == Brightness.dark;

    final backgroundColor =
        theme.scaffoldBackgroundColor;

    final surfaceColor = isDark
        ? AppColors.darkSurface
        : AppColors.surface;

    final primaryText = isDark
        ? AppColors.darkTextPrimary
        : AppColors.textPrimary;

    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;

    final borderColor = isDark
        ? AppColors.darkBorder
        : const Color(0xFFE7EDE9);

    return Scaffold(
      backgroundColor: backgroundColor,

      // ========================================================
      // CHATBOT FLOATING BUTTON
      // ========================================================

      floatingActionButton: FloatingActionButton(
        onPressed: _openChatbot,
        backgroundColor: AppColors.primary,
        child: const Icon(
          Icons.smart_toy_rounded,
          color: Colors.white,
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ==================================================
            // HEADER
            // ==================================================

            SliverToBoxAdapter(
              child: _Header(
                primaryText: primaryText,
                secondaryText: secondaryText,
                surfaceColor: surfaceColor,
                borderColor: borderColor,
                onSearch: _openSearch,
              ),
            ),

            // ==================================================
            // SCAN CARD
            // ==================================================

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  0,
                ),
                child: _ScanCard(
                  onTap: _openScanner,
                ),
              ),
            ),

            // ==================================================
            // STATS
            // ==================================================

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  0,
                ),
                child: _StatsRow(
                  surfaceColor: surfaceColor,
                  primaryText: primaryText,
                  secondaryText: secondaryText,
                  borderColor: borderColor,
                ),
              ),
            ),

            // ==================================================
            // ANALYTICS DASHBOARD BUTTON
            // ==================================================

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  0,
                ),
                child: Material(
                  color: surfaceColor,
                  borderRadius:
                      BorderRadius.circular(18),
                  child: InkWell(
                    onTap: _openAnalytics,
                    borderRadius:
                        BorderRadius.circular(18),
                    child: Container(
                      padding:
                          const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(18),
                        border: Border.all(
                          color: borderColor,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Analytics icon
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppColors.primary
                                  .withValues(
                                alpha: 0.12,
                              ),
                              borderRadius:
                                  BorderRadius.circular(
                                13,
                              ),
                            ),
                            child: const Icon(
                              Icons.analytics_rounded,
                              color:
                                  AppColors.primary,
                              size: 24,
                            ),
                          ),

                          const SizedBox(width: 13),

                          // Text
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  'Analytics Dashboard',
                                  style: TextStyle(
                                    fontFamily:
                                        'Roboto',
                                    fontSize: 14,
                                    fontWeight:
                                        FontWeight.w800,
                                    color:
                                        primaryText,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  'View your scan insights & statistics',
                                  style: TextStyle(
                                    fontFamily:
                                        'Roboto',
                                    fontSize: 11,
                                    color:
                                        secondaryText,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Arrow
                          Icon(
                            Icons
                                .arrow_forward_ios_rounded,
                            color: secondaryText,
                            size: 16,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ==================================================
            // RECENT SCANS TITLE
            // ==================================================

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  28,
                  20,
                  12,
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Scans',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: primaryText,
                      ),
                    ),

                    GestureDetector(
                      onTap: _openHistory,
                      child: const Text(
                        'See all',
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ==================================================
            // RECENT PRODUCTS
            // ==================================================

            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              sliver: SliverList(
                delegate:
                    SliverChildBuilderDelegate(
                  (context, index) {
                    final product =
                        products[index];

                    return Padding(
                      padding:
                          const EdgeInsets.only(
                        bottom: 12,
                      ),
                      child: _ProductTile(
                        product: product,
                        surfaceColor:
                            surfaceColor,
                        primaryText:
                            primaryText,
                        secondaryText:
                            secondaryText,
                        borderColor:
                            borderColor,
                        onTap: () {
                          _openProductDetails(
                            product,
                          );
                        },
                      ),
                    );
                  },
                  childCount: products.length,
                ),
              ),
            ),

            // ==================================================
            // BOTTOM SPACE
            // ==================================================

            const SliverToBoxAdapter(
              child: SizedBox(
                height: 20,
              ),
            ),
          ],
        ),
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar: _BottomNav(
        currentIndex: _navIndex,
        onTap: (index) {
          // HOME
          if (index == 0) {
            setState(() {
              _navIndex = 0;
            });
            return;
          }

          // HISTORY
          if (index == 1) {
            setState(() {
              _navIndex = 1;
            });

            _openHistory();
            return;
          }

          // SCANNER
          if (index == 2) {
            setState(() {
              _navIndex = 2;
            });

            _openScanner();
            return;
          }

          // FAVORITES
          if (index == 3) {
            setState(() {
              _navIndex = 3;
            });

            _openFavorites();
            return;
          }

          // PROFILE
          if (index == 4) {
            setState(() {
              _navIndex = 4;
            });

            _openProfile();
            return;
          }
        },
      ),
    );
  }
}

// ==================================================================
// HEADER
// ==================================================================

class _Header extends StatelessWidget {
  final Color primaryText;
  final Color secondaryText;
  final Color surfaceColor;
  final Color borderColor;
  final VoidCallback onSearch;

  const _Header({
    required this.primaryText,
    required this.secondaryText,
    required this.surfaceColor,
    required this.borderColor,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        12,
        20,
        0,
      ),
      child: Row(
        children: [
          // PROFILE ICON
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.12,
              ),
              borderRadius:
                  BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.person_rounded,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(width: 12),

          // GREETING
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi there 👋',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 13,
                    color: secondaryText,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  'What are you scanning today?',
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // SEARCH BUTTON
          Material(
            color: surfaceColor,
            borderRadius:
                BorderRadius.circular(13),
            child: InkWell(
              onTap: onSearch,
              borderRadius:
                  BorderRadius.circular(13),
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(13),
                  border: Border.all(
                    color: borderColor,
                  ),
                ),
                child: Icon(
                  Icons.search_rounded,
                  color: primaryText,
                  size: 22,
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // NOTIFICATION BUTTON
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius:
                  BorderRadius.circular(13),
              border: Border.all(
                color: borderColor,
              ),
            ),
            child: Icon(
              Icons.notifications_none_rounded,
              color: primaryText,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// SCAN CARD
// ==================================================================

class _ScanCard extends StatelessWidget {
  final VoidCallback onTap;

  const _ScanCard({
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius:
          BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(
                    alpha: 0.16,
                  ),
                  borderRadius:
                      BorderRadius.circular(17),
                ),
                child: const Icon(
                  Icons.qr_code_scanner_rounded,
                  color: Colors.white,
                  size: 30,
                ),
              ),

              const SizedBox(width: 16),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Scan a Product',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight:
                            FontWeight.w800,
                      ),
                    ),

                    SizedBox(height: 5),

                    Text(
                      'Check Halal, Health, Eco & Ethics',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================================
// STATS ROW
// ==================================================================

class _StatsRow extends StatelessWidget {
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _StatsRow({
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.qr_code_rounded,
            title: '12',
            subtitle: 'Scans',
            surfaceColor: surfaceColor,
            primaryText: primaryText,
            secondaryText: secondaryText,
            borderColor: borderColor,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _StatCard(
            icon: Icons.verified_rounded,
            title: '10',
            subtitle: 'Safe',
            surfaceColor: surfaceColor,
            primaryText: primaryText,
            secondaryText: secondaryText,
            borderColor: borderColor,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _StatCard(
            icon: Icons.eco_rounded,
            title: '8',
            subtitle: 'Eco',
            surfaceColor: surfaceColor,
            primaryText: primaryText,
            secondaryText: secondaryText,
            borderColor: borderColor,
          ),
        ),
      ],
    );
  }
}

// ==================================================================
// STAT CARD
// ==================================================================

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 15,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius:
            BorderRadius.circular(17),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 22,
          ),

          const SizedBox(height: 7),

          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: primaryText,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            subtitle,
            style: TextStyle(
              fontSize: 11,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// PRODUCT TILE
// ==================================================================

class _ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _ProductTile({
    required this.product,
    required this.onTap,
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final verdict =
        product.scanVerdict ?? '—';

    return Material(
      color: surfaceColor,
      borderRadius:
          BorderRadius.circular(18),
      child: InkWell(
        borderRadius:
            BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(18),
            border: Border.all(
              color: borderColor,
            ),
          ),
          child: Row(
            children: [
              // PRODUCT ICON
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.primary
                      .withValues(alpha: 0.1),
                  borderRadius:
                      BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.fastfood_rounded,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(width: 12),

              // PRODUCT INFO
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
                        fontFamily: 'Roboto',
                        fontSize: 14,
                        fontWeight:
                            FontWeight.w700,
                        color: primaryText,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      product.brand,
                      maxLines: 1,
                      overflow:
                          TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 12,
                        color: secondaryText,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // VERDICT
              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary
                      .withValues(alpha: 0.12),
                  borderRadius:
                      BorderRadius.circular(10),
                ),
                child: Text(
                  verdict,
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 11,
                    fontWeight:
                        FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(width: 5),

              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textSecondary,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================================
// BOTTOM NAVIGATION
// ==================================================================

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    final navBackground = isDark
        ? AppColors.darkSurface
        : AppColors.surface;

    final navSecondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;

    final navBorder = isDark
        ? AppColors.darkBorder
        : const Color(0xFFE7EDE9);

    const items = [
      (
        icon: Icons.home_rounded,
        label: 'Home',
      ),
      (
        icon: Icons.history_rounded,
        label: 'History',
      ),
      (
        icon: Icons.qr_code_scanner_rounded,
        label: 'Scan',
      ),
      (
        icon: Icons.favorite_border_rounded,
        label: 'Favorites',
      ),
      (
        icon: Icons.person_outline_rounded,
        label: 'Profile',
      ),
    ];

    return Container(
      padding: const EdgeInsets.fromLTRB(
        8,
        8,
        8,
        10,
      ),
      decoration: BoxDecoration(
        color: navBackground,
        border: Border(
          top: BorderSide(
            color: navBorder,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,
          children: List.generate(
            items.length,
            (index) {
              final selected =
                  currentIndex == index;

              return GestureDetector(
                onTap: () => onTap(index),
                behavior:
                    HitTestBehavior.opaque,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  child: Column(
                    mainAxisSize:
                        MainAxisSize.min,
                    children: [
                      Icon(
                        items[index].icon,
                        size: 23,
                        color: selected
                            ? AppColors.primary
                            : navSecondaryText,
                      ),

                      const SizedBox(height: 4),

                      Text(
                        items[index].label,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: selected
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: selected
                              ? AppColors.primary
                              : navSecondaryText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}