import 'package:flutter_test/flutter_test.dart';
import 'package:number_generator_game/app.dart';

void main() {
  testWidgets('App opens', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Number Generator Game'), findsOneWidget);
  });
}