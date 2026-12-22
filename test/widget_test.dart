import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_chat/main.dart';
import 'package:mini_chat/widgets/message_bubble.dart';

void main() {
  testWidgets('Mini Chat displays sample messages, sends, blocks blanks, and translates',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MiniChatApp());

    // App bar title and sample messages
    expect(find.text('Mini Chat'), findsOneWidget);
    expect(find.byType(MessageBubble), findsNWidgets(5));
    expect(find.text('Good morning!'), findsOneWidget);
    expect(find.text('How are you?'), findsOneWidget);
    expect(find.text('I am fine, thank you.'), findsOneWidget);
    expect(find.text('Are you coming to the meeting?'), findsOneWidget);
    expect(find.text('Yes, I will be there at 10.'), findsOneWidget);

    // Block empty / spaces-only message
    await tester.enterText(find.byType(TextField), '   ');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();
    expect(find.byType(MessageBubble), findsNWidgets(5));

    // Send a valid message
    await tester.enterText(find.byType(TextField), 'See you soon!');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pumpAndSettle();
    expect(find.text('See you soon!'), findsOneWidget);

    // Scroll back to top and translate first message to Telugu and back to English
    await tester.drag(find.byType(ListView), const Offset(0, 500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Translate').first);
    await tester.pumpAndSettle();
    expect(find.text('శుభోదయం!'), findsOneWidget);

    await tester.tap(find.text('Show English').first);
    await tester.pumpAndSettle();
    expect(find.text('Good morning!'), findsOneWidget);
  });
}
