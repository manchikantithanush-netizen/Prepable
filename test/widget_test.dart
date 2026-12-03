import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:studyapp/features/authentication/authentication_page.dart';
import 'package:studyapp/features/coming_soon/coming_soon_page.dart';
import 'package:studyapp/features/landing/blank_canvas_page.dart';
import 'package:studyapp/features/landing/intro_actions.dart';
import 'package:studyapp/features/landing/intro_highlights.dart';
import 'package:studyapp/features/landing/intro_stickers.dart';
import 'package:studyapp/features/onboarding/onboarding_page.dart';
import 'package:studyapp/main.dart';
import 'package:studyapp/ui/arrow_button.dart';
import 'package:studyapp/ui/app_colors.dart';
import 'package:studyapp/ui/dot_grid_background.dart';

void main() {
  testWidgets('home shows the animated logo intro over the dot grid', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudyApp());

    expect(find.byType(BlankCanvasPage), findsOneWidget);
    expect(find.text('v1.0.0'), findsOneWidget);
    expect(find.byType(DotGridBackground), findsOneWidget);
    expect(find.byType(CustomPaint), findsOneWidget);
    expect(find.text('Your exams. Decoded.'), findsOneWidget);
    expect(find.text('GET STARTED FREE'), findsOneWidget);
    expect(find.text('I ALREADY HAVE AN ACCOUNT'), findsOneWidget);
    expect(find.text('Privacy & Terms'), findsOneWidget);
    expect(find.text('Beta Guest Login'), findsOneWidget);
    expect(find.byType(IntroActions), findsOneWidget);
    expect(find.byType(IntroHighlights), findsOneWidget);
    expect(find.byType(IntroStickers), findsOneWidget);
    expect(find.byType(IntroStickerRow), findsOneWidget);
    expect(find.text('PREDICT & ACE'), findsOneWidget);
    expect(find.text('NO CRAMMING'), findsOneWidget);
    expect(find.text('LIVE ODDS'), findsOneWidget);
    expect(find.text('SMART PACING'), findsOneWidget);
    expect(find.text('AP & IB READY'), findsOneWidget);
    expect(find.text('STAY ON TRACK'), findsOneWidget);
    expect(find.text('PLAN AHEAD'), findsOneWidget);
    expect(find.text('Predict'), findsOneWidget);
    expect(find.text('Sync'), findsOneWidget);
    expect(find.text('Target'), findsOneWidget);
    expect(
      tester.getSize(find.bySemanticsLabel('Predict, live odds')).width,
      greaterThan(100),
    );
    expect(
      tester.getSize(find.bySemanticsLabel('Sync, smart pacing')).height,
      greaterThan(
        tester.getSize(find.bySemanticsLabel('Predict, live odds')).height,
      ),
    );
    expect(find.text('High School & AP / IB'), findsOneWidget);
    expect(
      find.textContaining('Know your score before test week starts.'),
      findsOneWidget,
    );
    expect(find.byType(Scaffold), findsOneWidget);
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor,
      AppColors.page,
    );
  });

  testWidgets('intro actions open sign up and sign in screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudyApp());

    await tester.tap(find.text('GET STARTED FREE'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(AuthenticationPage), findsOneWidget);
    expect(find.byType(ArrowButton), findsOneWidget);
    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('you@example.com'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);

    await tester.tap(find.text('Sign in'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
  });

  testWidgets('beta guest login opens onboarding directly', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const StudyApp());
    await tester.tap(find.text('Beta Guest Login'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingPage), findsOneWidget);
    expect(find.text('A FEW QUESTIONS'), findsOneWidget);
  });

  testWidgets('onboarding advances through its four setup steps', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: OnboardingPage()),
    );

    expect(find.text('A FEW QUESTIONS'), findsOneWidget);
    expect(find.text('Welcome'), findsOneWidget);
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    expect(find.text('Your curriculum'), findsOneWidget);

    await tester.tap(find.text('IB'));
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    expect(find.text('Your subjects'), findsOneWidget);

    await tester.tap(find.text('Physics'));
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    expect(find.text('Grade breakdown'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('Set this up later'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit Periodic Test 1'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Unit Tests');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Unit Tests'), findsOneWidget);

    await tester.tap(find.text('FINISH SETUP'));
    await tester.pumpAndSettle();
    expect(find.byType(ComingSoonPage), findsOneWidget);
    expect(find.text('COMING SOON'), findsOneWidget);
    expect(find.text('BACK TO START'), findsOneWidget);

    await tester.tap(find.text('BACK TO START'));
    await tester.pumpAndSettle();
    expect(find.byType(BlankCanvasPage), findsOneWidget);
  });

  testWidgets('cancelling custom subject entry leaves the list unchanged', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: OnboardingPage()),
    );
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add a custom subject'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('Select all that apply'), findsOneWidget);
  });
}
