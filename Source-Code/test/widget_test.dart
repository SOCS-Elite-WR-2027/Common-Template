import 'package:dogparksnear/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DogParksNear shows splash then transitions to shell', (WidgetTester tester) async {
    await tester.pumpWidget(const DogParksNearApp());

    expect(find.text('DogParksNear'), findsOneWidget);
    expect(find.text('Find happy green spaces for your pup'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Green Valley Dog Park'), findsOneWidget);
    expect(find.text('Nearby Dog Parks'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsWidgets);
  });
}
