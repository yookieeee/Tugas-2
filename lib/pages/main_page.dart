import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'input_mahasiswa_page.dart';
import 'profile_page.dart';
import 'counter_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  List<Map<String, String>> dataMahasiswa = [];

  Future<void> _callNumber(String number) async {
    final Uri url = Uri(scheme: 'tel', path: number);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Tidak bisa membuka aplikasi telepon")),
      );
    }
  }

  void _navigateToInputPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const InputMahasiswaPage()),
    );
    if (result != null) {
      setState(() {
        dataMahasiswa.add(Map<String, String>.from(result));
      });
    }
  }

  void _navigateToProfilePage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );
  }

  void _navigateToCounterPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CounterPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Text(
                "Navigation",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Main Page"),
              selected: true,
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.countertops),
              title: const Text("Counter"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CounterPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: dataMahasiswa.isEmpty
          ? const Center(child: Text("Belum ada data"))
          : ListView.builder(
              itemCount: dataMahasiswa.length,
              itemBuilder: (context, index) {
                final mahasiswa = dataMahasiswa[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Nama: ${mahasiswa['nama'] ?? ''}"),
                        Text("Umur: ${mahasiswa['umur'] ?? ''}"),
                        Text("Alamat: ${mahasiswa['alamat'] ?? ''}"),
                        Text("No. Telepon: ${mahasiswa['kontak'] ?? ''}"),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            final noTelp = mahasiswa['kontak'] ?? '';
                            if (noTelp.isNotEmpty) {
                              _callNumber(noTelp);
                            }
                          },
                          child: const Text("Call"),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: "input",
            onPressed: _navigateToInputPage,
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "profile",
            onPressed: _navigateToProfilePage,
            child: const Icon(Icons.person),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: "counter",
            onPressed: _navigateToCounterPage,
            child: const Icon(Icons.countertops),
          ),
        ],
      ),
    );
  }
}