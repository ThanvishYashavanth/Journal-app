import 'package:flutter/material.dart';
import 'package:journal_app/wigets/card.dart';
import 'package:journal_app/wigets/data.dart';
import 'add_journal_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  void openScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return const AddJournalScreen();
        },
      ),
    );

    setState(() {});
  }

  void deleteJournal(int index) {
    setState(() {
      journalList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[800],
      appBar: AppBar(title: const Text("My Journal"), centerTitle: true),
      body: ListView.builder(
        itemCount: journalList.length,
        itemBuilder: (context, index) {
          return JournalCard(
            journal: journalList[index],
            onDelete: () {
              deleteJournal(index);
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}
