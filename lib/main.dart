import 'package:flutter/material.dart';

import 'app_store.dart';

const primary = Color(0xFF2563EB);
const accent = Color(0xFFFACC15);
const ink = Color(0xFF111827);
const muted = Color(0xFF64748B);
const canvas = Color(0xFFF3F4F6);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await JobFinderStore.load();
  runApp(JobFinderApp(store: store));
}

class JobFinderApp extends StatelessWidget {
  const JobFinderApp({super.key, required this.store});

  final JobFinderStore store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobFinder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary),
      ),
      home: const SplashScreen(),
      builder: (context, child) =>
          AppStoreScope(store: store, child: child ?? const SizedBox.shrink()),
    );
  }
}

class AppStoreScope extends InheritedNotifier<JobFinderStore> {
  const AppStoreScope({
    super.key,
    required JobFinderStore store,
    required super.child,
  }) : super(notifier: store);

  static JobFinderStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStoreScope>();
    assert(scope != null, 'AppStoreScope is missing from the widget tree.');
    return scope!.notifier!;
  }
}

class Job {
  final String company, title, location, salary, type, setup, image;
  final double distance;
  final bool hiring;

  String get id => '$company::$title';

  const Job({
    required this.company,
    required this.title,
    required this.location,
    required this.salary,
    required this.type,
    required this.setup,
    required this.image,
    required this.distance,
    required this.hiring,
  });
}

