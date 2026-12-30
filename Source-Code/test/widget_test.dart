import 'package:dogparksnear/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('DogParksNear shell renders park list', (WidgetTester tester) async {
    await tester.pumpWidget(const DogParksNearApp());

    expect(find.text('DogParksNear'), findsOneWidget);
    expect(find.text('Green Valley Dog Park'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);
  });
}
