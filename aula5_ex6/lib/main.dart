import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Tarefas',
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<bool> tarefasConcluidas = List.generate(5, (index) => false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kindacode.com"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          SizedBox(height: 10),

          ElevatedButton(
            onPressed: () {},
            child: Text("View Completed Tasks"),
          ),

          SizedBox(height: 10),

          Text("You have 5 uncompleted tasks"),

          Expanded(
            child: ListView.builder(
              itemCount: tarefasConcluidas.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.all(10),
                  color: Colors.amber[200],
                  child: ListTile(
                    title: Text("Task 2022-07-09"),
                    subtitle: Text("18:08:3${index}"),
                    trailing: Checkbox(
                      value: tarefasConcluidas[index],
                      onChanged: (value) {
                        setState(() {
                          tarefasConcluidas[index] = value!;
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Aviso"),
                content: Text("Você está no App de Notas de Tarefas"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("OK"),
                  )
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}