const jobs = [
  Job(
    company: 'Cebu Pacific Cargo',
    title: 'Warehouse Associate',
    location: 'Sagay City',
    salary: 'PHP 18,000 - 22,000',
    type: 'Full-time',
    setup: 'On-site',
    image: 'CC',
    distance: 0.8,
    hiring: true,
  ),
  Job(
    company: 'Sagay Sugar Trading',
    title: 'Cashier',
    location: 'Sagay City',
    salary: 'PHP 12,000 - 15,000',
    type: 'Full-time',
    setup: 'On-site',
    image: 'SS',
    distance: 2.1,
    hiring: true,
  ),
  Job(
    company: 'Negros Garden Hotel',
    title: 'Front Desk Assistant',
    location: 'Sagay City',
    salary: 'PHP 15,000 - 18,000',
    type: 'Contract',
    setup: 'On-site',
    image: 'NG',
    distance: 5.4,
    hiring: false,
  ),
  Job(
    company: 'North Negros Digital',
    title: 'Junior Data Encoder',
    location: 'Bacolod City',
    salary: 'PHP 16,000 - 20,000',
    type: 'Full-time',
    setup: 'Hybrid',
    image: 'ND',
    distance: 18.3,
    hiring: false,
  ),
];

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            children: [
              const SizedBox(height: 24),
              const JobFinderLogo(size: 96),
              const SizedBox(height: 18),
              const Text(
                'JobFinder',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                  color: ink,
                ),
              ),
              const Text(
                'Find Jobs. Build Your Future.',
                style: TextStyle(fontSize: 16, color: muted),
              ),
              const SizedBox(height: 38),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF1FF),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      left: 34,
                      bottom: 35,
                      child: Icon(Icons.location_pin, size: 78, color: accent),
                    ),
                    Positioned(
                      right: 42,
                      top: 28,
                      child: Icon(Icons.work_rounded, size: 82, color: primary),
                    ),
                    Positioned(
                      bottom: 30,
                      child: Icon(
                        Icons.route_rounded,
                        size: 120,
                        color: primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AccountTypeScreen()),
                ),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Get Started',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  'Log In',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class JobFinderLogo extends StatelessWidget {
  const JobFinderLogo({super.key, this.size = 48});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(size * .25),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.work_outline_rounded,
            color: Colors.white,
            size: size * .54,
          ),
          Positioned(
            right: size * .09,
            top: size * .08,
            child: Container(
              width: size * .28,
              height: size * .28,
              decoration: const BoxDecoration(
                color: accent,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AccountTypeScreen extends StatelessWidget {
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'I am an...',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Choose how you want to use JobFinder.',
              style: TextStyle(color: muted),
            ),
            const SizedBox(height: 28),
            _choice(
              context,
              Icons.person_search_rounded,
              'Applicant',
              'Find jobs and grow your career',
              true,
            ),
            const SizedBox(height: 14),
            _choice(
              context,
              Icons.business_rounded,
              'Employer',
              'Hire talent and manage jobs',
              false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _choice(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
    bool applicant,
  ) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              LoginScreen(isRegistration: true, applicant: applicant),
        ),
      ),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF1FF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(subtitle, style: const TextStyle(color: muted)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.isRegistration = false,
    this.applicant = true,
  });
  final bool isRegistration, applicant;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  final name = TextEditingController();
  final phone = TextEditingController();
  String? error;

  Future<void> submit() async {
    if (widget.isRegistration && name.text.trim().isEmpty) {
      setState(() => error = 'Enter your full name.');
      return;
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(email.text.trim()) ||
        password.text.trim().isEmpty) {
      setState(() => error = 'Enter a valid email and password.');
      return;
    }
    try {
      if (widget.isRegistration) {
        final store = AppStoreScope.of(context);
        await store.startAccount(
          name: name.text,
          emailAddress: email.text,
          accountRole: widget.applicant ? 'Applicant' : 'Employer',
        );
        if (phone.text.trim().isNotEmpty) {
          await store.updateAccount(
            name: name.text,
            emailAddress: email.text,
            phoneNumber: phone.text,
          );
        }
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => widget.applicant
                ? const SetupPromptScreen()
                : const MainShell(),
          ),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainShell()),
        );
      }
    } catch (exception) {
      if (mounted) {
        setState(() => error = 'Could not save your account: $exception');
      }
    }
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const SplashScreen()),
          ),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('JobFinder'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const JobFinderLogo(),
            const SizedBox(height: 18),
            Text(
              widget.isRegistration ? 'Create your account' : 'Welcome back',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 24),
            if (widget.isRegistration) ...[
              TextField(
                controller: name,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Phone Number (optional)',
                  prefixIcon: Icon(Icons.phone_outlined),
                ),
              ),
              const SizedBox(height: 14),
            ],
            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: password,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            if (error != null) ...[
              const SizedBox(height: 12),
              Text(error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
              child: Text(widget.isRegistration ? 'Create Account' : 'Log In'),
            ),
            if (!widget.isRegistration)
              TextButton(
                onPressed: () {},
                child: const Text('Forgot Password?'),
              ),
            TextButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      LoginScreen(isRegistration: !widget.isRegistration),
                ),
              ),
              child: Text(
                widget.isRegistration
                    ? 'Already have an account? Log In'
                    : 'Create Account',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SetupPromptScreen extends StatelessWidget {
  const SetupPromptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Complete your profile')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.description_rounded, size: 52, color: primary),
            const SizedBox(height: 16),
            const Text(
              'A stronger start',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your resume and preferred location now to apply for nearby jobs. You can also do this later from your profile.',
              style: TextStyle(color: muted, height: 1.5),
            ),
            const SizedBox(height: 24),
            _SetupStep(
              number: '1',
              title: 'Build your resume',
              complete: store.hasResume,
            ),
            const SizedBox(height: 12),
            _SetupStep(
              number: '2',
              title: 'Choose your location',
              complete: store.hasLocation,
            ),
            const Spacer(),
            FilledButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ResumeEditorScreen(continueSetup: true),
                ),
              ),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
              child: const Text('Complete setup now'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const MainShell()),
                (_) => false,
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
              child: const Text("I'll do this later"),
            ),
          ],
        ),
      ),
    );
  }
}

class _SetupStep extends StatelessWidget {
  const _SetupStep({
    required this.number,
    required this.title,
    required this.complete,
  });

  final String number;
  final String title;
  final bool complete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: complete ? const Color(0xFFE5F6ED) : canvas,
            child: complete
                ? const Icon(Icons.check, color: Color(0xFF16834A))
                : Text(number, style: const TextStyle(color: primary)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
          Text(
            complete ? 'Complete' : 'To do',
            style: TextStyle(color: complete ? const Color(0xFF16834A) : muted),
          ),
        ],
      ),
    );
  }
}

