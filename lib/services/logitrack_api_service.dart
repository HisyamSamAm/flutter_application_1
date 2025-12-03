import 'dart:convert';
import 'package:flutter_application_1/models/delivery_task.dart';

/// Service untuk mensimulasikan API LogiTrack
class LogiTrackApiService {
  
  /// Simulasi data JSON dari server
  /// Ini adalah contoh respon yang diterima dari REST API
  String getMockJsonResponse() {
    return '''
    [
      {
        "id": 101,
        "resi": "LOG-8821",
        "penerima": "Budi Santoso",
        "is_delivered": false
      },
      {
        "id": 102,
        "resi": "LOG-8822",
        "penerima": "Ani Wijaya",
        "is_delivered": true
      },
      {
        "id": 103,
        "resi": "LOG-8823",
        "penerima": "Candra Kusuma",
        "is_delivered": false
      },
      {
        "id": 104,
        "resi": "LOG-8824",
        "penerima": "Desi Rahayu",
        "is_delivered": true
      }
    ]
    ''';
  }

  /// Fungsi untuk mengambil dan parsing data dari API
  Future<List<DeliveryTask>> fetchLogiTrackDeliveries() async {
    // Simulasi delay network (seperti API real)
    await Future.delayed(const Duration(seconds: 2));

    try {
      // Ambil JSON response (dalam real app, ini dari http.get)
      String jsonString = getMockJsonResponse();
      
      // Parse JSON string menjadi List<dynamic>
      List<dynamic> jsonList = jsonDecode(jsonString);
      
      // Convert setiap item JSON menjadi DeliveryTask object menggunakan fromJson
      List<DeliveryTask> tasks = jsonList
          .map((json) => DeliveryTask.fromJson(json))
          .toList();
      
      return tasks;
    } catch (e) {
      throw Exception('Gagal memuat data: $e');
    }
  }

  /// Contoh parsing satu item JSON
  DeliveryTask parseSingleJson() {
    // JSON dari soal
    Map<String, dynamic> json = {
      "id": 101,
      "resi": "LOG-8821",
      "penerima": "Budi Santoso",
      "is_delivered": false
    };

    // Parse menggunakan factory method fromJson
    return DeliveryTask.fromJson(json);
  }
}
