import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:p8/theme_provider.dart';
import 'package:p8/userProvider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    final TextEditingController nameController =
        TextEditingController(text: userProvider.username);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Tema & Pengguna User'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ========================
            // Switch Dark Mode
            // ========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Mode Gelap',
                  style: TextStyle(fontSize: 18),
                ),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    themeProvider.toogleTheme(value);
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),

            // ========================
            // Input Nama Pengguna
            // ========================
            const Text(
              "Nama Pengguna",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Masukkan nama Anda",
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                userProvider.saveUsername(nameController.text);
              },
              child: const Text("Simpan Nama"),
            ),

            const SizedBox(height: 20),

            // ========================
            // Tampilkan nama tersimpan
            // ========================
            Text(
              "Nama tersimpan: ${userProvider.username.isEmpty ? "(belum diisi)" : userProvider.username}",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}