class ResumeEditorScreen extends StatefulWidget {
  const ResumeEditorScreen({super.key, this.continueSetup = false});

  final bool continueSetup;

  @override
  State<ResumeEditorScreen> createState() => _ResumeEditorScreenState();
}

class _ResumeEditorScreenState extends State<ResumeEditorScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final objective = TextEditingController();
  final education = TextEditingController();
  final experience = TextEditingController();
  final skills = TextEditingController();
  final training = TextEditingController();
  final references = TextEditingController();
  bool noExperience = false;
  bool initialized = false;
  bool saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (initialized) return;
    final store = AppStoreScope.of(context);
    name.text = store.fullName;
    email.text = store.email;
    phone.text = store.phone;
    objective.text = store.careerObjective;
    education.text = store.education;
    experience.text = store.workExperience;
    skills.text = store.skills;
    training.text = store.training;
    references.text = store.references;
    noExperience = store.noWorkExperience;
    initialized = true;
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    phone.dispose();
    objective.dispose();
    education.dispose();
    experience.dispose();
    skills.dispose();
    training.dispose();
    references.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => saving = true);
    try {
      final store = AppStoreScope.of(context);
      await store.updateAccount(
        name: name.text,
        emailAddress: email.text,
        phoneNumber: phone.text,
      );
      await store.updateResume(
        objective: objective.text,
        educationDetails: education.text,
        experience: experience.text,
        skillsList: skills.text,
        hasNoWorkExperience: noExperience,
        trainingDetails: training.text,
        referencesDetails: references.text,
      );
      if (!mounted) return;
      if (widget.continueSetup) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const LocationEditorScreen(continueSetup: true),
          ),
        );
      } else {
        Navigator.pop(context);
      }
    } catch (exception) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save your resume: $exception')),
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resume')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Your information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            _editorField(name, 'Full name', required: true),
            _editorField(
              email,
              'Email',
              required: true,
              keyboardType: TextInputType.emailAddress,
              validator: (value) =>
                  value != null &&
                      RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value.trim())
                  ? null
                  : 'Enter a valid email address',
            ),
            _editorField(
              phone,
              'Phone number',
              required: true,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 12),
            const Text(
              'Resume',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            _editorField(
              objective,
              'Career objective or summary',
              required: true,
              maxLines: 3,
            ),
            _editorField(
              education,
              'Education: school, qualification, and dates',
              required: true,
              maxLines: 3,
            ),
            _editorField(
              experience,
              'Work experience: company, role, and dates',
              required: !noExperience,
              maxLines: 3,
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: noExperience,
              onChanged: (value) => setState(() {
                noExperience = value ?? false;
                if (noExperience) experience.clear();
              }),
              title: const Text('I have no work experience yet'),
              controlAffinity: ListTileControlAffinity.leading,
            ),
            _editorField(
              skills,
              'Skills (separate with commas)',
              required: true,
              maxLines: 2,
            ),
            _editorField(
              training,
              'Training, certificates, or licenses (optional)',
              maxLines: 2,
            ),
            _editorField(references, 'References (optional)', maxLines: 2),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: saving ? null : save,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
              child: Text(
                saving
                    ? 'Saving...'
                    : widget.continueSetup
                    ? 'Save and continue to location'
                    : 'Save resume',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LocationEditorScreen extends StatefulWidget {
  const LocationEditorScreen({super.key, this.continueSetup = false});

  final bool continueSetup;

  @override
  State<LocationEditorScreen> createState() => _LocationEditorScreenState();
}

class _LocationEditorScreenState extends State<LocationEditorScreen> {
  final formKey = GlobalKey<FormState>();
  final region = TextEditingController();
  final province = TextEditingController();
  final city = TextEditingController();
  final barangay = TextEditingController();
  final street = TextEditingController();
  bool initialized = false;
  bool saving = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (initialized) return;
    final store = AppStoreScope.of(context);
    region.text = store.region;
    province.text = store.province;
    city.text = store.city;
    barangay.text = store.barangay;
    street.text = store.streetAddress;
    initialized = true;
  }

  @override
  void dispose() {
    region.dispose();
    province.dispose();
    city.dispose();
    barangay.dispose();
    street.dispose();
    super.dispose();
  }

  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => saving = true);
    try {
      await AppStoreScope.of(context).updateLocation(
        regionName: region.text,
        provinceName: province.text,
        cityName: city.text,
        barangayName: barangay.text,
        street: street.text,
      );
      if (!mounted) return;
      if (widget.continueSetup) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const MainShell()),
          (_) => false,
        );
      } else {
        Navigator.pop(context);
      }
    } catch (exception) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save your location: $exception')),
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Preferred location')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Where are you looking?',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Enter your home location to find nearby jobs. You can change it at any time.',
              style: TextStyle(color: muted, height: 1.5),
            ),
            const SizedBox(height: 18),
            _editorField(region, 'Region', required: true),
            _editorField(province, 'Province', required: true),
            _editorField(city, 'City / Municipality', required: true),
            _editorField(barangay, 'Barangay', required: true),
            _editorField(street, 'Street / Address (optional)'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: saving ? null : save,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
              child: Text(
                saving
                    ? 'Saving...'
                    : widget.continueSetup
                    ? 'Save location and finish'
                    : 'Save location',
              ),
            ),
            if (widget.continueSetup) ...[
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MainShell()),
                  (_) => false,
                ),
                child: const Text('Choose my location later'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

Widget _editorField(
  TextEditingController controller,
  String label, {
  bool required = false,
  int maxLines = 1,
  TextInputType? keyboardType,
  String? Function(String?)? validator,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      minLines: maxLines == 1 ? 1 : maxLines,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        alignLabelWithHint: maxLines > 1,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        filled: true,
        fillColor: Colors.white,
      ),
      validator:
          validator ??
          (required
              ? (value) => value == null || value.trim().isEmpty
                    ? 'This field is required'
                    : null
              : null),
    ),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int index = widget.initialIndex;

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final saved = jobs.where((job) => store.isSaved(job.id)).toSet();
    final pages = [
      HomeScreen(saved: saved, onSavedChanged: toggleSaved),
      JobsScreen(saved: saved, onSavedChanged: toggleSaved),
      SavedScreen(saved: saved, onSavedChanged: toggleSaved),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.work_outline),
            selectedIcon: Icon(Icons.work),
            label: 'Jobs',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Future<void> toggleSaved(Job job) async {
    try {
      await AppStoreScope.of(context).toggleSaved(job.id);
    } catch (exception) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update saved jobs: $exception')),
        );
      }
    }
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.saved,
    required this.onSavedChanged,
  });
  final Set<Job> saved;
  final Future<void> Function(Job) onSavedChanged;

  @override
  Widget build(BuildContext context) {
    final location = AppStoreScope.of(context).city;
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Row(
                children: [
                  const JobFinderLogo(size: 44),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'JobFinder',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const NotificationsScreen(),
                      ),
                    ),
                    icon: const Badge(
                      child: Icon(Icons.notifications_none_rounded),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SearchAnchor(
                builder: (context, controller) {
                  return SearchBar(
                    hintText: 'Search jobs or companies',
                    leading: const Icon(Icons.search),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => JobsScreen(
                          saved: saved,
                          onSavedChanged: onSavedChanged,
                        ),
                      ),
                    ),
                    elevation: const WidgetStatePropertyAll(0),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  );
                },
                suggestionsBuilder: (context, controller) => [],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              height: 300,
              margin: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF1FF),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Stack(
                children: [
                  CustomPaint(
                    size: const Size.fromHeight(300),
                    painter: _MapPainter(),
                  ),
                  _mapPin(context, 55, 65, jobs[0], primary),
                  _mapPin(context, 210, 110, jobs[1], accent),
                  _mapPin(context, 145, 205, jobs[2], primary),
                  Positioned(
                    left: 18,
                    bottom: 18,
                    child: _HiringBanner(location: location),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 4, 20, 10),
              child: Text(
                location.isEmpty ? 'Jobs near you' : 'Jobs near $location',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            sliver: SliverList.separated(
              itemCount: jobs.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) => JobCard(
                job: jobs[index],
                saved: saved.contains(jobs[index]),
                onSaved: () => onSavedChanged(jobs[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapPin(
    BuildContext context,
    double left,
    double top,
    Job job,
    Color color,
  ) {
    return Positioned(
      left: left,
      top: top,
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => JobDetailsScreen(
              job: job,
              saved: saved.contains(job),
              onSaved: () => onSavedChanged(job),
            ),
          ),
        ),
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: const [
              BoxShadow(color: Color(0x22000000), blurRadius: 12),
            ],
          ),
          child: Icon(Icons.location_on_rounded, color: color, size: 34),
        ),
      ),
    );
  }
}

