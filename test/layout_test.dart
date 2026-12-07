import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Test layout', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: Row(
          children: [
            SizedBox(
              width: double.infinity, // This will throw an error
              child: Text("Hello"),
            )
          ]
        )
      )
    ));
    expect(tester.takeException(), isNotNull);
  });
}
