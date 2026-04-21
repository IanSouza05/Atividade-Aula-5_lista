import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FormPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FormPage extends StatefulWidget {
  @override
  _FormPageState createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _dobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Flutter Form Demo"), titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 22,
      ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🔹 NAME
            Row(
              children: [
                Icon(Icons.person),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: "Nome",
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            // 🔹 PHONE
            Row(
              children: [
                Icon(Icons.phone),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: "Celular",
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 10),

            // 🔹 DOB
            Row(
              children: [
                Icon(Icons.calendar_today),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _dobController,
                    decoration: InputDecoration(
                      labelText: "Nascimento",
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),

            // 🔹 BOTÃO
            ElevatedButton(
              onPressed: () {
                String name = _nameController.text;
                String phone = _phoneController.text;
                String dob = _dobController.text;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Nome: $name | Celulat: $phone | Nascimento: $dob",
                    ),
                  ),
                );
              },
              child: Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}