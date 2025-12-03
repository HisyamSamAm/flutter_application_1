import 'package:flutter/material.dart';
import 'package:flutter_application_1/api_service.dart';
import 'package:flutter_application_1/delivery_task_model.dart';
import 'package:flutter_application_1/pages/delivery_list_page.dart';
import 'package:flutter_application_1/pages/logitrack_demo_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ApiService _apiService = ApiService();
  late Future<List<DeliveryTask>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    _tasksFuture = _apiService.fetchDeliveryTasks();
  }

  // ... di dalam build method DashboardPage
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ... di dalam Scaffold DashboardPage
      appBar: AppBar(
        title: const Text('Dashboard Pengiriman'),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: 'Daftar Pengiriman',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DeliveryListPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              // Kode untuk kembali ke halaman sebelumnya
              Navigator.pop(context);
            },
          ),
        ],
      ),
      // ... body
      body: Column(
        children: [
          // Tombol Demo Model Class
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LogiTrackDemoPage(),
                  ),
                );
              },
              icon: const Icon(Icons.science),
              label: const Text('DEMO MODEL CLASS - DeliveryTask'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
          // Data dari API Lama
          Expanded(
            child: FutureBuilder<List<DeliveryTask>>(
              future: _tasksFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (snapshot.hasData) {
                  final tasks = snapshot.data!;
                  return ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                        child: ListTile(
                          leading: Icon(
                            task.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                            color: task.isCompleted ? Colors.green : Colors.grey,
                          ),
                          title: Text(task.title),
                          subtitle: Text('ID Tugas: ${task.id}'),
                        ),
                      );
                    },
                  );
                } else {
                  return const Center(child: Text('Tidak ada data pengiriman.'));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}