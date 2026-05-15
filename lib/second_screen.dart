import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. Ambil data yang dihantar dari HomeScreen
    final Map<String, dynamic> userData = 
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    // 2. Format tarikh lahir (Ambil tarikh sahaja)
    final DateTime dob = userData['dateOfBirth'];
    final String formattedDob = '${dob.toLocal()}'.split(' ')[0];

    // 3. Dapatkan waktu sekarang (Waktu pendaftaran digenerate apabila skrin ini dibuka)
    final DateTime now = DateTime.now();
    // Memotong string untuk ambil format 'YYYY-MM-DD HH:MM:SS' sahaja
    final String registrationTime = '${now.toLocal()}'.split('.')[0]; 

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Information'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- WAKTU REGISTER DI ATAS NAMA ---
            Text(
              'Times: $registrationTime',
                style: const TextStyle(
                fontSize: 16, 
                fontWeight: FontWeight.bold, 
              ),
            ),
            const Divider(height: 24, thickness: 1), // Garis pemisah yang kemas

            // --- MAKLUMAT USER ---
            Text('Name: ${userData['name']}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Age: ${userData['age']}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Date of Birth: $formattedDob', style: const TextStyle(fontSize: 18)), 
            const SizedBox(height: 8),
            Text('Gender: ${userData['gender']}', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}