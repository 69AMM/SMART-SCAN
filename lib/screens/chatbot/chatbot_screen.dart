import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/theme/app_theme.dart';

enum _MessageType {
  userText,
  userImage,
  botVerdict,
  botText,
}

class _ChatEntry {
  final _MessageType type;
  final String? text;
  final File? image;
  final _Verdict? verdict;

  _ChatEntry.userText(this.text)
      : type = _MessageType.userText,
        image = null,
        verdict = null;

  _ChatEntry.userImage(this.image)
      : type = _MessageType.userImage,
        text = null,
        verdict = null;

  _ChatEntry.botVerdict(this.verdict)
      : type = _MessageType.botVerdict,
        text = null,
        image = null;

  _ChatEntry.botText(this.text)
      : type = _MessageType.botText,
        image = null,
        verdict = null;
}

// ================================================================
// VERDICT
// ================================================================

class _Verdict {
  final String status;
  final List<String> matchedTerms;
  final String explanation;

  _Verdict({
    required this.status,
    required this.matchedTerms,
    required this.explanation,
  });
}

// ================================================================
// HALAL CLASSIFIER
// ================================================================

class _IngredientClassifier {
  static const List<String> haramKeywords = [
    'pork',
    'ham',
    'bacon',
    'lard',
    'gelatin',
    'gelatine',
    'alcohol',
    'wine',
    'beer',
    'rum',
    'ethanol',
    'pepsin',
    'carmine',
    'shellac',
    'l-cysteine',
    'blood',
    'tallow',
  ];

  static const List<String> suspiciousKeywords = [
    'mono- and diglycerides',
    'monoglycerides',
    'diglycerides',
    'emulsifier',
    'natural flavor',
    'natural flavour',
    'enzyme',
    'whey',
    'rennet',
    'glycerin',
    'glycerol',
    'mono and diglycerides',
  ];

  static _Verdict classify(String rawText) {
    final text = rawText.toLowerCase();

    final matchedHaram = haramKeywords
        .where((k) => text.contains(k))
        .toList();

    if (matchedHaram.isNotEmpty) {
      return _Verdict(
        status: 'Haram',
        matchedTerms: matchedHaram,
        explanation:
            'Potentially haram ingredient(s) detected: '
            '${matchedHaram.join(', ')}.',
      );
    }

    final matchedSuspicious = suspiciousKeywords
        .where((k) => text.contains(k))
        .toList();

    if (matchedSuspicious.isNotEmpty) {
      return _Verdict(
        status: 'Needs Review',
        matchedTerms: matchedSuspicious,
        explanation:
            'Some ingredients may need further verification: '
            '${matchedSuspicious.join(', ')}.',
      );
    }

    return _Verdict(
      status: 'Halal',
      matchedTerms: const [],
      explanation:
          'No commonly recognized haram or doubtful ingredients '
          'were detected in the provided list.',
    );
  }
}

