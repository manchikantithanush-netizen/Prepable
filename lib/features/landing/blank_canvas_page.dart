import 'package:material_ui/material_ui.dart';

import 'animated_logo_intro.dart';
import 'app_version_label.dart';
import 'intro_actions.dart';
import '../../ui/app_colors.dart';
import '../../ui/dot_grid_background.dart';

class BlankCanvasPage extends StatelessWidget {
  const BlankCanvasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.page,
      body: Stack(
        children: [
          Positioned.fill(child: DotGridBackground()),
          Positioned.fill(child: AnimatedLogoIntro()),
          Positioned.fill(child: AppVersionLabel()),
          Align(
            alignment: Alignment.bottomCenter,
            child: IntroActions(),
          ),
        ],
      ),
    );
  }
}
