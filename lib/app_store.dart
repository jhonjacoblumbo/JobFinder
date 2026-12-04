import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class JobApplication {
  const JobApplication({
    required this.jobId,
    required this.jobTitle,
    required this.company,
    required this.appliedOn,
    this.status = 'Pending',
  });

  final String jobId;
  final String jobTitle;
  final String company;
  final DateTime appliedOn;
  final String status;

  Map<String, Object?> toJson() => {
    'jobId': jobId,
    'jobTitle': jobTitle,
    'company': company,
    'appliedOn': appliedOn.toIso8601String(),
    'status': status,
  };

  factory JobApplication.fromJson(Map<String, dynamic> json) => JobApplication(
    jobId: json['jobId'] as String,
    jobTitle: json['jobTitle'] as String,
    company: json['company'] as String,
    appliedOn: DateTime.parse(json['appliedOn'] as String),
    status: json['status'] as String? ?? 'Pending',
  );
}

class JobFinderStore extends ChangeNotifier {
  JobFinderStore._({this._preferences});

  final SharedPreferences? _preferences;

  String fullName = '';
  String email = '';
  String phone = '';
  String role = 'Applicant';
  String region = '';
  String province = '';
  String city = '';
  String barangay = '';
  String streetAddress = '';
  String careerObjective = '';
  String education = '';
  String workExperience = '';
  String skills = '';
  String training = '';
  String references = '';
  bool noWorkExperience = false;
  bool jobAlerts = true;
  bool applicationUpdates = true;
  bool savedJobAlerts = false;
  final Set<String> savedJobIds = {};
  final List<JobApplication> applications = [];

