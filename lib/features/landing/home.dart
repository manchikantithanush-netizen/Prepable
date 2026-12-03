import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../ui/ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  VideoPlayerController? _videoController;
  late final AnimationController _entranceController;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    final controller = VideoPlayerController.asset(
      'ateliner-export-2026-12-01T16-23-16-508Z.mp4',
    );
    _videoController = controller;
    controller.initialize().then((_) {
      if (!mounted) return;
      controller
        ..setLooping(true)
        ..play();
      setState(() {});
      WidgetsBinding.instance.addPostFrameCallback((_) => _playEntrance());
    });
  }

  void _playEntrance() => _entranceController.forward(from: 0);

  @override
  void dispose() {
    _entranceController.dispose();
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _videoController;
    final isVideoReady = controller?.value.isInitialized ?? false;
    final screenWidth = MediaQuery.of(context).size.width;
    final width = (screenWidth * 0.74).clamp(230.0, 440.0);
    final videoHeight = isVideoReady
        ? width / controller!.value.aspectRatio
        : width;
    final slide = Tween<Offset>(
      begin: const Offset(0, 1.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: Curves.easeInOutCubicEmphasized,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.page,
      body: Stack(
        children: [
          // Dots cover the entire screen unconditionally
          Positioned.fill(
            child: CustomPaint(painter: _DotPainter()),
          ),
          SafeArea(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
                child: Column(
                  children: [
                    // Logo + tagline
                    SlideTransition(
                      position: slide,
                      child: SizedBox(
                        width: width,
                        height: videoHeight,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            if (isVideoReady)
                              AspectRatio(
                                aspectRatio: controller!.value.aspectRatio,
                                child: VideoPlayer(controller),
                              ),
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              child: Text(
                                'Predictive grades & exam intelligence.',
                                style: AppText.sectionHeader,
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Feature heading
                    Text(
                      'Your exams. Decoded.',
                      style: AppText.pageTitle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Know your score before test week starts.\nTurn syllabus chaos into a clear game plan.',
                      style: AppText.body.copyWith(color: AppColors.muted),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),

                    // Feature cards
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                        Expanded(
                          child: _FeatureCard(
                            icon: Icons.show_chart_rounded,
                            iconColor: AppColors.card,
                            iconBg: AppColors.blue,
                            title: 'Predict',
                            subtitle: 'Live odds',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FeatureCard(
                            icon: Icons.sync_rounded,
                            iconColor: AppColors.ink,
                            iconBg: AppColors.lime,
                            title: 'Sync',
                            subtitle: 'Smart pacing',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _FeatureCard(
                            icon: Icons.gps_fixed_rounded,
                            iconColor: AppColors.ink,
                            iconBg: AppColors.mutedFill,
                            title: 'Target',
                            subtitle: 'AP & IB 5s',
                          ),
                        ),
                      ],
                      ),
                    ),
                    const SizedBox(height: 14),

                    // High School row
                    const _SchoolRow(),
                    const SizedBox(height: 32),

                    // Buttons
                    AppButton.primary(
                      label: 'Get started free',
                      icon: Icons.arrow_forward_rounded,
                      onPressed: () {},
                    ),
                    const SizedBox(height: 12),
                    AppButton.secondary(
                      label: 'I already have an account',
                      onPressed: () {},
                    ),
                    const SizedBox(height: 18),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.muted,
                        textStyle: AppText.caption,
                      ),
                      child: const Text('Privacy & Terms'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ],
        ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: AppBox(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.ink, width: 2),
              ),
              child: Icon(icon, color: iconColor, size: 22),
            ),
            const SizedBox(height: 12),
            Text(title, style: AppText.cardTitle),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: AppText.caption.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _SchoolRow extends StatelessWidget {
  const _SchoolRow();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: CustomPaint(
        painter: HardShadowPainter(radius: 18),
        child: Container(
      decoration: BoxDecoration(
        color: AppColors.mutedFill,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.ink, width: 2),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 16, 14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.card,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.ink, width: 2),
              ),
              child: const Icon(
                Icons.school_rounded,
                color: AppColors.ink,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('High School & AP / IB', style: AppText.cardTitle),
                  const SizedBox(height: 2),
                  Text(
                    'Tailored grading curve',
                    style: AppText.caption.copyWith(color: AppColors.muted),
                  ),
                ],
              ),
            ),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.card,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.blue, width: 2),
              ),
              child: const Icon(
                Icons.check_rounded,
                color: AppColors.blue,
                size: 18,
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

class _DotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.ink;
    const spacing = 16.0;
    const radius = 1.2;
    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotPainter oldDelegate) => false;
}
