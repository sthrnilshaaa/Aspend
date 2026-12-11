import 'dart:io';

import 'package:aspends_tracker/core/const/app_constants.dart';
import 'package:aspends_tracker/core/repositories/settings_repository.dart';
import 'package:aspends_tracker/core/view_models/theme_view_model.dart';
import 'package:aspends_tracker/l10n/generated/app_localizations.dart';
import 'package:aspends_tracker/screens/about_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';

/// Optional: `--dart-define=ABOUT_SHOTS=<dir>` writes PNGs of the screen for
/// looking at the layout by eye.
const _shotsDir = String.fromEnvironment('ABOUT_SHOTS');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tempDir;
  late ThemeViewModel settings;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('aspends_about');
    Hive.init(tempDir.path);
    await Hive.openBox(AppConstants.settingsBox);
    PackageInfo.setMockInitialValues(
      appName: 'Aspends',
      packageName: 'org.x.aspend.ns',
      version: '5.13.5',
      buildNumber: '24',
      buildSignature: '',
    );
    if (_shotsDir.isNotEmpty) await _loadFonts();
  });

  setUp(() => settings = ThemeViewModel(SettingsRepository()));
  tearDown(() => settings.dispose());

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  Future<void> pump(WidgetTester tester,
      {required Size size,
      Locale locale = const Locale('en'),
      Brightness brightness = Brightness.light}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(ChangeNotifierProvider<ThemeViewModel>.value(
      value: settings,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF048753), brightness: brightness),
          scaffoldBackgroundColor: brightness == Brightness.dark
              ? const Color(0xFF0D0D0D)
              : const Color(0xFFFDFFFD),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const RepaintBoundary(child: AboutPage()),
      ),
    ));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  testWidgets('lays out on a phone and a tablet in several languages',
      (tester) async {
    for (final size in const [Size(320, 640), Size(360, 760), Size(900, 1100)]) {
      for (final locale in const [Locale('en'), Locale('ar'), Locale('de'), Locale('ru')]) {
        await pump(tester, size: size, locale: locale);
      }
    }
  });

  testWidgets('shows the installed version, the actions and every section',
      (tester) async {
    await pump(tester, size: const Size(360, 1900));
    expect(find.text('Version 5.13.5+24'), findsOneWidget);
    for (final label in ['Rate', 'Share', 'Source', 'Support']) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    expect(find.text('SthrKaran'), findsOneWidget);
    expect(find.text('nilshaaa'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Open Source Licenses'), findsOneWidget);
    expect(find.textContaining('Intelligent Interception'), findsOneWidget);

    if (_shotsDir.isNotEmpty) {
      await expectLater(find.byType(RepaintBoundary).first,
          matchesGoldenFile('$_shotsDir/about_phone_light.png'));
      await pump(tester,
          size: const Size(360, 1900), brightness: Brightness.dark);
      await expectLater(find.byType(RepaintBoundary).first,
          matchesGoldenFile('$_shotsDir/about_phone_dark.png'));
    }
  });

  testWidgets('tapping the version copies it', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String?;
      }
      return null;
    });
    await pump(tester, size: const Size(360, 1900));

    await tester.tap(find.text('Version 5.13.5+24'));
    await tester.pump();
    expect(copied, '5.13.5+24');
    expect(find.text('Version copied'), findsOneWidget);
    // The confirmation goes away by itself: let it finish sliding in
    // (its timer starts then), wait out the timer, then let it slide out.
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(find.text('Version copied'), findsNothing);
  });

  testWidgets('the licences row opens the licence page', (tester) async {
    await pump(tester, size: const Size(360, 1900));
    await tester.tap(find.text('Open Source Licenses'));
    await tester.pumpAndSettle();
    expect(find.byType(LicensePage), findsOneWidget);
  });
}

Future<void> _loadFonts() async {
  final dmSans = File('assets/font/DMSans_36pt-Bold.ttf').readAsBytes();
  for (final variant in ['regular', '500', '600', '700', '800', '900']) {
    final loader = FontLoader('DMSans_$variant')
      ..addFont(dmSans.then((b) => ByteData.view(b.buffer)));
    await loader.load();
  }
  const fonts = '/opt/flutter/bin/cache/artifacts/material_fonts';
  for (final e in {
    'MaterialIcons': '$fonts/MaterialIcons-Regular.otf',
    'Roboto': '$fonts/Roboto-Bold.ttf',
  }.entries) {
    final file = File(e.value);
    if (!file.existsSync()) continue;
    final loader = FontLoader(e.key)
      ..addFont(file.readAsBytes().then((b) => ByteData.view(b.buffer)));
    await loader.load();
  }
}
