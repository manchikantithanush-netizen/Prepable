import 'package:material_ui/material_ui.dart';

import '../../ui/app_colors.dart';
import '../../ui/app_text.dart';

class AppVersionLabel extends StatelessWidget {
  const AppVersionLabel({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Align(
        alignment: Alignment.topLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, top: 8),
          child: Text(
            'v1.0.0',
            style: AppText.caption.copyWith(
              color: AppColors.muted,
              fontSize: 10,
              letterSpacing: 0.2,
            ),
          ),
        ),
      ),
    );
  }
}
