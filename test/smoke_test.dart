import 'package:charades/app_lifecycle/app_lifecycle.dart';
import 'package:charades/audio/audio_controller.dart';
import 'package:charades/main.dart';
import 'package:charades/settings/settings.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestAudioController extends Fake implements AudioController {
  @override
  void attachDependencies(
    AppLifecycleStateNotifier lifecycleNotifier,
    SettingsController settingsController,
  ) {}

  @override
  void dispose() {}
}

void main() {
  testWidgets('opens settings and shows the instructions for a first game', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      MyApp(createAudioController: _TestAudioController.new),
    );

    expect(find.text('Play'), findsOneWidget);
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Sound FX'), findsOneWidget);
    expect(find.text('Vibrations'), findsOneWidget);

    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(find.text('Select category'), findsOneWidget);

    await tester.tap(find.text('Animals'));
    await tester.pumpAndSettle();
    expect(find.text('How to play'), findsOneWidget);
    expect(
      find.text('Hold phone landscape facing the describing team.'),
      findsOneWidget,
    );
  });
}
