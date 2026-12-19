import 'package:flutter_test/flutter_test.dart';
import 'package:linq_smartmatch/main.dart';

void main() {
  testWidgets('LinQ SmartMatch app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const LinQApp());

    expect(find.text('LinQ SmartMatch'), findsOneWidget);
    expect(find.text('Find a Ride'), findsOneWidget);
    expect(find.text('Offer a Ride'), findsOneWidget);
  });
}