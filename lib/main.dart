import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/widgets/toDo_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: true),
      home: intrtface(),
    );
  }
}

class intrtface extends StatefulWidget {
  const intrtface({super.key});

  @override
  State<intrtface> createState() => _intrtfaceState();
}

class Task {
  String title;
  bool status;
  Task({required this.title, required this.status});
}

List allTasks = [
  Task(title: "Omar Dandis", status: false),
  Task(title: "Eyas Nofal", status: true),  
  Task(title: "Mohammad Zatter", status: true),
];

class _intrtfaceState extends State<intrtface> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(58, 66, 86, 0.7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color.fromRGBO(58, 66, 86, 1),
        title: Text(
          "To Do App",
          style: TextStyle(
            fontSize: 30,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ...allTasks.map((item) => TodoCard(
              varTitle: item.title,
              doneOrNot: item.status
              ))].toList()
        ),
      ),
    );
  }
}