import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:open_video_enhancer/src/ui/l10n.dart';
import 'package:open_video_enhancer/src/ui/split_compare.dart';

void main() {
  Future<void> pumpCompare(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: const SplitCompare(
          aspectRatio: 2,
          before: ColoredBox(color: Colors.red),
          after: ColoredBox(key: Key('after'), color: Colors.green),
        ),
      ),
    );
  }

  /// The left edge of the visible part of the enhanced picture.
  double enhancedStartsAt(WidgetTester tester) {
    final clip = tester.widget<ClipRect>(
      find
          .ancestor(
            of: find.byKey(const Key('after')),
            matching: find.byType(ClipRect),
          )
          .first,
    );
    return clip.clipper!.getClip(const Size(800, 400)).left;
  }

  testWidgets('starts with half of each picture', (tester) async {
    await pumpCompare(tester);
    expect(enhancedStartsAt(tester), 400);
  });

  testWidgets('moves the divider when it is dragged', (tester) async {
    await pumpCompare(tester);

    await tester.drag(find.byIcon(Icons.compare_arrows), const Offset(-200, 0));
    await tester.pump();
    expect(enhancedStartsAt(tester), closeTo(200, 20));

    await tester.drag(find.byIcon(Icons.compare_arrows), const Offset(900, 0));
    await tester.pump();
    expect(enhancedStartsAt(tester), 800);
  });

  testWidgets('keeps the divider in place while the picture is zoomed', (
    tester,
  ) async {
    await pumpCompare(tester);

    final viewer = tester.widget<InteractiveViewer>(
      find.byType(InteractiveViewer),
    );
    viewer.transformationController!.value = Matrix4.identity()
      ..translateByDouble(-400, -200, 0, 1)
      ..scaleByDouble(2, 2, 1, 1);
    await tester.pump();

    expect(enhancedStartsAt(tester), 400);
    expect(
      tester.getCenter(find.byIcon(Icons.compare_arrows)).dx,
      closeTo(400, 0.5),
    );
  });
}
