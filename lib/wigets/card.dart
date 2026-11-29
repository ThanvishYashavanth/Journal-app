import 'package:flutter/material.dart';
import 'package:journal_app/wigets/data_model.dart';

class JournalCard extends StatelessWidget {
  final Journal journal;
  final Function() onDelete;

  const JournalCard({super.key, required this.journal, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 5,

      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    journal.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(Icons.delete, color: Colors.red),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(journal.description, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 10),
            Text(
              "${journal.date.day}/${journal.date.month}/${journal.date.year}  ${journal.date.hour.toString().padLeft(2, '0')}:${journal.date.minute.toString().padLeft(2, '0')}",
              style: const TextStyle(color: Color.fromARGB(255, 62, 60, 60)),
            ),
          ],
        ),
      ),
    );
  }
}
