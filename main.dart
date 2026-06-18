import 'package:flutter/material.dart';

void main() {
  runApp(const GeoBloodApp());
}

const _red = Color(0xFFE51C23);
const _deepRed = Color(0xFFBA1117);
const _rose = Color(0xFFFFECEF);
const _paper = Colors.white;
const _ink = Color(0xFF25212A);
const _muted = Color(0xFF7C7480);
const _line = Color(0xFFEDEDEF);
const _mapLand = Color(0xFFF3EFE8);
const _mapWater = Color(0xFFBFE8F2);

class GeoBloodApp extends StatelessWidget {
  const GeoBloodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GeoBlood',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _paper,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: _red,
          primary: _red,
          surface: _paper,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: _ink,
            fontSize: 31,
            fontWeight: FontWeight.w900,
            height: 1.04,
          ),
          headlineSmall: TextStyle(
            color: _ink,
            fontSize: 23,
            fontWeight: FontWeight.w900,
          ),
          titleLarge: TextStyle(
            color: _ink,
            fontSize: 19,
            fontWeight: FontWeight.w900,
          ),
          titleMedium: TextStyle(
            color: _ink,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
          bodyMedium: TextStyle(color: _muted, fontSize: 14, height: 1.35),
        ),
      ),
      home: const StartupScreen(),
    );
  }
}

const _demoName = 'Juan Dela Cruz';
const _demoEmail = 'juan@geoblood.test';
const _demoPassword = 'blood123';
const _demoPhone = '+63 917 240 8840';

class StartupScreen extends StatefulWidget {
  const StartupScreen({super.key});

  @override
  State<StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends State<StartupScreen> {
  bool _showAuth = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() => _showAuth = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showAuth) {
      return const AuthScreen();
    }

    return const Scaffold(
      backgroundColor: _red,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BloodLogo(
                size: 82,
                backgroundColor: Colors.white,
                iconColor: _red,
              ),
              SizedBox(height: 18),
              Text(
                'GeoBlood',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Nearby life savers on GPS',
                style: TextStyle(color: Colors.white, fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _registerMode = false;
  String? _error;

  final TextEditingController _nameController =
      TextEditingController(text: _demoName);
  final TextEditingController _emailController =
      TextEditingController(text: _demoEmail);
  final TextEditingController _passwordController =
      TextEditingController(text: _demoPassword);
  final TextEditingController _phoneController =
      TextEditingController(text: _demoPhone);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _useDemoValues() {
    setState(() {
      _error = null;
      _nameController.text = _demoName;
      _emailController.text = _demoEmail;
      _passwordController.text = _demoPassword;
      _phoneController.text = _demoPhone;
    });
  }

  void _submit() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    final validLogin = email == _demoEmail && password == _demoPassword;
    final validRegister = validLogin && name == _demoName && phone == _demoPhone;

    if (_registerMode ? validRegister : validLogin) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const AppShell()),
      );
      return;
    }

