import 'package:flutter/material.dart';

import '../../core/routes/app_routes.dart';
import '../../core/theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _emailFocusNode = FocusNode();
  final _passwordFocusNode = FocusNode();

  bool _obscurePassword = true;

  String? _emailError;
  String? _passwordError;

  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();

    _emailController.dispose();
    _passwordController.dispose();

    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();

    super.dispose();
  }

  // ============================================================
  // ANIMATION
  // ============================================================

  Animation<double> _fadeFor(double start, double end) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(
        start,
        end,
        curve: Curves.easeOut,
      ),
    );
  }

  Animation<Offset> _slideFor(double start, double end) {
    return Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      _fadeFor(start, end),
    );
  }

  Widget _staggered(int index, Widget child) {
    final start = 0.1 * index;
    final end = (start + 0.5).clamp(0.0, 1.0);

    return FadeTransition(
      opacity: _fadeFor(start, end),
      child: SlideTransition(
        position: _slideFor(start, end),
        child: child,
      ),
    );
  }

  // ============================================================
  // LOGIN VALIDATION
  // ============================================================

  void _login() {
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    String? emailError;
    String? passwordError;

    // ------------------------------------------------------------
    // EMAIL VALIDATION
    // ------------------------------------------------------------

    if (email.isEmpty) {
      emailError = 'Email is required';
    } else if (!_isValidEmail(email)) {
      emailError = 'Please enter a valid email address';
    }

    // ------------------------------------------------------------
    // PASSWORD VALIDATION
    // ------------------------------------------------------------

    if (password.isEmpty) {
      passwordError = 'Password is required';
    } else if (password.length < 6) {
      passwordError = 'Password must be at least 6 characters';
    }

    // ------------------------------------------------------------
    // SHOW ERRORS
    // ------------------------------------------------------------

    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
    });

    // ------------------------------------------------------------
    // IF INVALID → STOP HERE
    // ------------------------------------------------------------

    if (emailError != null || passwordError != null) {
      if (emailError != null) {
        _emailFocusNode.requestFocus();
      } else {
        _passwordFocusNode.requestFocus();
      }

      return;
    }

    // ------------------------------------------------------------
    // VALID LOGIN
    // ------------------------------------------------------------

    Navigator.of(context).pushReplacementNamed(
      AppRoutes.home,
    );
  }

  // ============================================================
  // EMAIL FORMAT
  // ============================================================

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    return emailRegex.hasMatch(email);
  }

  // ============================================================
  // CLEAR EMAIL ERROR
  // ============================================================

  void _onEmailChanged(String value) {
    if (_emailError != null) {
      setState(() {
        _emailError = null;
      });
    }
  }

  // ============================================================
  // CLEAR PASSWORD ERROR
  // ============================================================

  void _onPasswordChanged(String value) {
    if (_passwordError != null) {
      setState(() {
        _passwordError = null;
      });
    }
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? AppColors.darkBackground
        : AppColors.background;

    final surface = isDark
        ? AppColors.darkSurface
        : AppColors.surface;

    final textPrimary = isDark
        ? AppColors.darkTextPrimary
        : AppColors.textPrimary;

    final textSecondary = isDark
        ? AppColors.darkTextSecondary
        : AppColors.textSecondary;

    final border = isDark
        ? AppColors.darkBorder
        : AppColors.border;

    return Scaffold(
      backgroundColor: background,

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.stretch,
          children: [

            // ====================================================
            // CURVED GREEN HEADER
            // ====================================================

            ClipPath(
              clipper: _HeaderCurveClipper(),
              child: Container(
                height: 250,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.primaryLight,
                      AppColors.primaryDark,
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Center(
                    child: _staggered(
                      0,
                      Column(
                        mainAxisSize:
                            MainAxisSize.min,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration:
                                BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(
                                18,
                              ),
                            ),
                            child: const Icon(
                              Icons.qr_code_2_rounded,
                              color:
                                  AppColors.primary,
                              size: 34,
                            ),
                          ),

                          const SizedBox(height: 14),

                          const Text(
                            'Welcome Back',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight:
                                  FontWeight.w800,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            'Log in to continue scanning smart',
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              color: Colors.white
                                  .withValues(
                                alpha: 0.9,
                              ),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // ====================================================
            // FORM
            // ====================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(
                28,
                32,
                28,
                24,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.stretch,
                children: [

                  // ==================================================
                  // EMAIL
                  // ==================================================

                  _staggered(
                    1,
                    TextField(
                      controller:
                          _emailController,
                      focusNode:
                          _emailFocusNode,
                      keyboardType:
                          TextInputType.emailAddress,
                      textInputAction:
                          TextInputAction.next,

                      onChanged:
                          _onEmailChanged,

                      onSubmitted: (_) {
                        _passwordFocusNode
                            .requestFocus();
                      },

                      decoration:
                          InputDecoration(
                        labelText: 'Email',

                        prefixIcon:
                            const Icon(
                          Icons
                              .mail_outline_rounded,
                          color:
                              AppColors.primary,
                        ),

                        errorText:
                            _emailError,

                        filled: true,
                        fillColor: surface,

                        labelStyle:
                            TextStyle(
                          color:
                              textSecondary,
                        ),

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                          borderSide:
                              BorderSide(
                            color: border,
                          ),
                        ),

                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                          borderSide:
                              BorderSide(
                            color: border,
                          ),
                        ),

                        focusedBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                          borderSide:
                              const BorderSide(
                            color:
                                AppColors.primary,
                            width: 1.6,
                          ),
                        ),
                      ),

                      style: TextStyle(
                        color: textPrimary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ==================================================
                  // PASSWORD
                  // ==================================================

                  _staggered(
                    2,
                    TextField(
                      controller:
                          _passwordController,
                      focusNode:
                          _passwordFocusNode,

                      obscureText:
                          _obscurePassword,

                      textInputAction:
                          TextInputAction.done,

                      onChanged:
                          _onPasswordChanged,

                      onSubmitted: (_) {
                        _login();
                      },

                      decoration:
                          InputDecoration(
                        labelText: 'Password',

                        prefixIcon:
                            const Icon(
                          Icons
                              .lock_outline_rounded,
                          color:
                              AppColors.primary,
                        ),

                        suffixIcon:
                            IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons
                                    .visibility_off_outlined
                                : Icons
                                    .visibility_outlined,
                            color:
                                textSecondary,
                          ),

                          onPressed: () {
                            setState(() {
                              _obscurePassword =
                                  !_obscurePassword;
                            });
                          },
                        ),

                        errorText:
                            _passwordError,

                        filled: true,
                        fillColor: surface,

                        labelStyle:
                            TextStyle(
                          color:
                              textSecondary,
                        ),

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                          borderSide:
                              BorderSide(
                            color: border,
                          ),
                        ),

                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                          borderSide:
                              BorderSide(
                            color: border,
                          ),
                        ),

                        focusedBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(
                            14,
                          ),
                          borderSide:
                              const BorderSide(
                            color:
                                AppColors.primary,
                            width: 1.6,
                          ),
                        ),
                      ),

                      style: TextStyle(
                        color: textPrimary,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // ==================================================
                  // FORGOT PASSWORD
                  // ==================================================

                  _staggered(
                    3,
                    Align(
                      alignment:
                          Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},

                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            color:
                                AppColors.primary,
                            fontWeight:
                                FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ==================================================
                  // LOGIN BUTTON
                  // ==================================================

                  _staggered(
                    4,
                    DecoratedBox(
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
                            BorderRadius.circular(
                          16,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors
                                .primary
                                .withValues(
                              alpha: 0.3,
                            ),
                            blurRadius: 16,
                            offset:
                                const Offset(
                              0,
                              8,
                            ),
                          ),
                        ],
                      ),

                      child: Material(
                        color:
                            Colors.transparent,

                        child: InkWell(
                          borderRadius:
                              BorderRadius.circular(
                            16,
                          ),

                          onTap: _login,

                          child:
                              const Padding(
                            padding:
                                EdgeInsets
                                    .symmetric(
                              vertical: 16,
                            ),

                            child: Center(
                              child: Text(
                                'Log In',
                                style:
                                    TextStyle(
                                  fontFamily:
                                      'Roboto',
                                  color:
                                      Colors.white,
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ==================================================
                  // DIVIDER
                  // ==================================================

                  _staggered(
                    5,
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: border,
                          ),
                        ),

                        Padding(
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 12,
                          ),
                          child: Text(
                            'or continue with',
                            style: TextStyle(
                              fontFamily:
                                  'Roboto',
                              color:
                                  textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ),

                        Expanded(
                          child: Divider(
                            color: border,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ==================================================
                  // SOCIAL BUTTONS
                  // ==================================================

                  _staggered(
                    6,
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        _SocialButton(
                          icon: Icons
                              .g_mobiledata_rounded,
                        ),

                        const SizedBox(width: 16),

                        _SocialButton(
                          icon: Icons
                              .facebook_rounded,
                        ),

                        const SizedBox(width: 16),

                        _SocialButton(
                          icon: Icons.apple_rounded,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // ==================================================
                  // SIGN UP
                  // ==================================================

                  _staggered(
                    7,
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: TextStyle(
                            fontFamily:
                                'Roboto',
                            color:
                                textSecondary,
                            fontSize: 13,
                          ),
                        ),

                        GestureDetector(
                          onTap: () =>
                              Navigator.of(
                                context,
                              ).pushNamed(
                                AppRoutes.signup,
                              ),

                          child: const Text(
                            'Sign Up',
                            style:
                                TextStyle(
                              fontFamily:
                                  'Roboto',
                              color:
                                  AppColors.primary,
                              fontWeight:
                                  FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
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
// SOCIAL BUTTON
// ==================================================================

class _SocialButton extends StatelessWidget {
  final IconData icon;

  const _SocialButton({
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    final surface = isDark
        ? AppColors.darkSurface
        : AppColors.surface;

    final border = isDark
        ? AppColors.darkBorder
        : AppColors.border;

    final text = isDark
        ? AppColors.darkTextPrimary
        : AppColors.textPrimary;

    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: surface,
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color: border,
        ),
      ),
      child: Icon(
        icon,
        color: text,
        size: 26,
      ),
    );
  }
}

// ==================================================================
// HEADER CURVE
// ==================================================================

class _HeaderCurveClipper
    extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(
      0,
      size.height - 36,
    );

    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 36,
    );

    path.lineTo(
      size.width,
      0,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(
    CustomClipper<Path> oldClipper,
  ) =>
      false;
}