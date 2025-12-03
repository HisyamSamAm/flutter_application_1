import 'package:flutter/material.dart';
import 'package:flutter_application_1/dashboard_page.dart';
//import 'package:flutter_application_1/api_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  // Variabel state untuk melacak visibilitas password
  bool _isPasswordVisible = false;
  // Buat controller
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  // ... di dalam build method LoginPage @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ... AppBar tetap sama
      appBar: AppBar(
        title: const Text('LoginTrack - Login'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Memberi jarak di sekeliling
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // Pusatkan secara vertikal
          children: [
            // 1. Tambahkan Ikon atau Logo
            const Icon(
              Icons.local_shipping,
              size: 80,
              color: Colors.blueAccent,
            ),
            const SizedBox(height: 48), // Memberi jarak vertikal
            // 2. Tambahkan TextField untuk Email
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email tidak boleh kosong';
                }
                if (!value.contains('@')) {
                  return 'Masukkan format email yang valid';
                }
                return null;
              },
            ),
            const SizedBox(height: 16), // Memberi jarak vertikal
            // 3. Tambahkan TextField untuk Password
            TextFormField(
              controller: _passwordController,
              // 1. Gunakan variabel state untuk properti obscureText
              obscureText: !_isPasswordVisible,
              decoration: InputDecoration(
                labelText: 'Password',
                border: const OutlineInputBorder(),
                // 2. Tambahkan ikon di akhir field
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons.visibility
                        : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Password tidak boleh kosong';
                }
                if (value.length < 6) {
                  return 'Password minimal harus 6 karakter';
                }
                return null;
              },
            ),
            const SizedBox(height: 32), // Memberi jarak vertikal
            // 4. Tambahkan Tombol Login
            // Bungkus dengan SizedBox agar bisa mengatur lebar tombol
            SizedBox(
              width: double.infinity, // Lebar tombol penuh
              height: 50,
              child: ElevatedButton(
                // ... di dalam ElevatedButton
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    print('Form valid!');
                    print('Email: ${_emailController.text}');
                    print('Password: ${_passwordController.text}');

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const DashboardPage()),
                    );
                  } else {
                    print('Form tidak valid!');
                  }
                },
                child: const Text('LOGIN', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
          ),
        ),
      ),
    );
  }
}