    setState(() {
      _error = _registerMode
          ? 'Use the predetermined demo profile values to register.'
          : 'Use the predetermined demo email and password to log in.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _paper,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 34, 22, 24),
          children: [
            const Align(alignment: Alignment.centerLeft, child: BloodLogo(size: 58)),
            const SizedBox(height: 18),
            Text(
              _registerMode ? 'Create your GeoBlood account' : 'Welcome back to GeoBlood',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),
            const Text(
              'Use the demo values below to continue to the dashboard.',
              style: TextStyle(color: _muted, fontSize: 14, height: 1.35),
            ),
            const SizedBox(height: 20),
            CardShell(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (_registerMode)
                    _AuthTextField(
                      label: 'Full Name',
                      controller: _nameController,
                      icon: Icons.person_outline,
                    ),
                  _AuthTextField(
                    label: 'Email',
                    controller: _emailController,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  _AuthTextField(
                    label: 'Password',
                    controller: _passwordController,
                    icon: Icons.lock_outline,
                    obscureText: true,
                  ),
                  if (_registerMode)
                    _AuthTextField(
                      label: 'Mobile Number',
                      controller: _phoneController,
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                  if (_error != null) ...[
                    const SizedBox(height: 2),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _error!,
                        style: const TextStyle(
                          color: _deepRed,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                  SizedBox(
                    height: 46,
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _submit,
                      style: FilledButton.styleFrom(
                        backgroundColor: _red,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      child: Text(_registerMode ? 'Register' : 'Log In'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 42,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _useDemoValues,
                      icon: const Icon(Icons.auto_fix_high, size: 18),
                      label: const Text('Use Demo Values'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: _red,
                        side: const BorderSide(color: _line),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        textStyle: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextButton(
              onPressed: () {
                setState(() {
                  _error = null;
                  _registerMode = !_registerMode;
                });
              },
              child: Text(
                _registerMode
                    ? 'Already have a demo account? Log in'
                    : 'Need a demo account? Register',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthTextField extends StatelessWidget {
  const _AuthTextField({
    required this.label,
    required this.controller,
    required this.icon,
    this.keyboardType,
    this.obscureText = false,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        decoration: _fieldDecoration(label).copyWith(
          labelText: label,
          prefixIcon: Icon(icon, color: _red, size: 19),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onOpenTab: (index) => setState(() => _tab = index)),
      const DonorScreen(),
      const NearbyMapScreen(),
      const BloodBankScreen(),
      const MoreScreen(),
    ];

    return Scaffold(
      body: pages[_tab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        type: BottomNavigationBarType.fixed,
        elevation: 6,
        backgroundColor: Colors.white,
        selectedItemColor: _red,
        unselectedItemColor: const Color(0xFF69707A),
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (index) => setState(() => _tab = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            activeIcon: Icon(Icons.map),
            label: 'Map',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital_outlined),
            activeIcon: Icon(Icons.local_hospital),
            label: 'Banks',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: 'More',
          ),
        ],
      ),
    );
  }
}

class BloodPage extends StatelessWidget {
  const BloodPage({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.actions = const [],
  });

  final String title;
  final String? subtitle;
  final Widget child;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 54,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Color(0xFFF4F4F5))),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      final navigator = Navigator.of(context);
                      if (navigator.canPop()) {
                        navigator.pop();
                      }
                    },
                    icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                    color: _ink,
                  ),
                  Expanded(
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: actions,
                    ),
                  ),
                ],
              ),
            ),
            if (subtitle != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 2),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium),
                ),
              ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenTab});

  final ValueChanged<int> onOpenTab;

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'GeoBlood',
      subtitle: 'Nearby life savers on GPS',
      actions: [
        IconButton.filledTonal(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none),
          color: _red,
          style: IconButton.styleFrom(backgroundColor: _rose),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            height: 156,
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: _red,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: _deepRed.withOpacity(.22),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack(
              children: [
                const Positioned(
                  right: -18,
                  bottom: -24,
                  child: _DonorHeroMark(size: Size(112, 120)),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Find blood donors near you',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 23,
                        fontWeight: FontWeight.w900,
                        height: 1.05,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Live donor and blood bank locations',
                      style: TextStyle(color: Colors.white, fontSize: 13),
                    ),
                    const SizedBox(height: 13),
                    SizedBox(
                      height: 36,
                      child: FilledButton.icon(
                        onPressed: () => onOpenTab(2),
                        icon: const Icon(Icons.my_location, size: 17),
                        label: const Text('Open Map'),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: _red,
                          textStyle: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: const [
              Expanded(child: MetricCard(value: '18', label: 'donors nearby')),
              SizedBox(width: 12),
              Expanded(child: MetricCard(value: '6', label: 'banks open')),
              SizedBox(width: 12),
              Expanded(child: MetricCard(value: '2.1', label: 'km closest')),
            ],
          ),
          const SizedBox(height: 18),
          SectionHeader(
            title: 'Quick actions',
            action: 'Map first',
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 1.18,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              ActionCard(
                label: 'Find Donor',
                icon: Icons.person_search,
                filled: true,
                onTap: () => onOpenTab(1),
              ),
              ActionCard(
                label: 'GPS Map',
                icon: Icons.map,
                onTap: () => onOpenTab(2),
              ),
              ActionCard(
                label: 'Blood Banks',
                icon: Icons.local_hospital,
                onTap: () => onOpenTab(3),
              ),
              ActionCard(
                label: 'Emergency',
                icon: Icons.bloodtype,
                filled: true,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const CreateRequestScreen(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: 'Urgent requests'),
          ...requests.map((request) => RequestCard(request: request)),
        ],
      ),
    );
  }
}

class DonorScreen extends StatelessWidget {
  const DonorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Find Donor',
      subtitle: 'Sorted by GPS distance',
      actions: [
        IconButton.filledTonal(
          onPressed: () {},
          icon: const Icon(Icons.tune),
          color: _red,
          style: IconButton.styleFrom(backgroundColor: _rose),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const SearchBox(hint: 'Search blood group, donor, barangay'),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                BloodGroupChip(label: 'A+', active: true),
                BloodGroupChip(label: 'B+'),
                BloodGroupChip(label: 'O-'),
                BloodGroupChip(label: 'AB+'),
                BloodGroupChip(label: 'Near me', icon: Icons.my_location),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...donors.map((donor) => DonorCard(donor: donor)),
        ],
      ),
    );
  }
}

class NearbyMapScreen extends StatelessWidget {
  const NearbyMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Nearby Map',
      subtitle: 'Donors, users, and blood banks',
      actions: [
        IconButton.filledTonal(
          onPressed: () {},
          icon: const Icon(Icons.gps_fixed),
          color: _red,
          style: IconButton.styleFrom(backgroundColor: _rose),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const SearchBox(hint: 'Use current GPS location'),
          const SizedBox(height: 14),
          const NearbyMapCard(),
          const SizedBox(height: 14),
          const MapLegend(),
          const SizedBox(height: 14),
          const SectionHeader(title: 'Closest live users'),
          ...donors.take(3).map((donor) => DonorCard(donor: donor, compact: true)),
          const SizedBox(height: 8),
          const SectionHeader(title: 'Closest blood banks'),
          ...bloodBanks.take(2).map((bank) => BloodBankCard(bank: bank)),
        ],
      ),
    );
  }
}

