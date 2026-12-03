import 'package:material_ui/material_ui.dart';

import 'features/landing/blank_canvas_page.dart';
import 'ui/app_colors.dart';

void main() {
  runApp(const StudyApp());
}

class StudyApp extends StatelessWidget {
  const StudyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Study App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.page,
      ),
      home: const BlankCanvasPage(),
    );
  }
}
