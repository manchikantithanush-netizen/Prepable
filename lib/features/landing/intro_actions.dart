import 'package:material_ui/material_ui.dart';

import '../authentication/authentication_page.dart';
import '../onboarding/onboarding_page.dart';
import '../../navigation/app_page_route.dart';
import '../../ui/app_button.dart';
import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';

class IntroActions extends StatelessWidget {
  const IntroActions({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton.primary(
              label: 'Get started free',
              icon: Icons.arrow_forward_rounded,
              onPressed: () => _openAuthentication(
                context,
                AuthenticationMode.signUp,
              ),
            ),
            const SizedBox(height: 12),
            AppButton.secondary(
              label: 'I already have an account',
              onPressed: () => _openAuthentication(
                context,
                AuthenticationMode.signIn,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.black54,
                    textStyle: AppText.caption.copyWith(
                      fontSize: 11,
                      letterSpacing: 0.3,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Privacy & Terms'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).push(
                    slidePageRoute<void>(
                      builder: (_) => const OnboardingPage(),
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.ink,
                    textStyle: AppText.caption.copyWith(
                      fontSize: 12,
                      letterSpacing: 0.1,
                      color: AppColors.ink,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: const Text('Beta Guest Login'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openAuthentication(
    BuildContext context,
    AuthenticationMode mode,
  ) {
    Navigator.of(context).push(
      slidePageRoute<void>(
        builder: (_) => AuthenticationPage(initialMode: mode),
      ),
    );
  }
}