class BloodBankScreen extends StatelessWidget {
  const BloodBankScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Blood Banks',
      subtitle: 'Open facilities near you',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const SearchBox(hint: 'Search hospital or blood bank'),
          const SizedBox(height: 14),
          ...bloodBanks.map((bank) => BloodBankCard(bank: bank)),
        ],
      ),
    );
  }
}

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      MoreItem(
        icon: Icons.water_drop,
        label: 'Create Request Blood',
        page: const CreateRequestScreen(),
      ),
      MoreItem(
        icon: Icons.volunteer_activism,
        label: 'Create Donot Blood',
        page: const DonateBloodScreen(),
      ),
      MoreItem(
        icon: Icons.account_circle,
        label: 'Profile Details',
        page: const ProfileScreen(),
      ),
      MoreItem(
        icon: Icons.apartment,
        label: 'Blood Donat Organization',
        page: const OrganizationScreen(),
      ),
      MoreItem(
        icon: Icons.inbox,
        label: 'Inbox',
        page: const InboxScreen(),
      ),
      MoreItem(
        icon: Icons.chat_bubble,
        label: 'Direct Messages',
        page: const DirectMessagesScreen(),
      ),
      MoreItem(
        icon: Icons.notifications,
        label: 'Notification',
        page: const NotificationScreen(),
      ),
      MoreItem(
        icon: Icons.grid_on,
        label: 'Compatibility',
        page: const CompatibilityScreen(),
      ),
      MoreItem(
        icon: Icons.settings,
        label: 'Settings',
        page: const SettingsScreen(),
      ),
    ];

    return BloodPage(
      title: 'More',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          CardShell(
            color: _red,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: _red, size: 36),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Juan Dela Cruz',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text('Blood Group: B+', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const EditProfileScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.edit_square, color: Colors.white),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((item) => MoreMenuTile(item: item)),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'My Donor Card',
      subtitle: 'Location sharing enabled',
      actions: [
        IconButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const EditProfileScreen(),
            ),
          ),
          icon: const Icon(Icons.edit_square, color: _red, size: 20),
        ),
      ],
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: const [
          DonorProfileCard(),
          SizedBox(height: 16),
          SectionHeader(title: 'Blood group'),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              BloodGroupChip(label: 'A+'),
              BloodGroupChip(label: 'A-'),
              BloodGroupChip(label: 'B+', active: true),
              BloodGroupChip(label: 'B-'),
              BloodGroupChip(label: 'O+'),
              BloodGroupChip(label: 'O-'),
              BloodGroupChip(label: 'AB+'),
              BloodGroupChip(label: 'AB-'),
            ],
          ),
          SizedBox(height: 18),
          AvailabilityCard(),
          SizedBox(height: 14),
          InfoTile(icon: Icons.location_on, label: 'GPS Area', value: 'Cebu City, 6000'),
          InfoTile(icon: Icons.phone, label: 'Phone', value: '+63 917 240 8840'),
          InfoTile(icon: Icons.calendar_month, label: 'Last Donation', value: 'March 12, 2026'),
        ],
      ),
    );
  }
}

class CreateRequestScreen extends StatelessWidget {
  const CreateRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Create Request',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: const [
          AppTextField(label: 'Post Title', hint: 'Type title'),
          AppSelectField(label: 'Select Group', value: 'B+'),
          AppTextField(label: 'Amount of Request Blood', hint: 'Type how much'),
          AppSelectField(label: 'Date', value: 'Select Date', icon: Icons.calendar_month),
          AppTextField(label: 'Hospital Name', hint: 'Hospital name'),
          AppTextField(
            label: 'Why do you need blood?',
            hint: 'Type why',
            maxLines: 5,
          ),
          AppTextField(label: 'Contact person Name', hint: 'Type name'),
          AppTextField(label: 'Mobile number', hint: 'Type mobile number'),
          AppSelectField(label: 'Country', value: 'Philippines'),
          AppSelectField(label: 'City', value: 'Cebu City'),
          SizedBox(height: 12),
          PrimaryActionButton(label: 'Get Started'),
        ],
      ),
    );
  }
}

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Profile Setup',
      subtitle: 'Change your donor profile and GPS visibility.',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: const [
          Center(
            child: CircleAvatar(
              radius: 34,
              backgroundColor: _rose,
              child: Icon(Icons.person_outline, color: _red, size: 38),
            ),
          ),
          SizedBox(height: 14),
          Center(
            child: Text(
              'Personal Information',
              style: TextStyle(color: _ink, fontWeight: FontWeight.w900),
            ),
          ),
          SizedBox(height: 18),
          AppTextField(label: 'Your Name', hint: 'Juan Dela Cruz'),
          AppTextField(label: 'Mobile Number', hint: '+63 917 240 8840'),
          AppSelectField(label: 'Select Group', value: 'B+'),
          AppSelectField(label: 'Country', value: 'Philippines'),
          AppSelectField(label: 'City', value: 'Cebu City'),
          AppSelectField(label: 'Gender', value: 'Male'),
          AppSelectField(label: 'I Want to donate blood', value: 'Yes'),
          AppTextField(
            label: 'About yourself',
            hint: 'Type about yourself',
            maxLines: 4,
          ),
          SizedBox(height: 12),
          PrimaryActionButton(label: 'Save Profile'),
        ],
      ),
    );
  }
}

class DonateBloodScreen extends StatefulWidget {
  const DonateBloodScreen({super.key});

  @override
  State<DonateBloodScreen> createState() => _DonateBloodScreenState();
}

