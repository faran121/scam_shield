import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:integration_test/integration_test.dart';
import 'package:scam_shield/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app opens the safety check console', (tester) async {
    final errorWidgetBuilder = ErrorWidget.builder;
    addTearDown(() => ErrorWidget.builder = errorWidgetBuilder);

    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Scam Shield'), findsOneWidget);
    expect(find.text('New safety check'), findsOneWidget);
    expect(find.text('Fast paths'), findsOneWidget);

    ErrorWidget.builder = errorWidgetBuilder;
  });
}
