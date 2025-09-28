import 'package:flutter/material.dart';

void main() {
runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false, //
theme: ThemeData(
useMaterial3: true,
colorSchemeSeed: Colors.deepPurple,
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
// Controller untuk TextField
final TextEditingController _nameController = TextEditingController();
final TextEditingController _emailController = TextEditingController();

// State input
String gender = "Laki-laki"; // default
bool isAgreed = false;
bool switchNotif = true;
String dropdownValue = "One";
double sliderValue = 20;

// Popup Submit
void _submitData() {
if (!isAgreed) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text("Harap setujui persyaratan!")),
);
return;
}

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Data Profil"),
          content: Text(
            "Nama: ${_nameController.text}\n"
            "Email: ${_emailController.text}\n"
            "Jenis Kelamin: $gender\n"
            "Pilihan Dropdown: $dropdownValue\n"
            "Nilai Slider: ${sliderValue.round()}\n"
            "Notifikasi: ${switchNotif ? "Aktif" : "Mati"}",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            )
          ],
        );
      },
    );
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("Form Profil"),
actions: [
IconButton(
icon: const Icon(Icons.refresh),
onPressed: () {
setState(() {
_nameController.clear();
_emailController.clear();
gender = "Laki-laki";
isAgreed = false;
switchNotif = true;
dropdownValue = "One";
sliderValue = 20;
});
},
)
],
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
// TextField Nama
TextField(
controller: _nameController,
decoration: const InputDecoration(
labelText: "Nama",
border: OutlineInputBorder(),
),
),
const SizedBox(height: 16),

            // TextField Email
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Radio Button Jenis Kelamin
            const Text("Jenis Kelamin:"),
            RadioListTile<String>(
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: gender,
              onChanged: (value) {
                setState(() => gender = value!);
              },
            ),
            RadioListTile<String>(
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: gender,
              onChanged: (value) {
                setState(() => gender = value!);
              },
            ),
            const SizedBox(height: 16),

            // Dropdown
            DropdownButton<String>(
              value: dropdownValue,
              items: ["One", "Two", "Three", "Four"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() => dropdownValue = value!);
              },
            ),
            const SizedBox(height: 16),

            // Slider
            Text("Nilai Slider: ${sliderValue.round()}"),
            Slider(
              value: sliderValue,
              min: 0,
              max: 100,
              divisions: 100,
              label: sliderValue.round().toString(),
              onChanged: (val) {
                setState(() => sliderValue = val);
              },
            ),
            const SizedBox(height: 16),

            // Switch
            SwitchListTile(
              title: const Text("Aktifkan Notifikasi"),
              value: switchNotif,
              onChanged: (val) {
                setState(() => switchNotif = val);
              },
            ),
            const SizedBox(height: 16),

            // Checkbox Persyaratan
            CheckboxListTile(
              title: const Text("Saya menyetujui persyaratan"),
              value: isAgreed,
              onChanged: (val) {
                setState(() => isAgreed = val ?? false);
              },
            ),
            const SizedBox(height: 20),

            // Button Submit
            Center(
              child: ElevatedButton(
                onPressed: _submitData,
                child: const Text("Submit"),
              ),
            )
          ],
        ),
      ),
    );
}
}