class _DonateBloodScreenState extends State<DonateBloodScreen> {
  bool willing = true;

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Create Donot Blood',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          CardShell(
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Are you sure willing donate blood with below information.',
                    style: TextStyle(color: _ink, fontWeight: FontWeight.w800),
                  ),
                ),
                Switch(
                  value: willing,
                  activeColor: _red,
                  onChanged: (value) => setState(() => willing = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const InfoTile(icon: Icons.person, label: 'Name', value: 'Juan Dela Cruz'),
          const InfoTile(icon: Icons.water_drop, label: 'Blood Group', value: 'B+'),
          const InfoTile(icon: Icons.cake, label: 'Age', value: '30'),
          const InfoTile(icon: Icons.male, label: 'Gender', value: 'Male'),
          const InfoTile(icon: Icons.location_city, label: 'City', value: 'Cebu City'),
          const InfoTile(icon: Icons.phone, label: 'Mobile', value: '+63 917 240 8840'),
          const SizedBox(height: 8),
          const PrimaryActionButton(label: 'Publish as Donor'),
        ],
      ),
    );
  }
}

class OrganizationScreen extends StatelessWidget {
  const OrganizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Blood Donat Organization',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: const [
          Row(
            children: [
              Expanded(child: AppSelectField(label: 'Country', value: 'Philippines')),
              SizedBox(width: 10),
              Expanded(child: AppSelectField(label: 'City', value: 'Cebu')),
            ],
          ),
          SizedBox(height: 12),
          OrganizationCard(
            name: 'Philippine Red Cross Cebu',
            address: 'Osmena Blvd, Cebu City',
            phone: '(032) 253-9793',
          ),
          OrganizationCard(
            name: 'Vicente Sotto Blood Center',
            address: 'B. Rodriguez St, Cebu City',
            phone: '(032) 255-1591',
          ),
          OrganizationCard(
            name: 'Cebu Doctors Blood Bank',
            address: 'Capitol Site, Cebu City',
            phone: '(032) 255-5555',
          ),
        ],
      ),
    );
  }
}

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Inbox',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: const [
          SearchBox(hint: 'Search name'),
          SizedBox(height: 12),
          MessageTile(
            name: 'Chat with admin',
            message: 'Please review your donor location',
            time: 'Yesterday',
          ),
          MessageTile(
            name: 'Maria Santos',
            message: 'I can donate near Lahug today',
            time: '12:42 AM',
          ),
          MessageTile(
            name: 'Robert Fox',
            message: 'Send hospital location please',
            time: '10:21 AM',
          ),
        ],
      ),
    );
  }
}

class DirectMessagesScreen extends StatelessWidget {
  const DirectMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Direct Messages',
      subtitle: 'Donor and recipient conversations',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          const SearchBox(hint: 'Search donor or recipient'),
          const SizedBox(height: 14),
          CardShell(
            color: _red,
            child: Row(
              children: const [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.chat_bubble, color: _red),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '3 active blood conversations near Cebu City',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          MessageTile(
            name: 'Maria Santos',
            message: 'I can donate B+ near Lahug today.',
            time: 'Now',
            badge: 'Donor',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ChatThreadScreen(
                  name: 'Maria Santos',
                  bloodGroup: 'B+',
                  role: 'Donor',
                ),
              ),
            ),
          ),
          MessageTile(
            name: 'Cebu Doctors Recipient',
            message: 'We still need 1 bag for surgery.',
            time: '8m',
            badge: 'Recipient',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ChatThreadScreen(
                  name: 'Cebu Doctors Recipient',
                  bloodGroup: 'O-',
                  role: 'Recipient',
                ),
              ),
            ),
          ),
          MessageTile(
            name: 'Jose Ramirez',
            message: 'Please send the exact pickup location.',
            time: '21m',
            badge: 'Donor',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ChatThreadScreen(
                  name: 'Jose Ramirez',
                  bloodGroup: 'O-',
                  role: 'Donor',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ChatThreadScreen extends StatelessWidget {
  const ChatThreadScreen({
    super.key,
    required this.name,
    required this.bloodGroup,
    required this.role,
  });

  final String name;
  final String bloodGroup;
  final String role;

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: name,
      subtitle: '$role - $bloodGroup blood match - 1.4 km away',
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.call, color: _red, size: 20),
        ),
      ],
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              children: const [
                ChatBubble(
                  text: 'Hi, are you still available to donate today?',
                  time: '10:02 AM',
                  mine: false,
                ),
                ChatBubble(
                  text: 'Yes. I am near Lahug and can travel within 30 minutes.',
                  time: '10:04 AM',
                  mine: true,
                ),
                ChatBubble(
                  text: 'Thank you. The request is for B+ at Vicente Sotto.',
                  time: '10:05 AM',
                  mine: false,
                ),
                ChatBubble(
                  text: 'Please share the hospital pin and contact person.',
                  time: '10:06 AM',
                  mine: true,
                ),
                ChatLocationCard(),
              ],
            ),
          ),
          const ChatComposer(),
        ],
      ),
    );
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Notification',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: const [
          NotificationTile(
            color: Color(0xFF2ECC71),
            icon: Icons.event,
            title: 'Blood Camp',
            detail: 'Donation camp near your current area',
          ),
          NotificationTile(
            color: _red,
            icon: Icons.water_drop,
            title: 'Blood Request',
            detail: 'Emergency B+ request 1.4 km away',
          ),
          NotificationTile(
            color: Color(0xFF2878FF),
            icon: Icons.map,
            title: 'GPS Match',
            detail: 'A donor with O- is now nearby',
          ),
        ],
      ),
    );
  }
}