// ================================================================
// CHATBOT
// ================================================================

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ChatEntry> _entries = [];

  final ImagePicker _picker = ImagePicker();

  bool _isAnalyzing = false;

  @override
  void initState() {
    super.initState();

    _entries.add(
      _ChatEntry.botText(
        'Hi! I\'m Smart Scan Assistant 🤖\n\n'
        'I can help you with:\n'
        '🕌 Halal / Haram\n'
        '🥗 Health & Nutrition\n'
        '🌱 Eco-Friendly information\n'
        '⚖️ Ethics\n'
        '📦 Product information\n'
        '🔍 Product analysis\n\n'
        'Ask me anything about a product!',
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ==============================================================
  // SCROLL
  // ==============================================================

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  // ==============================================================
  // SEND TEXT
  // ==============================================================

  void _sendText() {
    final text = _messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      _entries.add(
        _ChatEntry.userText(text),
      );
    });

    _messageController.clear();

    _scrollToBottom();

    _processQuestion(text);
  }

  // ==============================================================
  // PROCESS QUESTION
  // ==============================================================

  void _processQuestion(String question) {
    setState(() {
      _isAnalyzing = true;
    });

    _scrollToBottom();

    Timer(
      const Duration(milliseconds: 700),
      () {
        if (!mounted) return;

        final answer = _generateResponse(question);

        setState(() {
          _isAnalyzing = false;

          _entries.add(
            _ChatEntry.botText(answer),
          );
        });

        _scrollToBottom();
      },
    );
  }

  // ==============================================================
  // RESPONSE ENGINE
  // ==============================================================

  String _generateResponse(String question) {
    final q = question.toLowerCase();

    if (q.contains('halal') ||
        q.contains('haram') ||
        q.contains('ingredient') ||
        q.contains('gelatin') ||
        q.contains('pork') ||
        q.contains('alcohol')) {
      final verdict = _IngredientClassifier.classify(question);

      return '🕌 Halal Analysis\n\n'
          'Status: ${verdict.status}\n\n'
          '${verdict.explanation}\n\n'
          'For a more accurate result, provide the complete '
          'ingredient list from the product label.';
    }

    if (q.contains('health') ||
        q.contains('healthy') ||
        q.contains('nutrition') ||
        q.contains('calorie') ||
        q.contains('sugar') ||
        q.contains('fat') ||
        q.contains('protein')) {
      return '🥗 Health & Nutrition\n\n'
          'I can help you understand a product\'s nutritional '
          'information, including calories, sugar, fat, protein '
          'and other nutrients.\n\n'
          'For an accurate health assessment, provide the '
          'nutrition facts or product information.';
    }

    if (q.contains('eco') ||
        q.contains('environment') ||
        q.contains('environmental') ||
        q.contains('recycl') ||
        q.contains('plastic') ||
        q.contains('sustainable')) {
      return '🌱 Eco-Friendly Analysis\n\n'
          'I can help evaluate a product based on its packaging, '
          'materials, recyclability and potential environmental '
          'impact.\n\n'
          'If you provide the packaging details, I can explain '
          'which aspects are more environmentally friendly.';
    }

    if (q.contains('ethic') ||
        q.contains('ethical') ||
        q.contains('company') ||
        q.contains('labor') ||
        q.contains('worker') ||
        q.contains('fair trade')) {
      return '⚖️ Ethics Analysis\n\n'
          'I can help you understand ethical considerations '
          'related to a product, such as responsible sourcing, '
          'labor practices and company policies.\n\n'
          'For a product-specific result, provide the brand '
          'or product name.';
    }

    if (q.contains('product') ||
        q.contains('brand') ||
        q.contains('what is this') ||
        q.contains('tell me about')) {
      return '📦 Product Information\n\n'
          'I can help you understand a product\'s ingredients, '
          'health information, halal status, environmental impact '
          'and ethical considerations.\n\n'
          'Tell me the product name or provide its label details.';
    }

    if (q.contains('analyze') ||
        q.contains('analysis') ||
        q.contains('check this') ||
        q.contains('check product')) {
      return '🔍 Product Analysis\n\n'
          'Smart Scan can evaluate a product from multiple '
          'perspectives:\n\n'
          '🕌 Halal / Haram\n'
          '🥗 Health & Nutrition\n'
          '🌱 Eco-Friendly\n'
          '⚖️ Ethics\n\n'
          'Provide the product name, ingredients or label details '
          'to begin the analysis.';
    }

    if (q.contains('hello') ||
        q.contains('hi') ||
        q.contains('hey') ||
        q.contains('salam')) {
      return 'Hello! 👋\n\n'
          'I\'m your Smart Scan Assistant. '
          'You can ask me about Halal, Health, Eco-Friendly, '
          'Ethics or Product information.';
    }

    return '🤖 Smart Scan Assistant\n\n'
        'I can help you with:\n\n'
        '🕌 Halal / Haram\n'
        '🥗 Health & Nutrition\n'
        '🌱 Eco-Friendly\n'
        '⚖️ Ethics\n'
        '📦 Product Information\n'
        '🔍 Product Analysis\n\n'
        'Try asking something like:\n'
        '"Is this product halal?"\n'
        '"Is this product healthy?"\n'
        '"Is this packaging eco-friendly?"';
  }

  // ==============================================================
  // IMAGE
  // ==============================================================

  Future<void> _pickImage(ImageSource source) async {
    Navigator.of(context).maybePop();

    final picked = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (picked == null) return;

    final file = File(picked.path);

    setState(() {
      _entries.add(
        _ChatEntry.userImage(file),
      );
    });

    _scrollToBottom();

    setState(() {
      _isAnalyzing = true;
    });

    Timer(
      const Duration(milliseconds: 900),
      () {
        if (!mounted) return;

        setState(() {
          _isAnalyzing = false;

          _entries.add(
            _ChatEntry.botText(
              '📷 Product Image Received\n\n'
              'I can use the product label to evaluate:\n\n'
              '🕌 Halal / Haram\n'
              '🥗 Health & Nutrition\n'
              '🌱 Eco-Friendly\n'
              '⚖️ Ethics\n\n'
              'Real OCR and ML analysis will be connected '
              'through the Flask backend later.',
            ),
          );
        });

        _scrollToBottom();
      },
    );
  }

  // ==============================================================
  // IMAGE SOURCE SHEET
  // ==============================================================

  void _showImageSourceSheet() {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        final sheetTheme = Theme.of(context);
        final sheetDark =
            sheetTheme.brightness == Brightness.dark;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Upload Product Label',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: sheetTheme
                        .textTheme
                        .titleMedium
                        ?.color,
                  ),
                ),

                const SizedBox(height: 18),

                _SheetOption(
                  icon: Icons.photo_camera_rounded,
                  label: 'Take Photo',
                  onTap: () =>
                      _pickImage(ImageSource.camera),
                ),

                const SizedBox(height: 10),

                _SheetOption(
                  icon: Icons.photo_library_rounded,
                  label: 'Choose from Gallery',
                  onTap: () =>
                      _pickImage(ImageSource.gallery),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==============================================================
  // BUILD
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final backgroundColor =
        theme.scaffoldBackgroundColor;

    final cardColor = theme.cardColor;

    final primaryText =
        theme.textTheme.bodyLarge?.color ??
            (isDark ? Colors.white : AppColors.textPrimary);

    final secondaryText =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE0E5E2);

    return Scaffold(
      backgroundColor: backgroundColor,

      body: SafeArea(
        child: Column(
          children: [
            // ====================================================
            // HEADER
            // ====================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(
                12,
                8,
                16,
                8,
              ),
              child: Row(
                children: [
                  Material(
                    color: cardColor,
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () =>
                          Navigator.of(context).maybePop(),
                      child: SizedBox(
                        width: 42,
                        height: 42,
                        child: Icon(
                          Icons.arrow_back_rounded,
                          color: primaryText,
                          size: 20,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primaryDark,
                        ],
                      ),
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.smart_toy_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Smart Scan Assistant',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: primaryText,
                          ),
                        ),
                        Text(
                          'Your product analysis assistant',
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
            ),

            // ====================================================
            // QUICK OPTIONS
            // ====================================================

            SizedBox(
              height: 48,
              child: ListView(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                scrollDirection: Axis.horizontal,
                children: [
                  _QuickOption(
                    icon: Icons.verified_rounded,
                    label: 'Halal',
                    onTap: () {
                      _messageController.text =
                          'Is this product halal?';
                      _sendText();
                    },
                  ),

                  _QuickOption(
                    icon: Icons.favorite_rounded,
                    label: 'Health',
                    onTap: () {
                      _messageController.text =
                          'Is this product healthy?';
                      _sendText();
                    },
                  ),

                  _QuickOption(
                    icon: Icons.eco_rounded,
                    label: 'Eco',
                    onTap: () {
                      _messageController.text =
                          'Is this product eco-friendly?';
                      _sendText();
                    },
                  ),

                  _QuickOption(
                    icon: Icons.balance_rounded,
                    label: 'Ethics',
                    onTap: () {
                      _messageController.text =
                          'Tell me about the ethics of this product.';
                      _sendText();
                    },
                  ),

                  _QuickOption(
                    icon: Icons.inventory_2_rounded,
                    label: 'Product',
                    onTap: () {
                      _messageController.text =
                          'Tell me about this product.';
                      _sendText();
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            // ====================================================
            // MESSAGES
            // ====================================================

            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                itemCount:
                    _entries.length +
                    (_isAnalyzing ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _entries.length) {
                    return const _AnalyzingBubble();
                  }

                  return _EntryBubble(
                    entry: _entries[index],
                  );
                },
              ),
            ),

            // ====================================================
            // INPUT
            // ====================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                8,
                16,
                12,
              ),
              child: Row(
                children: [
                  Material(
                    color: AppColors.primary
                        .withValues(alpha: isDark ? 0.16 : 0.10),
                    shape: const CircleBorder(),
                    child: InkWell(
                      customBorder:
                          const CircleBorder(),
                      onTap:
                          _showImageSourceSheet,
                      child: const Padding(
                        padding: EdgeInsets.all(11),
                        child: Icon(
                          Icons.camera_alt_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: cardColor,
                        borderRadius:
                            BorderRadius.circular(24),
                        border: Border.all(
                          color: borderColor,
                        ),
                      ),
                      child: TextField(
                        controller:
                            _messageController,
                        onSubmitted: (_) =>
                            _sendText(),
                        minLines: 1,
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText:
                              'Ask about a product...',
                          hintStyle: TextStyle(
                            color: secondaryText,
                          ),
                          border:
                              InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                        ),
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 14,
                          color: primaryText,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  DecoratedBox(
                    decoration: const BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primaryDark,
                        ],
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: Material(
                      color: Colors.transparent,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder:
                            const CircleBorder(),
                        onTap: _sendText,
                        child: const Padding(
                          padding:
                              EdgeInsets.all(13),
                          child: Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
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

// ================================================================
// QUICK OPTION
// ================================================================

class _QuickOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding:
          const EdgeInsets.only(right: 8),
      child: Material(
        color: AppColors.primary
            .withValues(alpha: isDark ? 0.16 : 0.08),
        borderRadius:
            BorderRadius.circular(20),
        child: InkWell(
          borderRadius:
              BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 8,
            ),
            child: Row(
              children: [
                const SizedBox(width: 0),

                Icon(
                  icon,
                  color: AppColors.primary,
                  size: 16,
                ),

                const SizedBox(width: 5),

                Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 11,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        AppColors.primary,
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

// ================================================================
// SHEET OPTION
// ================================================================

class _SheetOption extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SheetOption({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final textColor =
        theme.textTheme.bodyLarge?.color ??
            (theme.brightness == Brightness.dark
                ? Colors.white
                : AppColors.textPrimary);

    return Material(
      color: theme.scaffoldBackgroundColor,
      borderRadius:
          BorderRadius.circular(14),
      child: InkWell(
        borderRadius:
            BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          child: Row(
            children: [
              const Icon(
                Icons.photo_camera_rounded,
                color: AppColors.primary,
                size: 22,
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 14,
                    fontWeight:
                        FontWeight.w600,
                    color: textColor,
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
// ENTRY BUBBLE
// ================================================================

class _EntryBubble extends StatelessWidget {
  final _ChatEntry entry;

  const _EntryBubble({
    required this.entry,
  });

  @override
  Widget build(BuildContext context) {
    switch (entry.type) {
      case _MessageType.userText:
        return _bubbleRow(
          context,
          isUser: true,
          child: _textBubble(
            context,
            entry.text!,
            isUser: true,
          ),
        );

      case _MessageType.userImage:
        return _bubbleRow(
          context,
          isUser: true,
          child: ClipRRect(
            borderRadius:
                BorderRadius.circular(16),
            child: Image.file(
              entry.image!,
              width: 160,
              height: 160,
              fit: BoxFit.cover,
            ),
          ),
        );

      case _MessageType.botText:
        return _bubbleRow(
          context,
          isUser: false,
          child: _textBubble(
            context,
            entry.text!,
            isUser: false,
          ),
        );

      case _MessageType.botVerdict:
        return _bubbleRow(
          context,
          isUser: false,
          child: _VerdictBubble(
            verdict: entry.verdict!,
          ),
        );
    }
  }

  Widget _bubbleRow(
    BuildContext context, {
    required bool isUser,
    required Widget child,
  }) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        mainAxisAlignment: isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment:
            CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 28,
              height: 28,
              decoration:
                  BoxDecoration(
                gradient:
                    const LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primaryDark,
                  ],
                ),
                borderRadius:
                    BorderRadius.circular(9),
              ),
              child: const Icon(
                Icons.smart_toy_rounded,
                color: Colors.white,
                size: 14,
              ),
            ),

            const SizedBox(width: 8),
          ],

          Flexible(
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _textBubble(
    BuildContext context,
    String text, {
    required bool isUser,
  }) {
    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final textColor =
        theme.textTheme.bodyLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    final bubbleColor =
        isUser
            ? AppColors.primary
            : theme.cardColor;

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE7EDE9);

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration:
          BoxDecoration(
        color: bubbleColor,
        borderRadius:
            const BorderRadius.only(
          topLeft:
              Radius.circular(16),
          topRight:
              Radius.circular(16),
          bottomLeft:
              Radius.circular(4),
          bottomRight:
              Radius.circular(16),
        ),
        border: isUser
            ? null
            : Border.all(
                color: borderColor,
              ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Roboto',
          fontSize: 13.5,
          height: 1.4,
          color: isUser
              ? Colors.white
              : textColor,
        ),
      ),
    );
  }
}

// ================================================================
// VERDICT BUBBLE
// ================================================================

class _VerdictBubble extends StatelessWidget {
  final _Verdict verdict;

  const _VerdictBubble({
    required this.verdict,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final color =
        AppTheme.statusColorFor(
      verdict.status,
    );

    final icon =
        verdict.status == 'Halal'
            ? Icons.check_circle_rounded
            : verdict.status == 'Haram'
                ? Icons.cancel_rounded
                : Icons.help_rounded;

    final textColor =
        theme.textTheme.bodyLarge?.color ??
            (isDark
                ? Colors.white
                : AppColors.textPrimary);

    final secondaryColor =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE7EDE9);

    return Container(
      padding:
          const EdgeInsets.all(14),
      constraints:
          const BoxConstraints(
        maxWidth: 280,
      ),
      decoration:
          BoxDecoration(
        color: theme.cardColor,
        borderRadius:
            const BorderRadius.only(
          topLeft:
              Radius.circular(16),
          topRight:
              Radius.circular(16),
          bottomLeft:
              Radius.circular(4),
          bottomRight:
              Radius.circular(16),
        ),
        border: Border.all(
          color: borderColor,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 20,
              ),

              const SizedBox(width: 8),

              Text(
                verdict.status,
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 15,
                  fontWeight:
                      FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            verdict.explanation,
            style: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 12.5,
              height: 1.4,
              color: secondaryColor,
            ),
          ),

          if (verdict.matchedTerms
              .isNotEmpty) ...[
            const SizedBox(height: 10),

            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: verdict
                  .matchedTerms
                  .map(
                    (term) {
                      return Container(
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration:
                            BoxDecoration(
                          color: color.withValues(
                            alpha: isDark
                                ? 0.18
                                : 0.12,
                          ),
                          borderRadius:
                              BorderRadius
                                  .circular(8),
                        ),
                        child: Text(
                          term,
                          style: TextStyle(
                            fontFamily:
                                'Roboto',
                            fontSize: 10,
                            fontWeight:
                                FontWeight.w700,
                            color: color,
                          ),
                        ),
                      );
                    },
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

// ================================================================
// ANALYZING
// ================================================================

class _AnalyzingBubble
    extends StatefulWidget {
  const _AnalyzingBubble();

  @override
  State<_AnalyzingBubble> createState() =>
      _AnalyzingBubbleState();
}

class _AnalyzingBubbleState
    extends State<_AnalyzingBubble>
    with SingleTickerProviderStateMixin {
  late final AnimationController
      _controller;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(
      vsync: this,
      duration:
          const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark =
        theme.brightness == Brightness.dark;

    final secondaryColor =
        theme.textTheme.bodyMedium?.color ??
            (isDark
                ? Colors.white70
                : AppColors.textSecondary);

    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.10)
        : const Color(0xFFE7EDE9);

    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration:
                BoxDecoration(
              gradient:
                  const LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primaryDark,
                ],
              ),
              borderRadius:
                  BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.smart_toy_rounded,
              color: Colors.white,
              size: 14,
            ),
          ),

          const SizedBox(width: 8),

          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            decoration:
                BoxDecoration(
              color: theme.cardColor,
              borderRadius:
                  const BorderRadius.only(
                topLeft:
                    Radius.circular(16),
                topRight:
                    Radius.circular(16),
                bottomLeft:
                    Radius.circular(4),
                bottomRight:
                    Radius.circular(16),
              ),
              border: Border.all(
                color: borderColor,
              ),
            ),
            child: Row(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                const SizedBox(
                  width: 14,
                  height: 14,
                  child:
                      CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation(
                      AppColors.primary,
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Text(
                  'Thinking...',
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontSize: 12.5,
                    color: secondaryColor,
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