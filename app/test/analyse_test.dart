import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:scamsathi/core/api_client.dart';
import 'package:scamsathi/core/redaction.dart';
import 'package:scamsathi/features/analyse_message/analyse_screen.dart';

void main() {
  test('hides numbers, IDs and link tokens', () {
    expect(redact('OTP 482913, pay ravi@upi http://a.in/x?t=abc'),
        'OTP [number], pay [id] http://a.in/x');
  });

  testWidgets('sends redacted text and shows the result', (tester) async {
    final api = ApiClient(MockClient((request) async {
      expect(jsonDecode(request.body)['text'], 'Share OTP [number]');
      return http.Response(
          jsonEncode({
            'level': 'high_risk',
            'reasons': [
              {'explanation': 'Asks for an OTP.'}
            ],
            'next_steps': ['Do not reply.'],
            'note': 'Automated check.',
          }),
          200);
    }));
    await tester.pumpWidget(MaterialApp(home: AnalyseScreen(api: api)));
    await tester.enterText(find.byType(TextField), 'Share OTP 482913');
    await tester.tap(find.text('Check message'));
    await tester.pumpAndSettle();
    expect(find.text('High risk'), findsOneWidget);
  });

  testWidgets('explains a server failure', (tester) async {
    final api =
        ApiClient(MockClient((_) async => http.Response('broken', 500)));
    await tester.pumpWidget(MaterialApp(home: AnalyseScreen(api: api)));
    await tester.enterText(find.byType(TextField), 'hello');
    await tester.tap(find.text('Check message'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Could not check'), findsOneWidget);
  });
}
