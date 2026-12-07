import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Test min row with expanded', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    child: Container(
                      color: Colors.yellow,
                      child: const Text("Hello"),
                    ),
                  )
                ]
              )
            ]
          )
        )
      )
    ));
    // If it pumps without error, the layout is valid.
    expect(tester.takeException(), isNull);
  });
}