class CompatibilityScreen extends StatelessWidget {
  const CompatibilityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const rows = [
      ['A+', 'A+, AB+', 'A+, A-, O+, O-'],
      ['A-', 'A+, A-, AB+, AB-', 'A-, O-'],
      ['B+', 'B+, AB+', 'B+, B-, O+, O-'],
      ['B-', 'B+, B-, AB+, AB-', 'B-, O-'],
      ['AB+', 'AB+', 'Everyone'],
      ['AB-', 'AB+, AB-', 'AB-, A-, B-, O-'],
      ['O+', 'O+, A+, B+, AB+', 'O+, O-'],
      ['O-', 'Everyone', 'O-'],
    ];

    return BloodPage(
      title: 'Compatibility',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Table(
            border: TableBorder.all(color: _red.withOpacity(.35)),
            columnWidths: const {
              0: FixedColumnWidth(54),
              1: FlexColumnWidth(),
              2: FlexColumnWidth(),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: _rose),
                children: [
                  TableCellText('Type', header: true),
                  TableCellText('Can Give to', header: true),
                  TableCellText('Can Receive to', header: true),
                ],
              ),
              ...rows.map(
                (row) => TableRow(
                  children: [
                    TableCellText(row[0], strong: true),
                    TableCellText(row[1]),
                    TableCellText(row[2]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool mood = true;
  bool notification = true;
  bool gps = true;

  @override
  Widget build(BuildContext context) {
    return BloodPage(
      title: 'Settings',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          SettingsTile(icon: Icons.language, label: 'Language', value: 'English'),
          SettingsTile(icon: Icons.flag, label: 'Country', value: 'Philippines'),
          SettingsSwitch(icon: Icons.mood, label: 'Mood', value: mood, onChanged: (value) => setState(() => mood = value)),
          SettingsSwitch(
            icon: Icons.notifications,
            label: 'Notification Received',
            value: notification,
            onChanged: (value) => setState(() => notification = value),
          ),
          SettingsSwitch(
            icon: Icons.share_location,
            label: 'GPS donor visibility',
            value: gps,
            onChanged: (value) => setState(() => gps = value),
          ),
          SettingsTile(icon: Icons.privacy_tip, label: 'Privacy Policy', value: ''),
          SettingsTile(icon: Icons.star, label: 'Rate Us', value: ''),
          SettingsTile(icon: Icons.logout, label: 'Logout', value: ''),
        ],
      ),
    );
  }
}

class NearbyMapCard extends StatelessWidget {
  const NearbyMapCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardShell(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          height: 410,
          child: Stack(
            children: const [
              Positioned.fill(child: CustomPaint(painter: CityMapPainter())),
              MapMarker(left: .48, top: .50, type: MarkerType.me, label: 'You'),
              MapMarker(left: .31, top: .27, type: MarkerType.donor, label: 'B+'),
              MapMarker(left: .68, top: .22, type: MarkerType.donor, label: 'O-'),
              MapMarker(left: .22, top: .63, type: MarkerType.donor, label: 'A+'),
              MapMarker(left: .72, top: .69, type: MarkerType.donor, label: 'AB+'),
              MapMarker(left: .57, top: .35, type: MarkerType.bank, label: 'BB'),
              MapMarker(left: .36, top: .78, type: MarkerType.bank, label: 'BB'),
              Positioned(
                left: 16,
                right: 16,
                bottom: 16,
                child: MapFocusPanel(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CityMapPainter extends CustomPainter {
  const CityMapPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawColor(_mapLand, BlendMode.src);

    final water = Paint()..color = _mapWater;
    final river = Path()
      ..moveTo(0, size.height * .16)
      ..cubicTo(size.width * .24, size.height * .08, size.width * .21, size.height * .43, size.width * .46, size.height * .35)
      ..cubicTo(size.width * .72, size.height * .27, size.width * .67, size.height * .62, size.width, size.height * .55)
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();
    canvas.drawPath(river, water);

    final blockPaint = Paint()..color = Colors.white.withOpacity(.55);
    for (var y = 36.0; y < size.height; y += 82) {
      for (var x = 22.0; x < size.width; x += 95) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, 54 + (x % 3) * 9, 38 + (y % 2) * 12),
            const Radius.circular(8),
          ),
          blockPaint,
        );
      }
    }

    final minorRoad = Paint()
      ..color = Colors.white
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (var y = 50.0; y < size.height; y += 66) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 28), minorRoad);
    }
    for (var x = 50.0; x < size.width; x += 76) {
      canvas.drawLine(Offset(x, 0), Offset(x - 36, size.height), minorRoad);
    }

    final mainRoad = Paint()
      ..color = const Color(0xFFFFD166)
      ..strokeWidth = 7
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(size.width * .06, size.height), Offset(size.width * .92, 0), mainRoad);
    canvas.drawLine(Offset(0, size.height * .76), Offset(size.width, size.height * .18), mainRoad);

    final circle = Paint()
      ..color = _red.withOpacity(.08)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width * .5, size.height * .52), 118, circle);
    canvas.drawCircle(Offset(size.width * .5, size.height * .52), 72, circle);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

enum MarkerType { me, donor, bank }

class MapMarker extends StatelessWidget {
  const MapMarker({
    super.key,
    required this.left,
    required this.top,
    required this.type,
    required this.label,
  });

