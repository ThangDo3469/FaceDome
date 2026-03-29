import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:face/main.dart';

void main() {
  testWidgets('App loads shell screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: FaceAttendanceApp()));
    await tester.pumpAndSettle();

    expect(find.text('Face Attendance Demo'), findsOneWidget);
  });
}
