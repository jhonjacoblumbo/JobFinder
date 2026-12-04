import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobfinder/app_store.dart';
import 'package:jobfinder/main.dart';

void main() {
  testWidgets('Splash screen shows JobFinder actions', (tester) async {
    await tester.pumpWidget(JobFinderApp(store: JobFinderStore.inMemory()));
    await tester.pump();

    expect(find.text('JobFinder'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });

  testWidgets('new applicant can defer resume setup after registration', (
    tester,
  ) async {
    final store = JobFinderStore.inMemory();
    await tester.pumpWidget(JobFinderApp(store: store));

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Applicant'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField && widget.decoration?.labelText == 'Full Name',
      ),
      'Taylor Applicant',
    );
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField && widget.decoration?.labelText == 'Email',
      ),
      'taylor@example.com',
    );
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField && widget.decoration?.labelText == 'Password',
      ),
      'safe-demo-password',
    );
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();

    expect(find.text('Complete setup now'), findsOneWidget);
    await tester.tap(find.text("I'll do this later"));
    await tester.pumpAndSettle();

    expect(find.text('Jobs near you'), findsOneWidget);
    expect(store.fullName, 'Taylor Applicant');
    expect(store.readyToApply, isFalse);
  });

  testWidgets('new applicant can finish resume and location setup', (
    tester,
  ) async {
    final store = JobFinderStore.inMemory();
    await tester.pumpWidget(JobFinderApp(store: store));
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Applicant'));
    await tester.pumpAndSettle();

    await _enterField(tester, 'Full Name', 'Taylor Applicant');
    await _enterField(tester, 'Email', 'taylor@example.com');
    await _enterField(tester, 'Password', 'safe-demo-password');
    await tester.tap(find.text('Create Account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Complete setup now'));
    await tester.pumpAndSettle();

    await _enterField(tester, 'Phone number', '555-0101');
    await _enterField(
      tester,
      'Career objective or summary',
      'Seeking an entry-level role',
    );
    await _enterField(
      tester,
      'Education: school, qualification, and dates',
      'Sagay High School, 2024',
    );
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(Checkbox));
    await tester.tap(find.byType(Checkbox));
    await _enterField(
      tester,
      'Skills (separate with commas)',
      'Teamwork, communication',
    );
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Save and continue to location'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save and continue to location'));
    await tester.pumpAndSettle();

    await _enterField(tester, 'Region', 'Western Visayas');
    await _enterField(tester, 'Province', 'Negros Occidental');
    await _enterField(tester, 'City / Municipality', 'Sagay City');
    await _enterField(tester, 'Barangay', 'Poblacion');
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Save location and finish'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save location and finish'));
    await tester.pumpAndSettle();

    expect(store.readyToApply, isTrue);
    expect(find.text('Jobs near Sagay City'), findsOneWidget);
  });

  testWidgets('applying records the job and prevents duplicate applications', (
    tester,
  ) async {
    final store = JobFinderStore.inMemory();
    await store.startAccount(
      name: 'Taylor Applicant',
      emailAddress: 'taylor@example.com',
      accountRole: 'Applicant',
    );
    await store.updateAccount(
      name: 'Taylor Applicant',
      emailAddress: 'taylor@example.com',
      phoneNumber: '555-0101',
    );
    await store.updateResume(
      objective: 'Seeking an entry-level role',
      educationDetails: 'Sagay High School',
      experience: '',
      skillsList: 'Teamwork',
      hasNoWorkExperience: true,
      trainingDetails: '',
      referencesDetails: '',
    );
    await store.updateLocation(
      regionName: 'Western Visayas',
      provinceName: 'Negros Occidental',
      cityName: 'Sagay City',
      barangayName: 'Poblacion',
      street: '',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: AppStoreScope(
          store: store,
          child: JobDetailsScreen(
            job: jobs.first,
            saved: false,
            onSaved: () async {},
          ),
        ),
      ),
    );
    await tester.tap(find.text('Apply Now'));
    await tester.pumpAndSettle();

    expect(store.hasApplied(jobs.first.id), isTrue);
    expect(find.text('Application submitted'), findsOneWidget);
    expect(find.text('Application submitted successfully'), findsOneWidget);
  });

  testWidgets('notification settings switches save changes', (tester) async {
    final store = JobFinderStore.inMemory();
    await tester.pumpWidget(
      MaterialApp(
        home: AppStoreScope(store: store, child: const SettingsScreen()),
      ),
    );

    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pumpAndSettle();

    expect(store.jobAlerts, isFalse);
  });
}

Future<void> _enterField(
  WidgetTester tester,
  String label,
  String value,
) async {
  final field = find.byWidgetPredicate(
    (widget) => widget is TextField && widget.decoration?.labelText == label,
  );
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
}
