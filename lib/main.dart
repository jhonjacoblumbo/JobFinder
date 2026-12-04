import 'package:flutter/material.dart';

const primary = Color(0xFF2563EB);
const accent = Color(0xFFFACC15);
const ink = Color(0xFF111827);
const muted = Color(0xFF64748B);
const canvas = Color(0xFFF3F4F6);

void main() => runApp(const JobFinderApp());

class JobFinderApp extends StatelessWidget {
  const JobFinderApp({super.key});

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
    );
  }
}

class Job {
  final String company, title, location, salary, type, setup, image;
  final double distance;
  final bool hiring;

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
  final email = TextEditingController(text: 'maria@email.com');
  final password = TextEditingController(text: 'password');
  final name = TextEditingController(text: 'Maria Santos');
  String? error;

  void submit() {
    if (!email.text.contains('@') || password.text.isEmpty) {
      setState(() => error = 'Enter a valid email and password.');
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
    );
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

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;
  final saved = <Job>{jobs[0]};

  @override
  Widget build(BuildContext context) {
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

  void toggleSaved(Job job) {
    setState(() {
      if (saved.contains(job)) {
        saved.remove(job);
      } else {
        saved.add(job);
      }
    });
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.saved,
    required this.onSavedChanged,
  });
  final Set<Job> saved;
  final void Function(Job) onSavedChanged;

  @override
  Widget build(BuildContext context) {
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
                  const Positioned(
                    left: 18,
                    bottom: 18,
                    child: _HiringBanner(),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 4, 20, 10),
              child: Text(
                'Jobs near you',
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
  const _HiringBanner();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bolt_rounded, color: accent),
          SizedBox(width: 6),
          Text(
            '12 companies are hiring near you',
            style: TextStyle(fontWeight: FontWeight.w700),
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
  final void Function(Job) onSavedChanged;
  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  String query = '';
  String filter = 'All';

  @override
  Widget build(BuildContext context) {
    var results = jobs.where((job) {
      final matchesText = '${job.title} ${job.company}'.toLowerCase().contains(
        query.toLowerCase(),
      );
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
  final VoidCallback onSaved;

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
  final void Function(Job) onSavedChanged;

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
  final VoidCallback onSaved;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job Details'),
        actions: [
          IconButton(
            onPressed: onSaved,
            icon: Icon(saved ? Icons.bookmark : Icons.bookmark_border),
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
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Application submitted successfully'),
                ),
              );
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(54),
            ),
            child: const Text('Apply Now'),
          ),
        ],
      ),
    );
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
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: Color(0xFFEAF1FF),
                  child: Text(
                    'MS',
                    style: TextStyle(
                      color: primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Maria Santos',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text('maria@email.com', style: TextStyle(color: muted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _profileTile(
            context,
            Icons.description_outlined,
            'Resume',
            'Complete',
          ),
          _profileTile(
            context,
            Icons.location_on_outlined,
            'Location',
            'Sagay City',
          ),
          _profileTile(
            context,
            Icons.assignment_outlined,
            'Applications',
            '3 active',
          ),
          _profileTile(context, Icons.settings_outlined, 'Settings', ''),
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
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        leading: Icon(icon, color: primary),
        title: Text(title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(value, style: const TextStyle(color: muted)),
            const Icon(Icons.chevron_right_rounded),
          ],
        ),
      ),
    );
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