class _HiringBanner extends StatelessWidget {
  const _HiringBanner({required this.location});

  final String location;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.bolt_rounded, color: accent),
          const SizedBox(width: 6),
          Text(
            location.isEmpty
                ? 'Add your location in Profile'
                : 'Hiring near $location',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 16;
    canvas.drawLine(const Offset(0, 170), Offset(size.width, 95), paint);
    canvas.drawLine(
      Offset(size.width * .25, 0),
      Offset(size.width * .7, size.height),
      paint,
    );
    paint.color = const Color(0xFFDDE7F8);
    paint.strokeWidth = 4;
    canvas.drawLine(
      Offset(size.width * .1, 70),
      Offset(size.width * .9, 250),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class JobsScreen extends StatefulWidget {
  const JobsScreen({
    super.key,
    required this.saved,
    required this.onSavedChanged,
  });
  final Set<Job> saved;
  final Future<void> Function(Job) onSavedChanged;
  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  String query = '';
  String filter = 'All';

  @override
  Widget build(BuildContext context) {
    var results = jobs.where((job) {
      final matchesText = '${job.title} ${job.company} ${job.location}'
          .toLowerCase()
          .contains(query.toLowerCase());
      final matchesFilter = filter == 'All' || job.type == filter;
      return matchesText && matchesFilter;
    }).toList();
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Find a job',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          TextField(
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Job title or company',
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ['All', 'Full-time', 'Contract']
                  .map(
                    (value) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(value),
                        selected: filter == value,
                        onSelected: (_) => setState(() => filter = value),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '${results.length} jobs found',
            style: const TextStyle(color: muted, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          ...results.map(
            (job) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: JobCard(
                job: job,
                saved: widget.saved.contains(job),
                onSaved: () => widget.onSavedChanged(job),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.job,
    required this.saved,
    required this.onSaved,
  });
  final Job job;
  final bool saved;
  final Future<void> Function() onSaved;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              JobDetailsScreen(job: job, saved: saved, onSaved: onSaved),
        ),
      ),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF1FF),
                borderRadius: BorderRadius.circular(13),
              ),
              alignment: Alignment.center,
              child: Text(
                job.image,
                style: const TextStyle(
                  color: primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (job.hiring)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Hiring Now',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  if (job.hiring) const SizedBox(height: 6),
                  Text(
                    job.title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(job.company, style: const TextStyle(color: muted)),
                  const SizedBox(height: 8),
                  Text(job.location, style: const TextStyle(fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(
                    job.salary,
                    style: const TextStyle(
                      color: primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              onPressed: onSaved,
              icon: Icon(
                saved ? Icons.bookmark : Icons.bookmark_border,
                color: saved ? primary : muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SavedScreen extends StatelessWidget {
  const SavedScreen({
    super.key,
    required this.saved,
    required this.onSavedChanged,
  });
  final Set<Job> saved;
  final Future<void> Function(Job) onSavedChanged;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Saved jobs',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          if (saved.isEmpty)
            Container(
              height: 220,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.bookmark_border_rounded, size: 52, color: muted),
                  SizedBox(height: 10),
                  Text(
                    'No saved jobs yet',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            )
          else
            ...saved.map(
              (job) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: JobCard(
                  job: job,
                  saved: true,
                  onSaved: () => onSavedChanged(job),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class JobDetailsScreen extends StatelessWidget {
  const JobDetailsScreen({
    super.key,
    required this.job,
    required this.saved,
    required this.onSaved,
  });
  final Job job;
  final bool saved;
  final Future<void> Function() onSaved;

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final isSaved = store.isSaved(job.id);
    final alreadyApplied = store.hasApplied(job.id);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'),
        actions: [
          IconButton(
            onPressed: onSaved,
            icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF1FF),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        job.image,
                        style: const TextStyle(
                          color: primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.title,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            job.company,
                            style: const TextStyle(color: muted),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _chip(Icons.location_on_outlined, job.location),
                    _chip(Icons.payments_outlined, job.salary),
                    _chip(Icons.schedule_outlined, job.type),
                    _chip(Icons.apartment_outlined, job.setup),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'About the role',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text(
            'Join a growing team and help deliver excellent service. This role is ideal for an organized, motivated applicant who is ready to contribute on day one.',
            style: TextStyle(height: 1.6),
          ),
          const SizedBox(height: 18),
          const Text(
            'Requirements',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const _Bullet('High school graduate or equivalent'),
          const _Bullet('Good communication and teamwork skills'),
          const _Bullet('Available for in-person work'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: alreadyApplied ? null : () => _apply(context, store),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
            child: Text(alreadyApplied ? 'Application submitted' : 'Apply Now'),
          ),
        ],
      ),
    );
  }

  Future<void> _apply(BuildContext context, JobFinderStore store) async {
    if (!store.readyToApply) {
      final shouldSetUp = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Finish your profile first'),
          content: const Text(
            'Add your resume and preferred location before applying. You can complete both now or come back to this job later.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Not now'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Set up profile'),
            ),
          ],
        ),
      );
      if (shouldSetUp == true && context.mounted) {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SetupPromptScreen()),
        );
      }
      return;
    }

    try {
      final created = await store.apply(
        jobId: job.id,
        jobTitle: job.title,
        company: job.company,
      );
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              created
                  ? 'Application submitted successfully'
                  : 'You already applied for this job',
            ),
          ),
        );
      }
    } catch (exception) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not submit application: $exception')),
        );
      }
    }
  }

  Widget _chip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: canvas,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: primary),
          const SizedBox(width: 5),
          Text(text, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 7),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          '•  ',
          style: TextStyle(color: primary, fontWeight: FontWeight.w900),
        ),
        Expanded(child: Text(text)),
      ],
    ),
  );
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final initials = store.fullName
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part[0].toUpperCase())
        .join();
    final location = store.city.isEmpty
        ? 'Add your preferred location'
        : '${store.city}, ${store.province}';
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'My Profile',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: const Color(0xFFEAF1FF),
                  child: Text(
                    initials.isEmpty ? '?' : initials,
                    style: const TextStyle(
                      color: primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        store.fullName.isEmpty
                            ? 'Your profile'
                            : store.fullName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        store.email.isEmpty ? 'Add your email' : store.email,
                        style: const TextStyle(color: muted),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Edit resume and contact details',
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ResumeEditorScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.edit_outlined, color: primary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _profileTile(
            context,
            Icons.description_outlined,
            'Resume',
            store.hasResume ? 'Complete' : 'Add details',
            const ResumeEditorScreen(),
          ),
          _profileTile(
            context,
            Icons.location_on_outlined,
            'Location',
            location,
            const LocationEditorScreen(),
          ),
          _profileTile(
            context,
            Icons.assignment_outlined,
            'Applications',
            '${store.applications.length}',
            const ApplicationsScreen(),
          ),
          _profileTile(
            context,
            Icons.settings_outlined,
            'Settings',
            '',
            const SettingsScreen(),
          ),
          const SizedBox(height: 18),
          OutlinedButton(
            onPressed: () => Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const SplashScreen()),
              (_) => false,
            ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              foregroundColor: Colors.red,
            ),
            child: const Text('Log Out'),
          ),
        ],
      ),
    );
  }

  Widget _profileTile(
    BuildContext context,
    IconData icon,
    String title,
    String value,
    Widget screen,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        onTap: () =>
            Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
        leading: Icon(icon, color: primary),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (value.isNotEmpty)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 150),
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: muted),
                ),
              ),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
  }
}

