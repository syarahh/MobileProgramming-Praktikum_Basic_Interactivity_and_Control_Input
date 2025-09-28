import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const ProfileFormPage(),
    );
  }
}

class ProfileFormPage extends StatefulWidget {
  const ProfileFormPage({super.key});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  final TextEditingController _nameController = TextEditingController();

  String? gender;
  bool isAgreed = false;

  Map<String, bool> hobbies = {
    "Olahraga": false,
    "Musik": false,
    "Membaca": false,
    "Bermain Game": false,
  };

  void _submitData() {
    if (_nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nama tidak boleh kosong!")),
      );
      return;
    }

    if (!isAgreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Harap setujui syarat dan ketentuan!")),
      );
      return;
    }

    String selectedHobbies = hobbies.entries
        .where((e) => e.value)
        .map((e) => e.key)
        .join(", ");

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Data Profil Anda"),
          content: Text(
            "Nama: ${_nameController.text}\n"
                "Jenis Kelamin: ${gender ?? "-"}\n"
                "Hobi: ${selectedHobbies.isEmpty ? '-' : selectedHobbies}\n"
                "Menyetujui Syarat: ${isAgreed ? "Ya" : "Tidak"}",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Tutup"),
            )
          ],
        );
      },
    );
  }

  void _resetForm() {
    setState(() {
      _nameController.clear();
      gender = null;
      isAgreed = false;
      hobbies.updateAll((key, value) => false);
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Profil Sederhana"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _resetForm,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Jenis Kelamin:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Row(
              children: [
                Expanded(
                  child: RadioMenuButton<String>(
                    value: "Laki-laki",
                    groupValue: gender,
                    onChanged: (value) => setState(() => gender = value),
                    child: const Text("Laki-laki", style: TextStyle(fontSize: 16)),
                  ),
                ),
                Expanded(
                  child: RadioMenuButton<String>(
                    value: "Perempuan",
                    groupValue: gender,
                    onChanged: (value) => setState(() => gender = value),
                    child: const Text("Perempuan", style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text("Hobi:", style: TextStyle(fontWeight: FontWeight.bold)),
            Column(
              children: hobbies.keys.map((String key) {
                return CheckboxListTile(
                  title: Text(key),
                  value: hobbies[key],
                  onChanged: (val) {
                    setState(() {
                      hobbies[key] = val ?? false;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            SwitchListTile(
              title: const Text("Saya menyetujui Syarat dan Ketentuan"),
              value: isAgreed,
              onChanged: (val) => setState(() => isAgreed = val),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submitData,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
