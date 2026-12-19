import 'package:flutter_test/flutter_test.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:linq_smartmatch/main.dart';
import 'package:linq_smartmatch/client.dart' as app_client;
import 'package:linq_smartmatch_client/linq_smartmatch_client.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

void main() {
  testWidgets('renders the LinQ SmartMatch application shell', (tester) async {
    app_client.client = Client('http://localhost:18080')
      ..authSessionManager = FlutterAuthSessionManager();
    await tester.pumpWidget(const LinqApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
