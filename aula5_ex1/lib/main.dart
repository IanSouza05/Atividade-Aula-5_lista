import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GridPage(),
    );
  }
}

class GridPage extends StatelessWidget {
  final List<Map<String, String>> items = [
    {
      "title": "Img 1",
      "image": "https://picsum.photos/300/300?9"
    },
    {
      "title": "Img 2",
      "image": "https://picsum.photos/300/300?2"
    },
    {
      "title": "Img 3",
      "image": "https://picsum.photos/300/300?7"
    },
    {
      "title": "Img 4",
      "image": "https://picsum.photos/300/300?4"
    },
    {
      "title": "Img 5",
      "image": "https://picsum.photos/300/300?8"
    },
    {
      "title": "Img 6",
      "image": "https://picsum.photos/300/300?3"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("GridView atividade")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            return ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  // img
                  Positioned.fill(
                    child: Image.network(
                      items[index]["image"]!,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            Colors.black54,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: Text(
                        items[index]["title"]!,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
