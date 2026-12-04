import 'package:flutter_test/flutter_test.dart';
import 'package:jobfinder/main.dart';

void main() {
  testWidgets('Splash screen shows JobFinder actions', (tester) async {
    await tester.pumpWidget(const JobFinderApp());
    await tester.pump();

    expect(find.text('JobFinder'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });
}
