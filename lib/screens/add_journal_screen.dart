import 'package:flutter/material.dart';
import 'package:journal_app/wigets/data.dart';
import 'package:journal_app/wigets/data_model.dart';

class AddJournalScreen extends StatefulWidget {
  const AddJournalScreen({super.key});

  @override
  State<AddJournalScreen> createState() {
    return _AddJournalScreenState();
  }
}

class _AddJournalScreenState extends State<AddJournalScreen> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();

  void saveJournal() {
    Journal newJournal = Journal(
      title: titleController.text,
      description: descriptionController.text,
      date: DateTime.now(),
      time: DateTime.now(),
    );
    journalList.add(newJournal);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Journal"),
        backgroundColor: Colors.orange[800],
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: Container(
        color: Colors.blue[800],
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Title",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: "Enter title",
                filled: true,
                fillColor: const Color.fromARGB(
                  255,
                  196,
                  220,
                  240,
                ), // Background color
                border: const OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Description",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Enter description",
                filled: true,
                fillColor: const Color.fromARGB(255, 185, 218, 245),
                border: const OutlineInputBorder(),

                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue.shade800),
                ),
              ),
            ),

            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveJournal,
                child: const Text("Save"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
