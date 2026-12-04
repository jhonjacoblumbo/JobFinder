import 'package:flutter_test/flutter_test.dart';
import 'package:jobfinder/app_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'resume, location, applications, and settings persist locally',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = await JobFinderStore.load();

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
        objective: 'Looking for an entry-level role',
        educationDetails: 'Sagay High School, 2024',
        experience: '',
        skillsList: 'Communication, teamwork',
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

      expect(store.readyToApply, isTrue);
      expect(
        await store.apply(
          jobId: 'company::role',
          jobTitle: 'Role',
          company: 'Company',
        ),
        isTrue,
      );
      expect(
        await store.apply(
          jobId: 'company::role',
          jobTitle: 'Role',
          company: 'Company',
        ),
        isFalse,
      );
      await store.updateSettings(
        enableJobAlerts: false,
        enableApplicationUpdates: true,
        enableSavedJobAlerts: true,
      );

      final restored = await JobFinderStore.load();
      expect(restored.fullName, 'Taylor Applicant');
      expect(restored.city, 'Sagay City');
      expect(restored.readyToApply, isTrue);
      expect(restored.applications, hasLength(1));
      expect(restored.jobAlerts, isFalse);
      expect(restored.applicationUpdates, isTrue);
      expect(restored.savedJobAlerts, isTrue);

      await restored.withdraw('company::role');
      expect(restored.applications, isEmpty);
    },
  );
}