  final double left;
  final double top;
  final MarkerType type;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = switch (type) {
      MarkerType.me => const Color(0xFF1976D2),
      MarkerType.donor => _red,
      MarkerType.bank => const Color(0xFF2E7D32),
    };
    final icon = switch (type) {
      MarkerType.me => Icons.my_location,
      MarkerType.donor => Icons.person_pin_circle,
      MarkerType.bank => Icons.local_hospital,
    };

    return Positioned.fill(
      child: Align(
        alignment: Alignment(left * 2 - 1, top * 2 - 1),
        child: SizedBox(
          width: 62,
          height: 76,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 1.2),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MapFocusPanel extends StatelessWidget {
  const MapFocusPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          const BloodBadge(label: 'B+'),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Nearest donor: Maria Santos',
                  style: TextStyle(fontWeight: FontWeight.w900, color: _ink),
                ),
                SizedBox(height: 3),
                Text('1.4 km away - active 4 min ago', style: TextStyle(color: _muted)),
              ],
            ),
          ),
          IconButton.filled(
            onPressed: null,
            icon: Icon(Icons.call),
            style: IconButton.styleFrom(disabledBackgroundColor: _red, disabledForegroundColor: Colors.white),
          ),
        ],
      ),
    );
  }
}

class MapLegend extends StatelessWidget {
  const MapLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: LegendPill(color: Color(0xFF1976D2), icon: Icons.my_location, label: 'You')),
        SizedBox(width: 8),
        Expanded(child: LegendPill(color: _red, icon: Icons.person_pin_circle, label: 'Donors')),
        SizedBox(width: 8),
        Expanded(child: LegendPill(color: Color(0xFF2E7D32), icon: Icons.local_hospital, label: 'Banks')),
      ],
    );
  }
}

class LegendPill extends StatelessWidget {
  const LegendPill({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _line),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

class DonorCard extends StatelessWidget {
  const DonorCard({super.key, required this.donor, this.compact = false});

  final Donor donor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: compact ? 24 : 28,
            backgroundColor: _rose,
            child: Text(
              donor.initials,
              style: const TextStyle(color: _red, fontWeight: FontWeight.w900),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  donor.name,
                  style: TextStyle(
                    color: _ink,
                    fontSize: compact ? 15 : 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: _red, size: 16),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        '${donor.distance} - ${donor.area}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: _muted),
                      ),
                    ),
                  ],
                ),
                if (!compact) ...[
                  const SizedBox(height: 9),
                  Row(
                    children: [
                      TinyPill(icon: Icons.access_time, label: donor.status),
                      const SizedBox(width: 7),
                      TinyPill(icon: Icons.gps_fixed, label: 'GPS on'),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          BloodBadge(label: donor.group),
        ],
      ),
    );
  }
}

class BloodBankCard extends StatelessWidget {
  const BloodBankCard({super.key, required this.bank});

  final BloodBank bank;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF6EC),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.local_hospital, color: Color(0xFF2E7D32), size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  bank.name,
                  style: const TextStyle(color: _ink, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(bank.address, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: _muted)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    TinyPill(icon: Icons.route, label: bank.distance),
                    const SizedBox(width: 7),
                    TinyPill(icon: Icons.schedule, label: bank.hours),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call, color: _red),
          ),
        ],
      ),
    );
  }
}

class RequestCard extends StatelessWidget {
  const RequestCard({super.key, required this.request});

  final BloodRequest request;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          BloodBadge(label: request.group),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(request.hospital, style: const TextStyle(color: _ink, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text('${request.distance} - ${request.units} units needed', style: const TextStyle(color: _muted)),
              ],
            ),
          ),
          TextButton(onPressed: () {}, child: const Text('Help')),
        ],
      ),
    );
  }
}

class DonorProfileCard extends StatelessWidget {
  const DonorProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CardShell(
      color: _red,
      child: Row(
        children: [
          Container(
            width: 74,
            height: 74,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.18),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.white.withOpacity(.35)),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 46),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Juan Dela Cruz',
                  style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 5),
                Text('Available donor - 2.1 km visible radius', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
          Container(
            width: 58,
            height: 58,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'B+',
              style: TextStyle(color: _red, fontSize: 21, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }
}

class AvailabilityCard extends StatefulWidget {
  const AvailabilityCard({super.key});

  @override
  State<AvailabilityCard> createState() => _AvailabilityCardState();
}

class _AvailabilityCardState extends State<AvailabilityCard> {
  bool available = true;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      child: Row(
        children: [
          const Icon(Icons.share_location, color: _red, size: 30),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Show me on donor map', style: TextStyle(color: _ink, fontWeight: FontWeight.w900)),
                SizedBox(height: 3),
                Text('Nearby recipients can find your approximate location', style: TextStyle(color: _muted)),
              ],
            ),
          ),
          Switch(
            value: available,
            activeColor: _red,
            onChanged: (value) => setState(() => available = value),
          ),
        ],
      ),
    );
  }
}

class InfoTile extends StatelessWidget {
  const InfoTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: _red),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(color: _muted))),
          Text(value, style: const TextStyle(color: _ink, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, this.action});

  final String title;
  final String? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: _ink, fontSize: 18, fontWeight: FontWeight.w900),
            ),
          ),
          if (action != null)
            Text(
              action!,
              style: const TextStyle(color: _red, fontWeight: FontWeight.w900),
            ),
        ],
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      child: Column(
        children: [
          Text(value, style: const TextStyle(color: _red, fontSize: 22, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: _muted, fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.filled = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: filled ? _red : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: filled ? _red : _line),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: filled ? Colors.white : _red, size: 34),
              const SizedBox(height: 10),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: filled ? Colors.white : _ink,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchBox extends StatelessWidget {
  const SearchBox({super.key, required this.hint});

  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(Icons.search, color: _red),
        suffixIcon: const Icon(Icons.my_location, color: _red),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _red, width: 1.6),
        ),
      ),
    );
  }
}

