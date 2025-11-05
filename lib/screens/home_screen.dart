import 'package:flutter/material.dart';
import 'package:journey/widgets/create_first_whisp.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        elevation: 0,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.my_library_books),
            label: "Journals",
          ),
        ],
      ),
      appBar: AppBar(
        toolbarHeight: 85,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: CircleAvatar(
            backgroundColor: const Color.fromARGB(255, 2, 78, 210),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: FilledButton(
              onPressed: () {},
              style: ButtonStyle(
                backgroundColor: WidgetStateColor.resolveWith(
                  (states) => Colors.black,
                ),
              ),
              child: Row(children: [Icon(Icons.add), Text("New journal")]),
            ),
          ),
        ],
      ),
      body: Column(
        children: [CreateFirstWhisp()],
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
      ),
    );
  }
}
