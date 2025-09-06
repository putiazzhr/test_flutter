import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:test_login/login_form.dart' show LoginForm;

void main() {
  testWidgets('Form login renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoginForm(
            onLogin: (email, password) {},
          ),
        ),
      ),
    );

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });

  testWidgets('Form validation works', (WidgetTester tester) async {
    bool loginCalled = false;
    String? capturedEmail;
    String? capturedPassword;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: LoginForm(
            onLogin: (email, password) {
              loginCalled = true;
              capturedEmail = email;
              capturedPassword = password;
            },
          ),
        ),
      ),
    );

    // Input invalid
    await tester.enterText(find.byType(TextFormField).first, 'invalid');
    await tester.enterText(find.byType(TextFormField).last, '');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    expect(find.text('Masukkan email valid'), findsOneWidget);
    expect(find.text('Masukkan password'), findsOneWidget);
    expect(loginCalled, isFalse);

    // Input valid
    await tester.enterText(find.byType(TextFormField).first, 'test@example.com');
    await tester.enterText(find.byType(TextFormField).last, 'password123');
    await tester.tap(find.byType(ElevatedButton));
    await tester.pump();

    expect(loginCalled, isTrue);
    expect(capturedEmail, 'test@example.com');
    expect(capturedPassword, 'password123');
  });
}