class BloodGroupChip extends StatelessWidget {
  const BloodGroupChip({
    super.key,
    required this.label,
    this.active = false,
    this.icon,
  });

  final String label;
  final bool active;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
      decoration: BoxDecoration(
        color: active ? _red : Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: active ? _red : _line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: active ? Colors.white : _red, size: 17),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : _ink,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class BloodBadge extends StatelessWidget {
  const BloodBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _red,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class TinyPill extends StatelessWidget {
  const TinyPill({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: _rose,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: _red, size: 13),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(color: _red, fontSize: 11, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class CardShell extends StatelessWidget {
  const CardShell({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.margin,
    this.color = Colors.white,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: color == Colors.white ? Border.all(color: _line) : null,
        boxShadow: [
          BoxShadow(
            color: _deepRed.withOpacity(.055),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      width: double.infinity,
      child: FilledButton(
        onPressed: () {},
        style: FilledButton.styleFrom(
          backgroundColor: _red,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
        child: Text(label),
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.hint,
    this.maxLines = 1,
  });

  final String label;
  final String hint;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldLabel(label),
          TextField(
            maxLines: maxLines,
            decoration: _fieldDecoration(hint),
          ),
        ],
      ),
    );
  }
}

class AppSelectField extends StatelessWidget {
  const AppSelectField({
    super.key,
    required this.label,
    required this.value,
    this.icon = Icons.keyboard_arrow_down,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FieldLabel(label),
          Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: _line),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: _muted, fontSize: 13),
                  ),
                ),
                Icon(icon, color: _muted, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Text(
        label,
        style: const TextStyle(
          color: _ink,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

InputDecoration _fieldDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(color: Color(0xFFB3B3B8), fontSize: 12),
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: _line),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: _line),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: _red),
    ),
  );
}

class MoreItem {
  const MoreItem({
    required this.icon,
    required this.label,
    required this.page,
  });

  final IconData icon;
  final String label;
  final Widget page;
}

class MoreMenuTile extends StatelessWidget {
  const MoreMenuTile({super.key, required this.item});

  final MoreItem item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => item.page),
      ),
      child: Container(
        height: 51,
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: _line)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: _rose,
              child: Icon(item.icon, color: _red, size: 17),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                item.label,
                style: const TextStyle(color: _ink, fontWeight: FontWeight.w700),
              ),
            ),
            const Icon(Icons.chevron_right, color: _muted, size: 20),
          ],
        ),
      ),
    );
  }
}

class OrganizationCard extends StatelessWidget {
  const OrganizationCard({
    super.key,
    required this.name,
    required this.address,
    required this.phone,
  });

  final String name;
  final String address;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return CardShell(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: _rose,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.apartment, color: _red, size: 34),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(color: _ink, fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(address, style: const TextStyle(color: _muted, fontSize: 12)),
                const SizedBox(height: 4),
                Text(phone, style: const TextStyle(color: _muted, fontSize: 12)),
                const SizedBox(height: 8),
                SizedBox(
                  height: 30,
                  child: FilledButton(
                    onPressed: () {},
                    style: FilledButton.styleFrom(
                      backgroundColor: _red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    child: const Text('Chat Now', style: TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MessageTile extends StatelessWidget {
  const MessageTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    this.badge,
    this.onTap,
  });

  final String name;
  final String message;
  final String time;
  final String? badge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: _line)),
        ),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 21,
              backgroundColor: _rose,
              child: Icon(Icons.water_drop, color: _red),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            color: _ink,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      if (badge != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(
                            color: _rose,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            badge!,
                            style: const TextStyle(
                              color: _red,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: _muted),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(time, style: const TextStyle(color: _muted, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.text,
    required this.time,
    required this.mine,
  });

  final String text;
  final String time;
  final bool mine;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 270),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.fromLTRB(13, 10, 13, 8),
        decoration: BoxDecoration(
          color: mine ? _red : const Color(0xFFF5F5F7),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(14),
            topRight: const Radius.circular(14),
            bottomLeft: Radius.circular(mine ? 14 : 3),
            bottomRight: Radius.circular(mine ? 3 : 14),
          ),
        ),
        child: Column(
          crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Text(
              text,
              style: TextStyle(color: mine ? Colors.white : _ink, height: 1.35),
            ),
            const SizedBox(height: 5),
            Text(
              time,
              style: TextStyle(
                color: mine ? Colors.white.withOpacity(.78) : _muted,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatLocationCard extends StatelessWidget {
  const ChatLocationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        width: 270,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _line),
        ),
        child: Row(
          children: const [
            CircleAvatar(
              backgroundColor: _rose,
              child: Icon(Icons.location_on, color: _red),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hospital location shared',
                    style: TextStyle(color: _ink, fontWeight: FontWeight.w900),
                  ),
                  SizedBox(height: 3),
                  Text('Vicente Sotto - 2.1 km', style: TextStyle(color: _muted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatComposer extends StatelessWidget {
  const ChatComposer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: _line)),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.attach_file, color: _muted),
            ),
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Type Message',
                  hintStyle: TextStyle(color: _muted, fontSize: 13),
                  filled: true,
                  fillColor: Color(0xFFF5F5F7),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.all(Radius.circular(7)),
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                ),
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.send, color: _red),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.color,
    required this.icon,
    required this.title,
    required this.detail,
  });