  static Future<JobFinderStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    final store = JobFinderStore._(preferences: preferences);
    final savedState = preferences.getString('jobfinder.appState');
    if (savedState != null) {
      store._readState(jsonDecode(savedState) as Map<String, dynamic>);
    }
    return store;
  }

  @visibleForTesting
  factory JobFinderStore.inMemory() => JobFinderStore._();

  bool get hasLocation =>
      region.trim().isNotEmpty &&
      province.trim().isNotEmpty &&
      city.trim().isNotEmpty &&
      barangay.trim().isNotEmpty;

  bool get hasResume =>
      fullName.trim().isNotEmpty &&
      email.trim().isNotEmpty &&
      phone.trim().isNotEmpty &&
      careerObjective.trim().isNotEmpty &&
      education.trim().isNotEmpty &&
      skills.trim().isNotEmpty &&
      (workExperience.trim().isNotEmpty || noWorkExperience);

  bool get readyToApply => hasLocation && hasResume;

  Future<void> startAccount({
    required String name,
    required String emailAddress,
    required String accountRole,
  }) async {
    fullName = name.trim();
    email = emailAddress.trim();
    role = accountRole;
    phone = '';
    region = '';
    province = '';
    city = '';
    barangay = '';
    streetAddress = '';
    careerObjective = '';
    education = '';
    workExperience = '';
    skills = '';
    training = '';
    references = '';
    noWorkExperience = false;
    savedJobIds.clear();
    applications.clear();
    await _saveAndNotify();
  }

  Future<void> updateAccount({
    required String name,
    required String emailAddress,
    required String phoneNumber,
  }) async {
    fullName = name.trim();
    email = emailAddress.trim();
    phone = phoneNumber.trim();
    await _saveAndNotify();
  }

  Future<void> updateResume({
    required String objective,
    required String educationDetails,
    required String experience,
    required String skillsList,
    required bool hasNoWorkExperience,
    required String trainingDetails,
    required String referencesDetails,
  }) async {
    careerObjective = objective.trim();
    education = educationDetails.trim();
    workExperience = experience.trim();
    skills = skillsList.trim();
    noWorkExperience = hasNoWorkExperience;
    training = trainingDetails.trim();
    references = referencesDetails.trim();
    await _saveAndNotify();
  }

  Future<void> updateLocation({
    required String regionName,
    required String provinceName,
    required String cityName,
    required String barangayName,
    required String street,
  }) async {
    region = regionName.trim();
    province = provinceName.trim();
    city = cityName.trim();
    barangay = barangayName.trim();
    streetAddress = street.trim();
    await _saveAndNotify();
  }

  bool isSaved(String jobId) => savedJobIds.contains(jobId);

  Future<void> toggleSaved(String jobId) async {
    if (!savedJobIds.add(jobId)) {
      savedJobIds.remove(jobId);
    }
    await _saveAndNotify();
  }

  bool hasApplied(String jobId) =>
      applications.any((application) => application.jobId == jobId);

  Future<bool> apply({
    required String jobId,
    required String jobTitle,
    required String company,
  }) async {
    if (hasApplied(jobId)) return false;
    applications.insert(
      0,
      JobApplication(
        jobId: jobId,
        jobTitle: jobTitle,
        company: company,
        appliedOn: DateTime.now(),
      ),
    );
    await _saveAndNotify();
    return true;
  }

  Future<void> withdraw(String jobId) async {
    applications.removeWhere((application) => application.jobId == jobId);
    await _saveAndNotify();
  }

  Future<void> updateSettings({
    required bool enableJobAlerts,
    required bool enableApplicationUpdates,
    required bool enableSavedJobAlerts,
  }) async {
    jobAlerts = enableJobAlerts;
    applicationUpdates = enableApplicationUpdates;
    savedJobAlerts = enableSavedJobAlerts;
    await _saveAndNotify();
  }

  Future<void> _saveAndNotify() async {
    final preferences = _preferences;
    if (preferences != null) {
      final saved = await preferences.setString(
        'jobfinder.appState',
        jsonEncode(_toJson()),
      );
      if (!saved) {
        throw StateError(
          'JobFinder could not save your changes on this device.',
        );
      }
    }
    notifyListeners();
  }

  Map<String, Object?> _toJson() => {
    'fullName': fullName,
    'email': email,
    'phone': phone,
    'role': role,
    'region': region,
    'province': province,
    'city': city,
    'barangay': barangay,
    'streetAddress': streetAddress,
    'careerObjective': careerObjective,
    'education': education,
    'workExperience': workExperience,
    'skills': skills,
    'training': training,
    'references': references,
    'noWorkExperience': noWorkExperience,
    'jobAlerts': jobAlerts,
    'applicationUpdates': applicationUpdates,
    'savedJobAlerts': savedJobAlerts,
    'savedJobIds': savedJobIds.toList(),
    'applications': applications
        .map((application) => application.toJson())
        .toList(),
  };

  void _readState(Map<String, dynamic> state) {
    fullName = state['fullName'] as String? ?? '';
    email = state['email'] as String? ?? '';
    phone = state['phone'] as String? ?? '';
    role = state['role'] as String? ?? 'Applicant';
    region = state['region'] as String? ?? '';
    province = state['province'] as String? ?? '';
    city = state['city'] as String? ?? '';
    barangay = state['barangay'] as String? ?? '';
    streetAddress = state['streetAddress'] as String? ?? '';
    careerObjective = state['careerObjective'] as String? ?? '';
    education = state['education'] as String? ?? '';
    workExperience = state['workExperience'] as String? ?? '';
    skills = state['skills'] as String? ?? '';
    training = state['training'] as String? ?? '';
    references = state['references'] as String? ?? '';
    noWorkExperience = state['noWorkExperience'] as bool? ?? false;
    jobAlerts = state['jobAlerts'] as bool? ?? true;
    applicationUpdates = state['applicationUpdates'] as bool? ?? true;
    savedJobAlerts = state['savedJobAlerts'] as bool? ?? false;
    savedJobIds
      ..clear()
      ..addAll((state['savedJobIds'] as List<dynamic>? ?? []).cast<String>());
    applications
      ..clear()
      ..addAll(
        (state['applications'] as List<dynamic>? ?? []).map(
          (item) => JobApplication.fromJson(item as Map<String, dynamic>),
        ),
      );
  }
}
