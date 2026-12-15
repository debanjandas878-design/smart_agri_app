import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // Interactive States for Drone, Dock & AI
  bool _ultrasonicActive = true;
  bool _fingerprintLocked = true;
  bool _dockLightOn = true;
  bool _theftAlertDismissed = false;
  String _selectedCrop = 'Paddy (ধান)';
  String _aiAdvice =
      'Soil moisture is 42% (Good). Next irrigation needed tomorrow at 6:30 AM. Ultrasonic pest repeller is active in North Field.';

  final TextEditingController _aiQuestionController = TextEditingController();

  void _askAiAdvisor(String query) {
    if (query.trim().isEmpty) return;
    setState(() {
      final q = query.toLowerCase();
      if (q.contains('water') || q.contains('jol') || q.contains('জল')) {
        _aiAdvice =
            'AI Advice: Soil moisture is 42% (Optimal). No immediate irrigation needed today. Schedule 20 mins drip irrigation tomorrow morning.';
      } else if (q.contains('pest') || q.contains('poka') || q.contains('পোকা')) {
        _aiAdvice =
            'AI Advice: Ultrasonic sound emitter (38 kHz) is ON to repel stem borers safely without chemical spray. Apply Neem oil (3ml/L) if needed.';
      } else if (q.contains('fertilizer') || q.contains('sar') || q.contains('সার')) {
        _aiAdvice =
            'AI Advice: For $_selectedCrop at current growth stage, apply balanced NPK (10:26:26) @ 25 kg/acre after light irrigation.';
      } else {
        _aiAdvice =
            'AI Advice for $_selectedCrop: Crop health is 94% healthy. Drone afternoon patrol at 1:30 PM will re-scan leaf chlorophyll and humidity.';
      }
      _aiQuestionController.clear();
    });
  }

  @override
  void dispose() {
    _aiQuestionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeDashboard(),
      _buildDroneAndDockTab(),
      _buildAiAdvisorTab(),
      _buildProfileTab(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: pages[_selectedIndex],
          ),
        ),
      ),
      bottomNavigationBar: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: NavigationBar(
            selectedIndex: _selectedIndex,
            backgroundColor: Colors.white,
            indicatorColor: const Color(0xFFD8EED9),
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home, color: Color(0xFF2E7D32)),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.flight_takeoff_outlined),
                selectedIcon: Icon(Icons.flight_takeoff, color: Color(0xFF2E7D32)),
                label: 'Drone & Dock',
              ),
              NavigationDestination(
                icon: Icon(Icons.psychology_outlined),
                selectedIcon: Icon(Icons.psychology, color: Color(0xFF2E7D32)),
                label: 'AI Advisor',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person, color: Color(0xFF2E7D32)),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== TAB 1: HOME DASHBOARD (MATCHING YOUR SKETCH) ====================
  Widget _buildHomeDashboard() {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        // App Header
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.eco, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AgriSense',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                  Text(
                    'Smart Farming... Prosperous Future',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            Stack(
              children: [
                IconButton(
                  onPressed: () {
                    setState(() => _theftAlertDismissed = false);
                  },
                  icon: const Icon(Icons.notifications_active, color: Color(0xFF2E7D32)),
                ),
                if (!_theftAlertDismissed)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        '2',
                        style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Greeting Banner
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning, Farmer 👨‍🌾',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Let's grow more together! Solar Drone & Dock Active.",
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(Icons.wb_sunny, color: Colors.amberAccent, size: 36),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Weather Card (Amratala 29°C)
        Card(
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.wb_cloudy, color: Colors.orange, size: 36),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '29°C',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        Text(
                          'Feels like 32°C',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 16, color: Color(0xFF2E7D32)),
                        Text('Amratala', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Text('Partly cloudy', style: TextStyle(fontSize: 12, color: Colors.black54)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    children: [
                      Text("Today's Rain", style: TextStyle(fontSize: 11, color: Colors.black54)),
                      Text('0 mm', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Today's Farm Overview
        _sectionHeader("Today's Farm Overview", '3x Daily Scan'),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
crossAxisSpacing: 10,
mainAxisSpacing: 10,
childAspectRatio: 1.55,
children: [
_metricCard(Icons.water_drop, Colors.blue, 'Soil Moisture', '42%', 'Good'),
_metricCard(Icons.thermostat, Colors.redAccent, 'Temperature', '29°C', 'Normal'),
_metricCard(Icons.air, Colors.teal, 'Humidity', '68%', 'Ideal'),
_metricCard(Icons.bug_report, Colors.green, 'Pest Alert', 'Low', 'Ultrasonic ON'),
],
),
const SizedBox(height: 12),
// Previous Day Comparison
Card(
elevation: 1,
color: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: const Padding(
padding: EdgeInsets.all(14),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'📅 Previous Day Summary',
style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
),
SizedBox(height: 10),
Row(
mainAxisAlignment: MainAxisAlignment.spaceAround,
children: [
_MiniStat(label: 'Soil Moisture', value: '38%'),
_MiniStat(label: 'Temp Avg', value: '27°C'),
_MiniStat(label: 'Humidity Avg', value: '65%'),
_MiniStat(label: 'Rainfall', value: '2 mm'),
],
),
],
),
),
),
const SizedBox(height: 12),
// Theft Alert & Drone Patrol Row
if (!_theftAlertDismissed)
Card(
color: const Color(0xFFFFEBEE),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(16),
side: const BorderSide(color: Colors.redAccent),
),
child: ListTile(
leading: const CircleAvatar(
backgroundColor: Colors.red,
child: Icon(Icons.security, color: Colors.white),
),
title: const Text(
'Theft Alert! (Dock Camera & Drone Lock)',
style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontSize: 13),
),
subtitle: const Text(
'Unusual movement near North Field detected by Solar Dock Cam.',
style: TextStyle(fontSize: 12),
),
trailing: TextButton(
onPressed: () => setState(() => _theftAlertDismissed = true),
child: const Text('Dismiss'),
),
),
),
const SizedBox(height: 8),
// Drone Patrol Status Card
Card(
color: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: Padding(
padding: const EdgeInsets.all(14),
child: Row(
children: [
const CircleAvatar(
radius: 24,
backgroundColor: Color(0xFFE8F5E9),
child: Icon(Icons.flight_takeoff, color: Color(0xFF2E7D32), size: 28),
),
const SizedBox(width: 12),
const Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Solar Drone Patrol • Online (96% Solar)',
style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
),
SizedBox(height: 3),
Text(
'Schedule: Morning • Noon • Evening',
style: TextStyle(fontSize: 12, color: Colors.black54),
),
],
),
),
ElevatedButton(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF2E7D32),
foregroundColor: Colors.white,
),
onPressed: () => setState(() => _selectedIndex = 1),
child: const Text('Control'),
),
],
),
),
),
const SizedBox(height: 12),
// AI Crop Health Card
Card(
color: const Color(0xFFE8F5E9),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: ListTile(
leading: const Icon(Icons.verified, color: Color(0xFF2E7D32), size: 34),
title: const Text(
'AI Crop Health: 94% Healthy',
style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
),
subtitle: const Text('No fungal disease detected. Tap for AI fertilizer & pest guide.'),
trailing: ElevatedButton(
onPressed: () => setState(() => _selectedIndex = 2),
child: const Text('Ask AI'),
),
),
),
],
);
}
// ==================== TAB 2: SOLAR DRONE & SECURITY DOCK ====================
Widget _buildDroneAndDockTab() {
return ListView(
padding: const EdgeInsets.all(16),
children: [
const Text(
'Autonomous Solar Drone & Dock',
style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
),
const SizedBox(height: 12),
// 3x Daily Patrol Schedule Card
Card(
color: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: const Padding(
padding: EdgeInsets.all(14),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('🕒 3x Daily Automated Field Scan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
SizedBox(height: 10),
ListTile(
dense: true,
leading: Icon(Icons.wb_twilight, color: Colors.orange),
title: Text('Morning Scan (7:00 AM)'),
subtitle: Text('Completed • Soil moisture & dew check OK'),
trailing: Icon(Icons.check_circle, color: Colors.green),
),
ListTile(
dense: true,
leading: Icon(Icons.wb_sunny, color: Colors.amber),
title: Text('Afternoon Scan (1:30 PM)'),
subtitle: Text('Scheduled • Leaf disease & heat stress scan'),
trailing: Icon(Icons.schedule, color: Colors.blue),
),
ListTile(
dense: true,
leading: Icon(Icons.nights_stay, color: Colors.indigo),
title: Text('Evening Scan (5:30 PM)'),
subtitle: Text('Scheduled • Pest ultrasonic sweep & security check'),
trailing: Icon(Icons.schedule, color: Colors.blue),
),
],
),
),
),
const SizedBox(height: 12),
// Interactive Controls
Card(
color: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: Column(
children: [
SwitchListTile(
secondary: const Icon(Icons.graphic_eq, color: Colors.green),
title: const Text('Ultrasonic Pest Repellent'),
subtitle: const Text('Emits safe ultrasonic waves to drive insects away'),
value: _ultrasonicActive,
onChanged: (val) => setState(() => _ultrasonicActive = val),
),
const Divider(height: 1),
SwitchListTile(
secondary: const Icon(Icons.fingerprint, color: Colors.red),
title: const Text('Drone Fingerprint Anti-Theft Lock'),
subtitle: const Text('Sends instant alarm if unauthorized touch occurs'),
value: _fingerprintLocked,
onChanged: (val) => setState(() => _fingerprintLocked = val),
),
const Divider(height: 1),
SwitchListTile(
secondary: const Icon(Icons.lightbulb, color: Colors.amber),
title: const Text('Solar Dock Night Floodlights'),
subtitle: const Text('Illuminates entire farm at night + CCTV active'),
value: _dockLightOn,
onChanged: (val) => setState(() => _dockLightOn = val),
),
],
),
),
const SizedBox(height: 12),
// Drone Hardware & Software Health Diagnostics
Card(
color: const Color(0xFFE8F5E9),
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
child: const Padding(
padding: EdgeInsets.all(14),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text('🛠️ Drone Self-Diagnostics (Hardware & Software)', style: TextStyle(fontWeight: FontWeight.bold)),
SizedBox(height: 8),
Text('• Solar Shell Charging: Active (96% Battery)'),
Text('• Rotors & Gimbal Camera: Healthy (0 Faults)'),
Text('• Ultrasonic Emitter & GPS: Calibrated'),
Text('• Dock Security Camera: Recording 24/7'),
],
),
),
),
],
);
}
// ==================== TAB 3: AI FARMING ADVISOR ====================
Widget _buildAiAdvisorTab() {
return ListView(
padding: const EdgeInsets.all(16),
children: [
const Text(
'AgriSense AI Crop & Pest Doctor',
style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
),
const SizedBox(height: 12),
DropdownButtonFormField(
value: _selectedCrop,
decoration: InputDecoration(
labelText: 'Select Active Crop',
filled: true,
fillColor: Colors.white,
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
),
items: const [
DropdownMenuItem(value: 'Paddy (ধান)', child: Text('Paddy (ধান)')),
DropdownMenuItem(value: 'Potato (আলু)', child: Text('Potato (আলু)')),
DropdownMenuItem(value: 'Vegetables (সবজি)', child: Text('Vegetables (সবজি)')),
],
onChanged: (val) {
if (val != null) setState(() => _selectedCrop = val);
},
),
const SizedBox(height: 12),
Container(
padding: const EdgeInsets.all(16),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(16),
border: Border.all(color: const Color(0xFF2E7D32)),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Row(
children: [
Icon(Icons.auto_awesome, color: Color(0xFF2E7D32)),
SizedBox(width: 8),
Text('AI Recommendation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
],
),
const SizedBox(height: 10),
Text(_aiAdvice, style: const TextStyle(fontSize: 14, height: 1.4)),
],
),
),
const SizedBox(height: 12),
Wrap(
spacing: 8,
children: [
ActionChip(
label: const Text('💧 জল লাগবে?'),
onPressed: () => _askAiAdvisor('water'),
),
ActionChip(
label: const Text('🐛 পোকা তাড়ানোর উপায়'),
onPressed: () => _askAiAdvisor('pest'),
),
ActionChip(
label: const Text('🌱 কী সার দেব?'),
onPressed: () => _askAiAdvisor('fertilizer'),
),
],
),
const SizedBox(height: 12),
Row(
children: [
Expanded(
child: TextField(
controller: _aiQuestionController,
decoration: InputDecoration(
hintText: 'Ask about crop disease, water, or fertilizer...',
filled: true,
fillColor: Colors.white,
border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
),
),
),
const SizedBox(width: 8),
ElevatedButton(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF2E7D32),
foregroundColor: Colors.white,
padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
),
onPressed: () => _askAiAdvisor(_aiQuestionController.text),
child: const Icon(Icons.send),
),
],
),
],
);
}
// ==================== TAB 4: FARMER PROFILE ====================
Widget _buildProfileTab() {
return const Padding(
padding: EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(
'Farmer & Farm Profile',
style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
),
SizedBox(height: 14),
Card(
color: Colors.white,
child: ListTile(
leading: CircleAvatar(
backgroundColor: Color(0xFF2E7D32),
child: Icon(Icons.person, color: Colors.white),
),
title: Text('Debanjan Das (Smart Farmer)'),
subtitle: Text('Location: Amratala, West Bengal • Farm Size: 2.5 Acres'),
),
),
SizedBox(height: 10),
Card(
color: Colors.white,
child: ListTile(
leading: Icon(Icons.fingerprint, color: Colors.green),
title: Text('Registered Drone Owner Biometric'),
subtitle: Text('Fingerprint ID #01 Verified • Anti-Theft Armed'),
),
),
],
),
);
}
Widget _sectionHeader(String title, String badge) {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
Container(
padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
decoration: BoxDecoration(
color: const Color(0xFF2E7D32),
borderRadius: BorderRadius.circular(12),
),
child: Text(badge, style: const TextStyle(color: Colors.white, fontSize: 11)),
),
],
);
}
Widget _metricCard(IconData icon, Color color, String title, String value, String status) {
return Card(
elevation: 1,
color: Colors.white,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
child: Padding(
padding: const EdgeInsets.all(12),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
Row(
children: [
Icon(icon, color: color, size: 22),
const SizedBox(width: 6),
Expanded(
child: Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54)),
),
],
),
Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
Container(
padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
decoration: BoxDecoration(
color: const Color(0xFFE8F5E9),
borderRadius: BorderRadius.circular(8),
),
child: Text(status, style: const TextStyle(fontSize: 11, color: Color(0xFF1B5E20))),
),
],
),
),
);
}
}
class _MiniStat extends StatelessWidget {
final String label;
final String value;
const _MiniStat({required this.label, required this.value});
@override
Widget build(BuildContext context) {
return Column(
children: [
Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
const SizedBox(height: 2),
Text(label, style: const TextStyle(fontSize: 11, color: Colors.black54)),
],
);
}
}