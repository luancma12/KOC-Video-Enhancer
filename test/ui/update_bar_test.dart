import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:open_video_enhancer/src/ui/update_bar.dart';
import 'package:open_video_enhancer/src/update_check.dart';

void main() {
  var downloads = 0;

  Future<void> pumpBar(WidgetTester tester, {required String latest}) async {
    downloads = 0;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: Scaffold(
          body: UpdateBar(
            checker: UpdateChecker(
              currentVersion: () async => '1.1.0',
              client: MockClient(
                (request) async =>
                    http.Response(jsonEncode({'tag_name': latest}), 200),
              ),
            ),
            onDownload: () => downloads++,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('tells about a newer release', (tester) async {
    await pumpBar(tester, latest: 'v1.2.0+3');

    expect(
      find.text('Version 1.2.0 of Open Video Enhancer is available.'),
      findsOneWidget,
    );
  });

  testWidgets('stays hidden when the application is up to date', (
    tester,
  ) async {
    await pumpBar(tester, latest: 'v1.1.0+2');

    expect(find.textContaining('is available'), findsNothing);
    expect(find.text('Download'), findsNothing);
  });

  testWidgets('offers the download', (tester) async {
    await pumpBar(tester, latest: 'v1.2.0+3');

    await tester.tap(find.text('Download'));

    expect(downloads, 1);
  });

  testWidgets('goes away when it is closed', (tester) async {
    await pumpBar(tester, latest: 'v1.2.0+3');

    await tester.tap(find.byTooltip('Close'));
    await tester.pump();

    expect(find.textContaining('is available'), findsNothing);
  });
}
