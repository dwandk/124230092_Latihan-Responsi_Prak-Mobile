import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String username = "";
  String? savedImagePath;

  final usersBox = Hive.box('users');

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    username = prefs.getString('session') ?? "-";

    savedImagePath = prefs.getString("profile_photo");

    setState(() {});
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.camera);

    if (file != null) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("profile_photo", file.path);

      setState(() {
        savedImagePath = file.path;
      });
    }
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('session');

    Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Foto Profil
            GestureDetector(
              onTap: pickImage, // tap foto untuk ambil gambar
              child: CircleAvatar(
                radius: 60,
                backgroundImage: savedImagePath != null
                    ? FileImage(File(savedImagePath!))
                    : const AssetImage('assets/default.jpg') as ImageProvider,
                child: savedImagePath == null
                    ? const Icon(Icons.camera_alt, size: 30)
                    : null,
              ),
            ),

            const SizedBox(height: 25),

            // Nama (statis)
            const Text(
              "Nama: Andika Dwi Prasetya",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 8),

            // NIM (statis)
            const Text(
              "NIM: 1234567890",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 8),

            // Username dari database/session
            Text(
              "Username: $username",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 40),

            // Tombol Logout
            ElevatedButton.icon(
              onPressed: logout,
              icon: const Icon(Icons.logout),
              label: const Text("Logout"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
              ),
            )
          ],
        ),
      ),
    );
  }
}