  final Color color;
  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: _ink, fontWeight: FontWeight.w900)),
                const SizedBox(height: 3),
                Text(detail, style: const TextStyle(color: _muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TableCellText extends StatelessWidget {
  const TableCellText(
    this.text, {
    super.key,
    this.header = false,
    this.strong = false,
  });

  final String text;
  final bool header;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: _ink,
          fontSize: 12,
          fontWeight: header || strong ? FontWeight.w900 : FontWeight.w600,
        ),
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: _rose,
            child: Icon(icon, color: _red, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700))),
          if (value.isNotEmpty) Text(value, style: const TextStyle(color: _muted, fontSize: 12)),
          const SizedBox(width: 6),
          const Icon(Icons.chevron_right, color: _muted, size: 20),
        ],
      ),
    );
  }
}

class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 15,
            backgroundColor: _rose,
            child: Icon(icon, color: _red, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w700))),
          Switch(value: value, activeColor: _red, onChanged: onChanged),
        ],
      ),
    );
  }
}

class BloodLogo extends StatelessWidget {
  const BloodLogo({
    super.key,
    this.size = 44,
    this.backgroundColor = _red,
    this.iconColor = Colors.white,
  });

  final double size;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(size * .34),
      ),
      child: Icon(Icons.bloodtype, color: iconColor, size: size * .58),
    );
  }
}

class _DonorHeroMark extends StatelessWidget {
  const _DonorHeroMark({
    this.size = const Size(138, 148),
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: size,
      painter: _DonorHeroPainter(),
    );
  }
}

class _DonorHeroPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final white = Paint()..color = Colors.white.withOpacity(.24);
    final solid = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(size.width * .55, size.height * .28), 30, white);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * .25, size.height * .5, 84, 78),
        const Radius.circular(32),
      ),
      white,
    );

    final drop = Path()
      ..moveTo(size.width * .22, size.height * .18)
      ..cubicTo(size.width * .05, size.height * .40, size.width * .07, size.height * .58, size.width * .23, size.height * .58)
      ..cubicTo(size.width * .39, size.height * .58, size.width * .42, size.height * .40, size.width * .22, size.height * .18)
      ..close();
    canvas.drawPath(drop, solid..color = Colors.white.withOpacity(.9));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class Donor {
  const Donor({
    required this.name,
    required this.group,
    required this.area,
    required this.distance,
    required this.status,
  });

  final String name;
  final String group;
  final String area;
  final String distance;
  final String status;

  String get initials {
    final parts = name.split(' ');
    return parts.take(2).map((part) => part[0]).join();
  }
}

class BloodBank {
  const BloodBank({
    required this.name,
    required this.address,
    required this.distance,
    required this.hours,
  });

  final String name;
  final String address;
  final String distance;
  final String hours;
}

class BloodRequest {
  const BloodRequest({
    required this.group,
    required this.hospital,
    required this.distance,
    required this.units,
  });

  final String group;
  final String hospital;
  final String distance;
  final int units;
}

const donors = [
  Donor(
    name: 'Maria Santos',
    group: 'B+',
    area: 'Lahug',
    distance: '1.4 km',
    status: 'Active now',
  ),
  Donor(
    name: 'Jose Ramirez',
    group: 'O-',
    area: 'Mabolo',
    distance: '2.0 km',
    status: '4 min ago',
  ),
  Donor(
    name: 'Anne Cruz',
    group: 'A+',
    area: 'Capitol Site',
    distance: '2.8 km',
    status: '12 min ago',
  ),
  Donor(
    name: 'Rico Tan',
    group: 'AB+',
    area: 'Banilad',
    distance: '3.6 km',
    status: 'Online',
  ),
  Donor(
    name: 'Lea Mendoza',
    group: 'O+',
    area: 'Guadalupe',
    distance: '4.1 km',
    status: '20 min ago',
  ),
];

const bloodBanks = [
  BloodBank(
    name: 'Vicente Sotto Blood Center',
    address: 'B. Rodriguez St, Cebu City',
    distance: '2.1 km',
    hours: 'Open',
  ),
  BloodBank(
    name: 'Philippine Red Cross Cebu',
    address: 'Osmena Blvd, Cebu City',
    distance: '3.4 km',
    hours: '24 hrs',
  ),
  BloodBank(
    name: 'Cebu Doctors Blood Bank',
    address: 'Capitol Site, Cebu City',
    distance: '3.8 km',
    hours: 'Open',
  ),
  BloodBank(
    name: 'Chong Hua Hospital Blood Bank',
    address: 'Fuente Osmena Circle',
    distance: '4.6 km',
    hours: 'Open',
  ),
];

const requests = [
  BloodRequest(
    group: 'B+',
    hospital: 'Vicente Sotto Memorial Medical Center',
    distance: '2.1 km',
    units: 2,
  ),
  BloodRequest(
    group: 'O-',
    hospital: 'Cebu Doctors University Hospital',
    distance: '3.8 km',
    units: 1,
  ),
];
