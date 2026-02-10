import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const FayyaaCoreApp());
}

class FayyaaCoreApp extends StatelessWidget {
  const FayyaaCoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fayyaa-Core',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // The "Healing Green" & "CBE Blue" Color Palette
        primaryColor: const Color(0xFF2ECC71), 
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        cardTheme: CardTheme(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        useMaterial3: true,
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Simulation States
  bool isOffline = false;
  bool isSyncing = false;
  String patientName = "Guest User";
  String faydaStatus = "Not Verified";
  String cbeStatus = "Pending";

  // 1. The "Fayda ID" Magic Function
  Future<void> syncFaydaID() async {
    setState(() => isSyncing = true);
    
    // Simulate API Network Delay
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      patientName = "Abebe Bekele (FIN: 9012)";
      faydaStatus = "Verified (eSignet)";
      isSyncing = false;
    });

    _showSnack("✅ Fayda ID Synced: Patient History Retrieved");
  }

  // 2. The "CBE Star Pay" Magic Function
  Future<void> payWithCBE() async {
    if (faydaStatus == "Not Verified") {
      _showSnack("⚠️ Please Sync Fayda ID first!");
      return;
    }

    setState(() => isSyncing = true);
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      cbeStatus = "Paid (TXN: CBE-7782)";
      isSyncing = false;
    });

    _showSnack("✅ Idir Claim Approved via CBE Star Pay");
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fayyaa-Core OS", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: isOffline ? Colors.orange[800] : const Color(0xFF2C3E50),
        actions: [
          // The "Offline-First" Toggle for the Demo
          IconButton(
            icon: Icon(isOffline ? Icons.wifi_off : Icons.wifi, color: Colors.white),
            onPressed: () {
              setState(() => isOffline = !isOffline);
              _showSnack(isOffline ? "🔌 Mode: Offline (Local Database Active)" : "☁️ Mode: Online (Syncing to MOH Cloud)");
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- HEADER SECTION ---
            Text(
              "Welcome, Dr. Dawit",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blueGrey[900]),
            ),
            const Text("Rural Clinic: Nekemte, Oromia"),
            const SizedBox(height: 20),

            // --- VITALS CARD (The "Invisible Guardian") ---
            _buildVitalsCard(),
            
            const SizedBox(height: 20),

            // --- ACTION GRID ---
            GridView.count(
              shrinkWrap: true,
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildActionCard(
                  icon: Icons.fingerprint, 
                  title: "Sync Fayda ID", 
                  color: const Color(0xFF2C3E50),
                  onTap: syncFaydaID,
                  status: faydaStatus
                ),
                _buildActionCard(
                  icon: Icons.account_balance_wallet, 
                  title: "CBE Idir Pay", 
                  color: const Color(0xFF2ECC71),
                  onTap: payWithCBE,
                  status: cbeStatus
                ),
              ],
            ),

            const SizedBox(height: 20),

            // --- PATIENT INFO (Appears after Sync) ---
            if (patientName != "Guest User") 
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("ACTIVE PATIENT RECORD", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey)),
                    const Divider(),
                    ListTile(
                      leading: const CircleAvatar(backgroundColor: Colors.blue, child: Text("AB")),
                      title: Text(patientName, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: const Text("Condition: Chronic Asthma\nBlood Type: O+"),
                      trailing: const Icon(Icons.check_circle, color: Colors.green),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      // Loading Overlay
      floatingActionButton: isSyncing ? const FloatingActionButton(
        onPressed: null,
        child: CircularProgressIndicator(color: Colors.white),
      ) : null,
    );
  }

  Widget _buildVitalsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red.shade400, Colors.red.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.red.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("INVISIBLE GUARDIAN AI", style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text("Emergency Alert", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Text("Analyzing Vitals...", style: TextStyle(color: Colors.white)),
            ],
          ),
          Icon(Icons.monitor_heart, color: Colors.white.withOpacity(0.8), size: 40),
        ],
      ),
    );
  }

  Widget _buildActionCard({required IconData icon, required String title, required Color color, required VoidCallback onTap, required String status}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5, offset: const Offset(0, 2))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              radius: 25,
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 4),
            Text(status, style: TextStyle(fontSize: 12, color: status.contains("Verified") || status.contains("Paid") ? Colors.green : Colors.grey)),
          ],
        ),
      ),
    );
  }
}
