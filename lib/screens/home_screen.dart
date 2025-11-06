import 'package:flutter/material.dart';
import 'package:journey/screens/create_journal_screen.dart';
import 'package:journey/widgets/custom_empty_section_with_btn.dart';
import 'package:journey/widgets/custom_filled_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        landscapeLayout: BottomNavigationBarLandscapeLayout.centered,
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: "Home",
          ),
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
            child: customFilledButton(
              onPressedCallBack: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CreateJournalScreen(),
                  ),
                );
              },
              buttonText: "New journal",
              iconLeading: Icons.add,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            CustomEmptySectionWithBtn(
              icon: Icons.article_rounded,
              title: "Create your new journal",
              subtitle: "Let your creativity blend",
              buttonText: "Lets Create",
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CreateJournalScreen(),
                  ),
                );
              },
            ),
          ],
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
        ),
      ),
    );
  }
}
