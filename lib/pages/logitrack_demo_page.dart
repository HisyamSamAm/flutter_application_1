import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/delivery_task.dart';
import 'package:flutter_application_1/services/logitrack_api_service.dart';

/// Halaman Demo untuk menunjukkan cara kerja Model Class DeliveryTask
class LogiTrackDemoPage extends StatefulWidget {
  const LogiTrackDemoPage({Key? key}) : super(key: key);

  @override
  State<LogiTrackDemoPage> createState() => _LogiTrackDemoPageState();
}

class _LogiTrackDemoPageState extends State<LogiTrackDemoPage> {
  final LogiTrackApiService _apiService = LogiTrackApiService();
  late Future<List<DeliveryTask>> _deliveriesFuture;

  @override
  void initState() {
    super.initState();
    _deliveriesFuture = _apiService.fetchLogiTrackDeliveries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Demo Model Class - DeliveryTask'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          // Header Penjelasan
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '📦 Model Class: DeliveryTask',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueAccent,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'JSON dari API diparsing menggunakan fromJson()',
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                Text(
                  'File: lib/models/delivery_task.dart',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),

          // Contoh JSON
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Contoh JSON dari API:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  '{\n'
                  '  "id": 101,\n'
                  '  "resi": "LOG-8821",\n'
                  '  "penerima": "Budi Santoso",\n'
                  '  "is_delivered": false\n'
                  '}',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // List Data
          Expanded(
            child: FutureBuilder<List<DeliveryTask>>(
              future: _deliveriesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 16),
                        Text('Memuat data dari API...'),
                      ],
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      'Error: ${snapshot.error}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                } else if (snapshot.hasData) {
                  final tasks = snapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        elevation: 2,
                        child: ExpansionTile(
                          leading: Icon(
                            Icons.local_shipping,
                            color: task.isDelivered ? Colors.green : Colors.orange,
                            size: 32,
                          ),
                          title: Text(
                            'Resi: ${task.resi}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text(
                            'Penerima: ${task.penerima}',
                            style: const TextStyle(fontSize: 14),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: task.isDelivered
                                  ? Colors.green.shade100
                                  : Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              task.isDelivered ? 'Terkirim' : 'Proses',
                              style: TextStyle(
                                color: task.isDelivered
                                    ? Colors.green.shade800
                                    : Colors.orange.shade800,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Detail Properti Model:',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  _buildPropertyRow('ID', task.id.toString()),
                                  _buildPropertyRow('Resi', task.resi),
                                  _buildPropertyRow('Penerima', task.penerima),
                                  _buildPropertyRow(
                                    'Is Delivered',
                                    task.isDelivered.toString(),
                                  ),
                                  const Divider(height: 24),
                                  const Text(
                                    'Cara Akses:',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'task.id = ${task.id}\n'
                                    'task.resi = "${task.resi}"\n'
                                    'task.penerima = "${task.penerima}"\n'
                                    'task.isDelivered = ${task.isDelivered}',
                                    style: const TextStyle(
                                      fontFamily: 'monospace',
                                      fontSize: 11,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }
                return const Center(child: Text('Tidak ada data'));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Reload data
          setState(() {
            _deliveriesFuture = _apiService.fetchLogiTrackDeliveries();
          });
        },
        icon: const Icon(Icons.refresh),
        label: const Text('Reload'),
        backgroundColor: Colors.blueAccent,
      ),
    );
  }

  Widget _buildPropertyRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