class ApplicationsScreen extends StatelessWidget {
  const ApplicationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('My applications')),
      body: store.applications.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.assignment_outlined,
                      size: 56,
                      color: muted,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No applications yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Jobs you apply for will appear here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: muted),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MainShell(initialIndex: 1),
                        ),
                        (_) => false,
                      ),
                      child: const Text('Browse jobs'),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: store.applications.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final application = store.applications[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CircleAvatar(
                            backgroundColor: Color(0xFFEAF1FF),
                            child: Icon(Icons.work_outline, color: primary),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  application.jobTitle,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  application.company,
                                  style: const TextStyle(color: muted),
                                ),
                              ],
                            ),
                          ),
                          _statusPill(application.status),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Applied ${application.appliedOn.toLocal().toString().split(' ').first}',
                        style: const TextStyle(color: muted, fontSize: 12),
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () => _confirmWithdraw(
                            context,
                            store,
                            application.jobId,
                          ),
                          child: const Text('Withdraw application'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _statusPill(String status) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFEAF1FF),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      status,
      style: const TextStyle(
        color: primary,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Future<void> _confirmWithdraw(
    BuildContext context,
    JobFinderStore store,
    String jobId,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Withdraw application?'),
        content: const Text(
          'This removes the application from your tracking list.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Keep it'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await store.withdraw(jobId);
    } catch (exception) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not withdraw application: $exception')),
        );
      }
    }
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Notifications',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          const Text(
            'Choose which updates JobFinder should show you.',
            style: TextStyle(color: muted),
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            value: store.jobAlerts,
            onChanged: (value) => _update(context, store, jobAlerts: value),
            title: const Text('Job alerts'),
            subtitle: const Text('New jobs that match your interests'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            tileColor: Colors.white,
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            value: store.applicationUpdates,
            onChanged: (value) =>
                _update(context, store, applicationUpdates: value),
            title: const Text('Application updates'),
            subtitle: const Text('Status changes and interview reminders'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            tileColor: Colors.white,
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            value: store.savedJobAlerts,
            onChanged: (value) =>
                _update(context, store, savedJobAlerts: value),
            title: const Text('Saved job reminders'),
            subtitle: const Text('Updates about jobs you have saved'),
            contentPadding: const EdgeInsets.symmetric(horizontal: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            tileColor: Colors.white,
          ),
          const SizedBox(height: 22),
          const Text(
            'Account',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            leading: const Icon(Icons.person_outline, color: primary),
            title: const Text('Edit resume and contact details'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ResumeEditorScreen()),
            ),
          ),
          const SizedBox(height: 8),
          ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            leading: const Icon(Icons.location_on_outlined, color: primary),
            title: const Text('Edit preferred location'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const LocationEditorScreen()),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _update(
    BuildContext context,
    JobFinderStore store, {
    bool? jobAlerts,
    bool? applicationUpdates,
    bool? savedJobAlerts,
  }) async {
    try {
      await store.updateSettings(
        enableJobAlerts: jobAlerts ?? store.jobAlerts,
        enableApplicationUpdates:
            applicationUpdates ?? store.applicationUpdates,
        enableSavedJobAlerts: savedJobAlerts ?? store.savedJobAlerts,
      );
    } catch (exception) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save setting: $exception')),
        );
      }
    }
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      (
        'New job match',
        'Sagay Sugar Trading posted a Cashier role',
        '8 minutes ago',
      ),
      (
        'Application update',
        'Your application was moved to Interview',
        'Yesterday',
      ),
      ('Hiring Now', 'Cebu Pacific Cargo is actively hiring', 'Nov 30'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: notifications.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = notifications[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFEAF1FF),
                  child: Icon(Icons.notifications_outlined, color: primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.$1,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      Text(item.$2),
                      const SizedBox(height: 6),
                      Text(
                        item.$3,
                        style: const TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
