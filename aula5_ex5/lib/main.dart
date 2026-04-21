import 'package:flutter/material.dart';
import 'package:aula5_ex5/fab_bottom_app_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(title: 'Home'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;

  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _selectedIndex = 0;

  final List<String> _pages = [
    "Home",
    "Search",
    "Profile",
    "Settings"
  ];

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),

      // 🔹 Conteúdo da tela
      body: Center(
        child: Text(
          "TAB: $_selectedIndex",
          style: TextStyle(fontSize: 28),
        ),
      ),

      // 🔹 BOTÃO FLUTUANTE
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,


      // 🔹 BOTTOM APP BAR
      bottomNavigationBar: FABBottomAppBar(
        items: [
          FABBottomAppBarItem(iconData: Icons.menu, text: "This"),
          FABBottomAppBarItem(iconData: Icons.layers, text: "Is"),
          FABBottomAppBarItem(iconData: Icons.dashboard, text: "Bottom"),
          FABBottomAppBarItem(iconData: Icons.info, text: "Bar"),
        ],
        centerItemText: "A",
        backgroundColor: Colors.white,
        color: Colors.grey,
        selectedColor: Colors.red,
        notchedShape: CircularNotchedRectangle(), // 🔥 aqui também
        onTabSelected: _onTabSelected,
      ),
    );
  }
}