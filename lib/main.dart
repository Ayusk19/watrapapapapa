import 'package:flutter/material.dart';

void main() {
  runApp(const AquaFlowApp());
}

class AquaFlowApp extends StatelessWidget {
  const AquaFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AquaFlow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0077B6)),
      ),
      home: const WaterManagementHomePage(),
    );
  }
}

class WaterManagementHomePage extends StatefulWidget {
  const WaterManagementHomePage({super.key});

  @override
  State<WaterManagementHomePage> createState() => _WaterManagementHomePageState();
}

class _WaterManagementHomePageState extends State<WaterManagementHomePage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardScreen(),
      const UsageScreen(),
      const AlertsScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) => setState(() => _selectedIndex = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.water_drop_outlined),
            selectedIcon: Icon(Icons.water_drop),
            label: 'Usage',
          ),
          NavigationDestination(
            icon: Icon(Icons.warning_amber_outlined),
            selectedIcon: Icon(Icons.warning_amber),
            label: 'Alerts',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const cards = [
      DashboardMetric(
        title: 'Tank Level',
        value: '74%',
        subtitle: 'Main reservoir capacity',
        icon: Icons.water,
        color: Color(0xFF0077B6),
      ),
      DashboardMetric(
        title: 'Daily Consumption',
        value: '520 L',
        subtitle: 'Used today across zones',
        icon: Icons.speed,
        color: Color(0xFF00B4D8),
      ),
      DashboardMetric(
        title: 'Leak Alerts',
        value: '2',
        subtitle: 'Potential leak points detected',
        icon: Icons.warning_amber,
        color: Color(0xFFEF476F),
      ),
      DashboardMetric(
        title: 'Water Quality',
        value: 'Good',
        subtitle: 'pH 7.2 / Turbidity low',
        icon: Icons.health_and_safety,
        color: Color(0xFF06D6A0),
      ),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Water Management Dashboard',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              'Monitor real-time water conditions and sync actions quickly.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: cards.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) => MetricCard(metric: cards[index]),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Irrigation schedule synced.')),
                  );
                },
                icon: const Icon(Icons.sync),
                label: const Text('Sync Irrigation Schedule'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UsageScreen extends StatelessWidget {
  const UsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final zones = [
      ('Greenhouse', 85),
      ('Field A', 62),
      ('Field B', 44),
      ('Residential', 31),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Water Usage')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: zones.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final zone = zones[index];
          return Card(
            child: ListTile(
              title: Text(zone.$1),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: LinearProgressIndicator(value: zone.$2 / 100),
              ),
              trailing: Text('${zone.$2}%'),
            ),
          );
        },
      ),
    );
  }
}

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const alerts = [
      'Leak suspected near Valve 3',
      'Unexpected pressure drop in Sector B',
      'Pump #2 maintenance due in 3 days',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Alerts')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: alerts.length,
        itemBuilder: (_, index) => Card(
          child: ListTile(
            leading: const Icon(Icons.notification_important_outlined),
            title: Text(alerts[index]),
          ),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: const [
          SwitchListTile(
            value: true,
            onChanged: null,
            title: Text('Enable leak notifications'),
          ),
          ListTile(
            leading: Icon(Icons.schedule),
            title: Text('Irrigation update interval'),
            subtitle: Text('Every 30 minutes'),
          ),
          ListTile(
            leading: Icon(Icons.cloud_done_outlined),
            title: Text('Cloud sync status'),
            subtitle: Text('Connected'),
          ),
        ],
      ),
    );
  }
}

class DashboardMetric {
  const DashboardMetric({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.metric});

  final DashboardMetric metric;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: metric.color.withAlpha(40),
              child: Icon(metric.icon, color: metric.color),
            ),
            const Spacer(),
            Text(metric.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              metric.value,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(metric.subtitle, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
