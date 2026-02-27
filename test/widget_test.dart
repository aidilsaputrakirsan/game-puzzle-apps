import 'package:flutter_test/flutter_test.dart';
import 'package:puzzle_kids/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const PuzzleKidsApp());
    expect(find.text('PUZZLE KIDS'), findsOneWidget);
    expect(find.text('MAIN!'), findsOneWidget);
  });
}
