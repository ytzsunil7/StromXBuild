
import 'package:flutter/material.dart';

void main() => runApp(const StromXApp());

const bg = Color(0xFF0B1016);
const panel = Color(0xFF151E28);
const green = Color(0xFF55E69A);

class StromXApp extends StatelessWidget {
  const StromXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'STROMX GAME STUDIO',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(
          seedColor: green,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int selected = 0;

  final pages = const [
    HomePage(),
    ProjectsPage(),
    StudioPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Row(
          children: [
            Icon(Icons.videogame_asset, color: green, size: 30),
            SizedBox(width: 9),
            Text('STROMX',
                style: TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.account_circle_outlined, color: green),
          ),
        ],
      ),
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: green.withValues(alpha: .18),
        selectedIndex: selected,
        onDestinationSelected: (v) => setState(() => selected = v),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.folder_outlined), label: 'Projects'),
          NavigationDestination(
              icon: Icon(Icons.code), label: 'Studio'),
          NavigationDestination(
              icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('WELCOME TO',
            style: TextStyle(
                color: green,
                letterSpacing: 3,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('CREATE YOUR WORLD.',
            style: TextStyle(
                fontSize: 27, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        const Text(
          'Build your imagination into a playable world.',
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF194B37), Color(0xFF14251F)],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: green.withValues(alpha: .3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.public, size: 42, color: green),
              const SizedBox(height: 16),
              const Text('GAME DEVELOPMENT',
                  style: TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 7),
              const Text('Your open-world creation studio.',
                  style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Project creation module is coming next.'),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('CREATE NEW GAME'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text('YOUR WORKSPACE',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: FeatureCard(
                icon: Icons.folder,
                title: 'My Projects',
                subtitle: 'Manage games',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: FeatureCard(
                icon: Icons.cloud,
                title: 'Cloud Studio',
                subtitle: 'Cloud services',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: FeatureCard(
                icon: Icons.view_in_ar,
                title: '3D Engine',
                subtitle: 'Unreal workflow',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: FeatureCard(
                icon: Icons.settings,
                title: 'Settings',
                subtitle: 'Studio setup',
              ),
            ),
          ],
        ),
        const SizedBox(height: 25),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ENGINE INFORMATION',
                  style: TextStyle(
                      color: green, fontWeight: FontWeight.bold)),
              SizedBox(height: 13),
              InfoRow(label: 'Engine', value: 'Unreal Engine 5.6'),
              InfoRow(label: 'Platform', value: 'Android + PC'),
              InfoRow(label: 'Project', value: 'STROMX Game Studio'),
              InfoRow(label: 'Cloud', value: 'Not configured'),
            ],
          ),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: green, size: 28),
          const SizedBox(height: 13),
          Text(title,
              style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(subtitle,
              style: const TextStyle(
                  color: Colors.white54, fontSize: 11)),
        ],
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const InfoRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
              child: Text(label,
                  style: const TextStyle(color: Colors.white60))),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('MY PROJECTS\n\nNo game projects added yet.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, height: 2)),
    );
  }
}

class StudioPage extends StatelessWidget {
  const StudioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'STROMX STUDIO\n\nUnreal Engine project integration will be added in the next milestone.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18, height: 2),
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ListView(
      padding: EdgeInsets.all(20),
      children: [
        Text('SETTINGS',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        ListTile(
          leading: Icon(Icons.info_outline, color: green),
          title: Text('About STROMX'),
          subtitle: Text('STROMX Game Studio'),
        ),
        ListTile(
          leading: Icon(Icons.memory, color: green),
          title: Text('Engine'),
          subtitle: Text('Unreal Engine 5.6'),
        ),
      ],
    );
  }
}
