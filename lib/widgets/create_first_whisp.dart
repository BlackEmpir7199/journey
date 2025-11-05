import 'package:flutter/material.dart';
import 'package:journey/screens/create_journal_screen.dart';
import 'package:journey/widgets/custom_filled_button.dart';

class CreateFirstWhisp extends StatelessWidget {
  const CreateFirstWhisp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.40,
      width: MediaQuery.of(context).size.width * 0.45,
      child: Column(
        children: [
          Icon(Icons.my_library_books, size: 30,),
          SizedBox(height: 12),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.35,
            child: Wrap(
              children: [
                Text(
                  "Create your first journal",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
          SizedBox(height: 26),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.75,
            child: Wrap(
              children: [
                Text(
                  "Let your creativity flow through your memories, turning each one into a masterpiece as you begin your new journal.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          SizedBox(height: 38),
          customFilledButton(
            onPressedCallBack: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => CreateJournalScreen()),
              );
            },
            buttonText: "Lets Create",
            buttonTextStyle: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
