import 'package:material_ui/material_ui.dart';

import '../onboarding/onboarding_page.dart';
import '../../navigation/app_page_route.dart';
import '../../ui/app_box.dart';
import '../../ui/app_button.dart';
import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';
import '../../ui/arrow_button.dart';
import '../../ui/dot_grid_background.dart';

enum AuthenticationMode { signIn, signUp }

class AuthenticationPage extends StatefulWidget {
  const AuthenticationPage({super.key, required this.initialMode});

  final AuthenticationMode initialMode;

  @override
  State<AuthenticationPage> createState() => _AuthenticationPageState();
}

class _AuthenticationPageState extends State<AuthenticationPage> {
  late AuthenticationMode _mode = widget.initialMode;

  bool get _isSignUp => _mode == AuthenticationMode.signUp;

  void _openOnboarding() {
    Navigator.of(context).push(
      slidePageRoute<void>(
        builder: (_) => const OnboardingPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = _isSignUp ? 'Create your account' : 'Welcome back';

    return Scaffold(
      backgroundColor: AppColors.page,
      body: Stack(
        children: [
          const Positioned.fill(child: DotGridBackground()),
          SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: ArrowButton(
                    label: 'Back',
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 440),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Icon(
                              Icons.auto_awesome_rounded,
                              color: AppColors.blue,
                              size: 32,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              title,
                              textAlign: TextAlign.center,
                              style: AppText.pageTitle.copyWith(fontSize: 28),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _isSignUp
                                  ? 'Start turning exam stress into a clear plan.'
                                  : 'Sign in to pick up where your study plan left off.',
                              textAlign: TextAlign.center,
                              style: AppText.body.copyWith(
                                color: AppColors.muted,
                              ),
                            ),
                            const SizedBox(height: 24),
                            AppBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (_isSignUp) ...[
                                    const _AuthField(
                                      label: 'Name',
                                      hint: 'Your name',
                                      textInputAction: TextInputAction.next,
                                    ),
                                    const SizedBox(height: 14),
                                  ],
                                  const _AuthField(
                                    label: 'Email',
                                    hint: 'you@example.com',
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                  ),
                                  const SizedBox(height: 14),
                                  const _AuthField(
                                    label: 'Password',
                                    hint: 'Enter your password',
                                    obscureText: true,
                                    textInputAction: TextInputAction.done,
                                  ),
                                  if (!_isSignUp) ...[
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: TextButton(
                                        onPressed: () {},
                                        child: Text(
                                          'Forgot password?',
                                          style: AppText.caption.copyWith(
                                            color: AppColors.blue,
                                            letterSpacing: 0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ] else ...[
                                    const SizedBox(height: 14),
                                  ],
                                  AppButton.primary(
                                    label: _isSignUp
                                        ? 'Create account'
                                        : 'Sign in',
                                    onPressed: _openOnboarding,
                                  ),
                                  const SizedBox(height: 18),
                                  const _OrDivider(),
                                  const SizedBox(height: 14),
                                  AppButton.secondary(
                                    label: 'Continue with Google',
                                    icon: Icons.g_mobiledata_rounded,
                                    onPressed: _openOnboarding,
                                  ),
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        _isSignUp
                                            ? 'Already have an account?'
                                            : "Don't have an account?",
                                        style: AppText.body.copyWith(
                                          fontSize: 13,
                                          color: AppColors.muted,
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () => setState(() {
                                          _mode = _isSignUp
                                              ? AuthenticationMode.signIn
                                              : AuthenticationMode.signUp;
                                        }),
                                        child: Text(
                                          _isSignUp ? 'Sign in' : 'Sign up',
                                          style: AppText.bodyMedium.copyWith(
                                            fontSize: 13,
                                            color: AppColors.blue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'By continuing, you agree to our Terms and Privacy Policy.',
                              textAlign: TextAlign.center,
                              style: AppText.caption.copyWith(
                                color: AppColors.muted,
                                fontSize: 10,
                                letterSpacing: 0,
                              ),
                            ),
                          ],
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
    );
  }
}

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.label,
    required this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.textInputAction,
  });

  final String label;
  final String hint;
  final TextInputType? keyboardType;
  final bool obscureText;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.caption.copyWith(letterSpacing: 0.2)),
        const SizedBox(height: 6),
        TextFormField(
          keyboardType: keyboardType,
          obscureText: obscureText,
          textInputAction: textInputAction,
          style: AppText.body,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppText.body.copyWith(color: AppColors.muted),
            filled: true,
            fillColor: AppColors.card,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 13,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.ink, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.blue, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.track)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR',
            style: AppText.caption.copyWith(
              color: AppColors.muted,
              fontSize: 10,
              letterSpacing: 0.6,
            ),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.track)),
      ],
    );
  }
}
