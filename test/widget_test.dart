import 'package:flutter_test/flutter_test.dart';
import 'package:hw_43/app.dart';
import 'package:hw_43/app_config.dart';

void main() {
  testWidgets('Card game screen renders and deals cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MyApp(
        config: AppConfig(flavor: AppFlavor.dev, appTitle: 'Card Duel Test'),
      ),
    );

    expect(find.text('Карточная игра: старшая карта'), findsOneWidget);
    expect(find.text('Раздать карты'), findsOneWidget);

    await tester.tap(find.text('Раздать карты'));
    await tester.pump();

    expect(find.textContaining('Текущий счет:'), findsOneWidget);
  });
}
