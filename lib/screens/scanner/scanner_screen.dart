import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../core/theme/app_theme.dart';
import '../../models/product.dart';
import '../product/product_result_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen>
    with SingleTickerProviderStateMixin {
  late final MobileScannerController _controller;
  late final AnimationController _lineController;

  bool _isProcessing = false;
  bool _torchOn = false;

  static const double _frameWidth = 280;
  static const double _frameHeight = 180;

  @override
  void initState() {
    super.initState();

    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
      facing: CameraFacing.back,
      torchEnabled: false,
    );

    _lineController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _lineController.dispose();
    super.dispose();
  }

  // ==============================================================
  // BARCODE DETECTION
  // ==============================================================

  void _onDetect(BarcodeCapture capture) {
    if (_isProcessing) return;
    if (capture.barcodes.isEmpty) return;

    final barcode = capture.barcodes.first.rawValue;

    if (barcode == null || barcode.trim().isEmpty) return;

    _isProcessing = true;
    _controller.stop();

    _openProductResult(barcode);
  }

  // ==============================================================
  // OPEN PRODUCT RESULT
  // ==============================================================

  void _openProductResult(String barcode) {
    final product = Product.dummy();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductResultScreen(
          product: Product(
            barcode: barcode,
            productName: product.productName,
            brand: product.brand,
            category: product.category,
            ingredients: product.ingredients,
            nutritionGrade: product.nutritionGrade,
            halalStatus: product.halalStatus,
            halalReason: product.halalReason,
            ecoLevel: product.ecoLevel,
            packaging: product.packaging,
            ethicalLabel: product.ethicalLabel,
            overallEthics: product.overallEthics,
            healthLevel: product.healthLevel,
            nutritionWarning: product.nutritionWarning,
            smartscanScore: product.smartscanScore,
            productGrade: product.productGrade,
            recommendation: product.recommendation,
            scanVerdict: product.scanVerdict,
            halal: product.halal,
            eco: product.eco,
            ethics: product.ethics,
            health: product.health,
          ),
        ),
      ),
    ).then((_) {
      if (!mounted) return;

      _isProcessing = false;
      _controller.start();
    });
  }

  // ==============================================================
  // SIMULATE SCAN
  // ==============================================================

  void _simulateScan() {
    if (_isProcessing) return;

    _isProcessing = true;
    _controller.stop();

    final product = Product.dummy();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductResultScreen(
          product: product,
        ),
      ),
    ).then((_) {
      if (!mounted) return;

      _isProcessing = false;
      _controller.start();
    });
  }

  // ==============================================================
  // MANUAL BARCODE
  // ==============================================================

  void _showManualBarcodeDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        final isDark = theme.brightness == Brightness.dark;

        final textColor = theme.textTheme.bodyLarge?.color ??
            (isDark ? Colors.white : AppColors.textPrimary);

        return AlertDialog(
          backgroundColor: theme.dialogBackgroundColor,
          title: Text(
            'Enter Barcode',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: textColor,
            ),
          ),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            autofocus: true,
            style: TextStyle(
              color: textColor,
            ),
            decoration: InputDecoration(
              hintText: 'e.g. 1234567890',
              prefixIcon: const Icon(
                Icons.qr_code_2_rounded,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.dispose();
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final barcode = controller.text.trim();

                if (barcode.isEmpty) return;

                controller.dispose();
                Navigator.pop(dialogContext);

                _openProductResult(barcode);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Search'),
            ),
          ],
        );
      },
    );
  }

  // ==============================================================
  // TORCH
  // ==============================================================

  Future<void> _toggleTorch() async {
    await _controller.toggleTorch();

    if (!mounted) return;

    setState(() {
      _torchOn = !_torchOn;
    });
  }

  // ==============================================================
  // SWITCH CAMERA
  // ==============================================================

  Future<void> _switchCamera() async {
    await _controller.switchCamera();
  }

  // ==============================================================
  // BUILD
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor = theme.scaffoldBackgroundColor;

    final primaryText = theme.textTheme.bodyLarge?.color ??
        (isDark ? Colors.white : AppColors.textPrimary);

    final secondaryText = theme.textTheme.bodyMedium?.color ??
        (isDark ? Colors.white70 : AppColors.textSecondary);

    final cardColor = theme.cardColor;

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : AppColors.border;

    return Scaffold(
      backgroundColor: backgroundColor,

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        child: Column(
          children: [
            // ====================================================
            // HEADER
            // ====================================================

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              child: Row(
                children: [
                  _CircleButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Text(
                      'Scan Product',
                      style: TextStyle(
                        color: primaryText,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),

                  _CircleButton(
                    icon: _torchOn
                        ? Icons.flash_on_rounded
                        : Icons.flash_off_rounded,
                    active: _torchOn,
                    onTap: _toggleTorch,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ====================================================
            // SCANNER FRAME
            // ====================================================

            SizedBox(
              width: _frameWidth,
              height: _frameHeight,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // CAMERA
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: MobileScanner(
                      controller: _controller,
                      onDetect: _onDetect,
                      errorBuilder: (context, error) {
                        return _CameraErrorView(
                          error: error,
                          onRetry: () {
                            _controller.start();
                          },
                        );
                      },
                    ),
                  ),

                  // FRAME BORDER
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primary.withValues(
                          alpha: 0.5,
                        ),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  // SCANNING LINE
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: AnimatedBuilder(
                        animation: _lineController,
                        builder: (context, _) {
                          const lineHeight = 2.5;

                          final topInset =
                              (_frameHeight - lineHeight) *
                                  _lineController.value;

                          return Padding(
                            padding: EdgeInsets.only(
                              top: topInset,
                              left: 18,
                              right: 18,
                            ),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                height: lineHeight,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius:
                                      BorderRadius.circular(4),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.primary
                                          .withValues(alpha: 0.8),
                                      blurRadius: 8,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // CORNERS
                  const Positioned(
                    left: -2,
                    top: -2,
                    child: _Corner(
                      top: true,
                      left: true,
                    ),
                  ),

                  const Positioned(
                    right: -2,
                    top: -2,
                    child: _Corner(
                      top: true,
                      left: false,
                    ),
                  ),

                  const Positioned(
                    left: -2,
                    bottom: -2,
                    child: _Corner(
                      top: false,
                      left: true,
                    ),
                  ),

                  const Positioned(
                    right: -2,
                    bottom: -2,
                    child: _Corner(
                      top: false,
                      left: false,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ====================================================
            // SCANNER TEXT
            // ====================================================

            Text(
              'Align the barcode inside the frame',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: primaryText,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'Make sure the barcode is clearly visible',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: secondaryText.withValues(alpha: 0.9),
                fontSize: 12,
              ),
            ),

            const Spacer(),

            // ====================================================
            // BOTTOM CONTROLS
            // ====================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(
                20,
                0,
                20,
                20,
              ),
              child: Column(
                children: [
                  // MANUAL BARCODE
                  GestureDetector(
                    onTap: _showManualBarcodeDialog,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: borderColor,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.keyboard_rounded,
                            color: AppColors.primary,
                            size: 20,
                          ),

                          const SizedBox(width: 8),

                          Text(
                            'Enter barcode manually',
                            style: TextStyle(
                              color: primaryText,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // BOTTOM BUTTONS
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      _BottomCircleButton(
                        icon: Icons.flip_camera_ios_rounded,
                        onTap: _switchCamera,
                      ),

                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                          ),
                          child: ElevatedButton(
                            onPressed: _simulateScan,
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  AppColors.primary,
                              foregroundColor: Colors.white,
                              elevation: 4,
                              padding:
                                  const EdgeInsets.symmetric(
                                vertical: 16,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(18),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons
                                      .qr_code_scanner_rounded,
                                  size: 21,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Simulate Scan',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                        FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // INFO BUTTON
                      _BottomCircleButton(
                        icon: Icons.info_outline_rounded,
                        onTap: _showScannerInfo,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  // SCANNER INFO
  // ==============================================================

  void _showScannerInfo() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) {
        final theme = Theme.of(sheetContext);
        final isDark =
            theme.brightness == Brightness.dark;

        final background =
            isDark
                ? AppColors.darkSurface
                : AppColors.surface;

        final primaryText =
            isDark
                ? AppColors.darkTextPrimary
                : AppColors.textPrimary;

        final secondaryText =
            isDark
                ? AppColors.darkTextSecondary
                : AppColors.textSecondary;

        return Container(
          decoration: BoxDecoration(
            color: background,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(28),
            ),
            border: Border(
              top: BorderSide(
                color: isDark
                    ? AppColors.darkBorder
                    : AppColors.border,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                24,
                14,
                24,
                24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  // HANDLE
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: secondaryText.withValues(
                          alpha: 0.35,
                        ),
                        borderRadius:
                            BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // TITLE
                  Row(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: AppColors.primary
                              .withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.qr_code_scanner_rounded,
                          color: AppColors.primary,
                          size: 24,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'How to scan',
                              style: TextStyle(
                                color: primaryText,
                                fontSize: 20,
                                fontWeight:
                                    FontWeight.w800,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              'Follow these simple steps',
                              style: TextStyle(
                                color: secondaryText,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  // ==================================================
                  // STEP 1
                  // ==================================================

                  _InfoRow(
                    number: '1',
                    text:
                        'Point your camera at the product barcode.',
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                  ),

                  const SizedBox(height: 14),

                  // ==================================================
                  // STEP 2
                  // ==================================================

                  _InfoRow(
                    number: '2',
                    text:
                        'Keep the barcode inside the scanning frame.',
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                  ),

                  const SizedBox(height: 14),

                  // ==================================================
                  // STEP 3
                  // ==================================================

                  _InfoRow(
                    number: '3',
                    text:
                        'Wait for Smart Scan to identify the product.',
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                  ),

                  const SizedBox(height: 14),

                  // ==================================================
                  // STEP 4
                  // ==================================================

                  _InfoRow(
                    number: '4',
                    text:
                        'View Halal, Health, Eco and Ethics results.',
                    primaryText: primaryText,
                    secondaryText: secondaryText,
                  ),

                  const SizedBox(height: 22),

                  // TIP
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.primary
                          .withValues(alpha: 0.08),
                      borderRadius:
                          BorderRadius.circular(14),
                      border: Border.all(
                        color: AppColors.primary
                            .withValues(alpha: 0.15),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.lightbulb_outline_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            'Tip: Keep the barcode steady and make sure there is enough light for faster scanning.',
                            style: TextStyle(
                              color: primaryText,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // CLOSE BUTTON
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            AppColors.primary,
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text(
                        'Got it',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ================================================================
// CAMERA ERROR
// ================================================================

class _CameraErrorView extends StatelessWidget {
  final MobileScannerException error;
  final VoidCallback onRetry;

  const _CameraErrorView({
    required this.error,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1A1A1A),
      alignment: Alignment.center,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.camera_alt_outlined,
            color: Colors.white,
            size: 32,
          ),

          const SizedBox(height: 10),

          const Text(
            'Camera unavailable',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 10),

          ElevatedButton(
            onPressed: onRetry,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              minimumSize: const Size(0, 32),
            ),
            child: const Text(
              'Try Again',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// CORNER
// ================================================================

class _Corner extends StatelessWidget {
  final bool top;
  final bool left;

  const _Corner({
    required this.top,
    required this.left,
  });

  @override
  Widget build(BuildContext context) {
    const size = 26.0;

    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _CornerPainter(
          top: top,
          left: left,
        ),
      ),
    );
  }
}

// ================================================================
// CORNER PAINTER
// ================================================================

class _CornerPainter extends CustomPainter {
  final bool top;
  final bool left;

  _CornerPainter({
    required this.top,
    required this.left,
  });

  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final path = Path();

    if (top && left) {
      path
        ..moveTo(size.width, 0)
        ..lineTo(0, 0)
        ..lineTo(0, size.height);
    } else if (top && !left) {
      path
        ..moveTo(0, 0)
        ..lineTo(size.width, 0)
        ..lineTo(size.width, size.height);
    } else if (!top && left) {
      path
        ..moveTo(0, 0)
        ..lineTo(0, size.height)
        ..lineTo(size.width, size.height);
    } else {
      path
        ..moveTo(size.width, 0)
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(
    covariant CustomPainter oldDelegate,
  ) {
    return false;
  }
}

// ================================================================
// TOP CIRCLE BUTTON
// ================================================================

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool active;

  const _CircleButton({
    required this.icon,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final textColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.textPrimary;

    final buttonColor = isDark
        ? AppColors.darkSurface
        : AppColors.surface;

    return Material(
      color: active
          ? AppColors.primary.withValues(alpha: 0.12)
          : buttonColor,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            color: active
                ? AppColors.primary
                : textColor,
            size: 20,
          ),
        ),
      ),
    );
  }
}

// ================================================================
// BOTTOM CIRCLE BUTTON
// ================================================================

class _BottomCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _BottomCircleButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final textColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.textPrimary;

    final backgroundColor = isDark
        ? AppColors.darkSurface
        : AppColors.surface;

    final borderColor = isDark
        ? AppColors.darkBorder
        : AppColors.border;

    return Material(
      color: backgroundColor,
      shape: CircleBorder(
        side: BorderSide(
          color: borderColor,
        ),
      ),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 50,
          height: 50,
          child: Icon(
            icon,
            color: textColor,
            size: 22,
          ),
        ),
      ),
    );
  }
}

// ================================================================
// INFO ROW
// ================================================================

class _InfoRow extends StatelessWidget {
  final String number;
  final String text;
  final Color primaryText;
  final Color secondaryText;

  const _InfoRow({
    required this.number,
    required this.text,
    required this.primaryText,
    required this.secondaryText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // NUMBER CIRCLE
        Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(
              alpha: 0.12,
            ),
            shape: BoxShape.circle,
          ),
          child: Text(
            number,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),

        const SizedBox(width: 12),

        // TEXT
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 5,
            ),
            child: Text(
              text,
              style: TextStyle(
                color: primaryText,
                fontSize: 14,
                height: 1.35,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }
}