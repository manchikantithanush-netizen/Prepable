import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import 'intro_highlights.dart';
import 'intro_stickers.dart';
import '../../ui/app_text.dart';

class AnimatedLogoIntro extends StatefulWidget {
  const AnimatedLogoIntro({super.key});

  @override
  State<AnimatedLogoIntro> createState() => _AnimatedLogoIntroState();
}

class _AnimatedLogoIntroState extends State<AnimatedLogoIntro> {
  late final VideoPlayerController _videoController;
  late final Future<void> _videoInitialization;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.asset(
      'ateliner-export-2026-12-01T16-23-16-508Z.mp4',
    );
    _videoInitialization = _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    await _videoController.initialize();
    await _videoController.setLooping(true);
    await _videoController.play();
  }

  @override
  void dispose() {
    _videoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - 32)
            .clamp(0.0, 440.0)
            .toDouble();
        const videoAspectRatio = 2324 / 1450;
        final videoHeight = width / videoAspectRatio;

        return Align(
          alignment: const Alignment(0, -0.5),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: width,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: width,
                    height: videoHeight + 44,
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          height: videoHeight,
                          child: FutureBuilder<void>(
                            future: _videoInitialization,
                            builder: (context, snapshot) {
                              if (snapshot.hasError) {
                                return ErrorWidget(snapshot.error!);
                              }
                              if (snapshot.connectionState !=
                                  ConnectionState.done) {
                                return const SizedBox.expand();
                              }
                              return SizedBox.expand(
                                child: VideoPlayer(_videoController),
                              );
                            },
                          ),
                        ),
                        Positioned.fill(
                          child: IntroStickers(videoHeight: videoHeight),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Your exams. Decoded.',
                                style: AppText.pageTitle,
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Know your score before test week starts.\n'
                                'Turn syllabus chaos into a clear game plan.',
                                style: AppText.body,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const IntroStickerRow(),
                  const SizedBox(height: 14),
                  const IntroHighlights(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
