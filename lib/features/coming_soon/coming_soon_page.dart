import 'package:material_ui/material_ui.dart';

import '../landing/blank_canvas_page.dart';
import '../../navigation/app_page_route.dart';
import '../../ui/app_button.dart';
import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';

class ComingSoonPage extends StatelessWidget {
  const ComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.card,
      body: _ComingSoonContent(),
    );
  }
}

class _ComingSoonContent extends StatelessWidget {
  const _ComingSoonContent();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Expanded(
            child: Center(
              child: Text(
                'COMING SOON',
                style: AppText.pageTitle,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: AppButton.secondary(
              label: 'Back to start',
              icon: Icons.arrow_back_rounded,
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  slidePageRoute<void>(
                    builder: (_) => const BlankCanvasPage(),
                  ),
                  (_) => false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
