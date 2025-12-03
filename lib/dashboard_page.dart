import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Data statis untuk pengiriman
  final List<Map<String, String>> _deliveryTasks = [
    {
      'resi': 'INV-2024001',
      'tujuan': 'Jl. Merdeka No. 10, Bandung',
      'status': 'Proses',
    },
    {
      'resi': 'INV-2024002',
      'tujuan': 'Jl. Sudirman No. 25, Jakarta',
      'status': 'Proses',
    },
    {
      'resi': 'INV-2024003',
      'tujuan': 'Jl. Diponegoro No. 15, Surabaya',
      'status': 'Proses',
    },
    {
      'resi': 'INV-2024004',
      'tujuan': 'Jl. Ahmad Yani No. 8, Semarang',
      'status': 'Proses',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogiTrack - Dashboard'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Aksi logout akan ditambahkan pada modul selanjutnya
              Navigator.pop(context);
            },
          ),
        ],
      ),
      // ListView dengan data statis
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _deliveryTasks.length,
        itemBuilder: (context, index) {
          final task = _deliveryTasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
            child: ListTile(
              leading: const Icon(
                Icons.local_shipping,
                color: Colors.blueAccent,
                size: 40,
              ),
              title: Text(
                task['resi']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                task['tujuan']!,
                style: const TextStyle(fontSize: 14),
              ),
              trailing: Text(
                task['status']!,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              onTap: () {
                // aksi ketika task diketuk
              },
            ),
          );
        },
      ),
    );
  }
}
