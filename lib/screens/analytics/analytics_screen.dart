import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final backgroundColor =
        Theme.of(context).scaffoldBackgroundColor;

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

      // ==========================================================
      // APP BAR
      // ==========================================================

      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: false,

        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: primaryText,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          'Analytics',
          style: TextStyle(
            fontFamily: 'Roboto',
            fontSize: 21,
            fontWeight: FontWeight.w800,
            color: primaryText,
          ),
        ),
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            20,
            8,
            20,
            30,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ====================================================
              // HEADER
              // ====================================================

              Text(
                'Your Scan Insights',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: primaryText,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Track your product scanning activity and results.',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 13,
                  color: secondaryText,
                ),
              ),

              const SizedBox(height: 22),

              // ====================================================
              // TOTAL SCANS CARD
              // ====================================================

              _TotalScansCard(
                primaryText: primaryText,
                secondaryText: secondaryText,
              ),

              const SizedBox(height: 22),

              // ====================================================
              // OVERVIEW TITLE
              // ====================================================

              Text(
                'Scan Overview',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: primaryText,
                ),
              ),

              const SizedBox(height: 12),

              // ====================================================
              // STATS GRID
              // ====================================================

              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.verified_rounded,
                      title: '8',
                      label: 'Halal',
                      iconColor: AppColors.primary,
                      surfaceColor: surfaceColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      borderColor: borderColor,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _StatCard(
                      icon: Icons.warning_amber_rounded,
                      title: '2',
                      label: 'Review',
                      iconColor: const Color(0xFFE9A23B),
                      surfaceColor: surfaceColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      borderColor: borderColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.favorite_rounded,
                      title: '7',
                      label: 'Healthy',
                      iconColor: const Color(0xFFE56B6F),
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
                      title: '6',
                      label: 'Eco-Friendly',
                      iconColor: const Color(0xFF4CAF70),
                      surfaceColor: surfaceColor,
                      primaryText: primaryText,
                      secondaryText: secondaryText,
                      borderColor: borderColor,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),

              // ====================================================
              // RESULT DISTRIBUTION
              // ====================================================

              Text(
                'Result Distribution',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: primaryText,
                ),
              ),

              const SizedBox(height: 12),

              _ResultDistributionCard(
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 26),

              // ====================================================
              // CATEGORIES
              // ====================================================

              Text(
                'Scanned Categories',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: primaryText,
                ),
              ),

              const SizedBox(height: 12),

              _CategoryCard(
                icon: Icons.local_drink_rounded,
                title: 'Beverages',
                scans: '5 scans',
                percentage: 0.42,
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 10),

              _CategoryCard(
                icon: Icons.fastfood_rounded,
                title: 'Snacks',
                scans: '4 scans',
                percentage: 0.33,
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 10),

              _CategoryCard(
                icon: Icons.icecream_rounded,
                title: 'Dairy',
                scans: '2 scans',
                percentage: 0.17,
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 10),

              _CategoryCard(
                icon: Icons.bakery_dining_rounded,
                title: 'Bakery',
                scans: '1 scan',
                percentage: 0.08,
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 26),

              // ====================================================
              // ECO SCORE
              // ====================================================

              Text(
                'Eco-Friendly Score',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: primaryText,
                ),
              ),

              const SizedBox(height: 12),

              _EcoScoreCard(
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 26),

              // ====================================================
              // RECENT ACTIVITY
              // ====================================================

              Text(
                'Recent Activity',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: primaryText,
                ),
              ),

              const SizedBox(height: 12),

              _ActivityItem(
                icon: Icons.qr_code_scanner_rounded,
                title: 'Product scanned',
                subtitle: 'Banana Chips',
                time: 'Today',
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 10),

              _ActivityItem(
                icon: Icons.verified_rounded,
                title: 'Halal product found',
                subtitle: 'Chocolate Biscuits',
                time: 'Yesterday',
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),

              const SizedBox(height: 10),

              _ActivityItem(
                icon: Icons.eco_rounded,
                title: 'Eco-friendly product',
                subtitle: 'Green Tea',
                time: '2 days ago',
                surfaceColor: surfaceColor,
                primaryText: primaryText,
                secondaryText: secondaryText,
                borderColor: borderColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================================
// TOTAL SCANS CARD
// ==================================================================

class _TotalScansCard extends StatelessWidget {
  final Color primaryText;
  final Color secondaryText;

  const _TotalScansCard({
    required this.primaryText,
    required this.secondaryText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
              borderRadius: BorderRadius.circular(17),
            ),
            child: const Icon(
              Icons.analytics_rounded,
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
                  'Total Scans',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  '12',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(
                alpha: 0.15,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.trending_up_rounded,
                  color: Colors.white,
                  size: 16,
                ),
                SizedBox(width: 4),
                Text(
                  '+18%',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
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
// STAT CARD
// ==================================================================

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String label;
  final Color iconColor;
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.label,
    required this.iconColor,
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withValues(
                alpha: 0.12,
              ),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 21,
            ),
          ),

          const SizedBox(width: 11),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: primaryText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 11,
                    color: secondaryText,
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
// RESULT DISTRIBUTION
// ==================================================================

class _ResultDistributionCard extends StatelessWidget {
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _ResultDistributionCard({
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Column(
        children: [
          _DistributionRow(
            label: 'Halal',
            value: 8,
            total: 12,
            percentage: '67%',
            indicatorColor: AppColors.primary,
            primaryText: primaryText,
            secondaryText: secondaryText,
          ),

          const SizedBox(height: 16),

          _DistributionRow(
            label: 'Needs Review',
            value: 2,
            total: 12,
            percentage: '17%',
            indicatorColor: const Color(0xFFE9A23B),
            primaryText: primaryText,
            secondaryText: secondaryText,
          ),

          const SizedBox(height: 16),

          _DistributionRow(
            label: 'Haram',
            value: 2,
            total: 12,
            percentage: '16%',
            indicatorColor: const Color(0xFFE45D5D),
            primaryText: primaryText,
            secondaryText: secondaryText,
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// DISTRIBUTION ROW
// ==================================================================

class _DistributionRow extends StatelessWidget {
  final String label;
  final int value;
  final int total;
  final String percentage;
  final Color indicatorColor;
  final Color primaryText;
  final Color secondaryText;

  const _DistributionRow({
    required this.label,
    required this.value,
    required this.total,
    required this.percentage,
    required this.indicatorColor,
    required this.primaryText,
    required this.secondaryText,
  });

  @override
  Widget build(BuildContext context) {
    final progress = value / total;

    return Column(
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: indicatorColor,
                shape: BoxShape.circle,
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: primaryText,
                ),
              ),
            ),

            Text(
              '$value',
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: primaryText,
              ),
            ),

            const SizedBox(width: 8),

            Text(
              percentage,
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 11,
                color: secondaryText,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            backgroundColor:
                indicatorColor.withValues(alpha: 0.1),
            valueColor:
                AlwaysStoppedAnimation<Color>(
              indicatorColor,
            ),
          ),
        ),
      ],
    );
  }
}

// ==================================================================
// CATEGORY CARD
// ==================================================================

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String scans;
  final double percentage;
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _CategoryCard({
    required this.icon,
    required this.title,
    required this.scans,
    required this.percentage,
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 21,
            ),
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
                    fontFamily: 'Roboto',
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  scans,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 11,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            width: 55,
            child: Text(
              '${(percentage * 100).round()}%',
              textAlign: TextAlign.end,
              style: TextStyle(
                fontFamily: 'Roboto',
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: primaryText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// ECO SCORE CARD
// ==================================================================

class _EcoScoreCard extends StatelessWidget {
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _EcoScoreCard({
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 92,
            height: 92,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 92,
                  height: 92,
                  child: CircularProgressIndicator(
                    value: 0.72,
                    strokeWidth: 9,
                    backgroundColor:
                        AppColors.primary.withValues(
                      alpha: 0.1,
                    ),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(
                      AppColors.primary,
                    ),
                  ),
                ),

                const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '72%',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        color: AppColors.primary,
                      ),
                    ),
                    Text(
                      'Score',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 10,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Choice 🌱',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: primaryText,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  'Most of your scanned products have '
                  'environmentally friendly characteristics.',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 11.5,
                    height: 1.4,
                    color: secondaryText,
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
// ACTIVITY ITEM
// ==================================================================

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final Color surfaceColor;
  final Color primaryText;
  final Color secondaryText;
  final Color borderColor;

  const _ActivityItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.surfaceColor,
    required this.primaryText,
    required this.secondaryText,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(
                alpha: 0.1,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 20,
            ),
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
                    fontFamily: 'Roboto',
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: primaryText,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  subtitle,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 11,
                    color: secondaryText,
                  ),
                ),
              ],
            ),
          ),

          Text(
            time,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 10,
              color: secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}