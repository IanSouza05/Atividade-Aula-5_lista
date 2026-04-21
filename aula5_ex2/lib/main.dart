import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ResponsivePage(),
    );
  }
}

class ResponsivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            // 📱 CELULAR
            return mobileLayout();
          } else {
            // 💻 TABLET / DESKTOP
            return tabletLayout();
          }
        },
      ),
    );
  }

  // 📱 Layout Mobile (vertical)
  Widget mobileLayout() {
    return Column(
      children: [
        SizedBox(height: 20),
        Text("Cheetah Coding",
            style: TextStyle(color: Colors.white, fontSize: 20)),

        SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {}, child: Text("Button 1")),
            SizedBox(width: 10),
            ElevatedButton(onPressed: () {}, child: Text("Button 2")),
          ],
        ),

        SizedBox(height: 20),

        menuItem("Dart"),
        menuItem("JavaScript"),
        menuItem("PHP"),
        menuItem("C++"),
      ],
    );
  }

  // 💻 Layout Tablet (horizontal dividido)
  Widget tabletLayout() {
    return Row(
      children: [
        // Lado esquerdo
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Cheetah Coding",
                  style: TextStyle(color: Colors.white, fontSize: 22)),

              SizedBox(height: 20),

              ElevatedButton(onPressed: () {}, child: Text("Button 1")),
              SizedBox(height: 10),
              ElevatedButton(onPressed: () {}, child: Text("Button 2")),
            ],
          ),
        ),

        // Linha divisória
        Container(
          width: 1,
          color: Colors.white24,
        ),

        // Lado direito
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              menuItem("Dart"),
              menuItem("JavaScript"),
              menuItem("PHP"),
              menuItem("C++"),
            ],
          ),
        ),
      ],
    );
  }

  // 🔹 Item do menu
  Widget menuItem(String text) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.white24),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
