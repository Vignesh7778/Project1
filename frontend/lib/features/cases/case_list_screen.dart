import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CaseListScreen extends ConsumerWidget {
  const CaseListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock Data
    final cases = [
      {"id": 1, "title": "Phishing Attack - FinCorp", "status": "Open", "date": "2023-10-27"},
      {"id": 2, "title": "Ransomware Trace", "status": "Closed", "date": "2023-10-25"},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Investigation Cases")),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/cases/create'),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: cases.length,
        itemBuilder: (context, index) {
          final caseItem = cases[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.work)),
              title: Text(caseItem['title'] as String),
              subtitle: Text("Status: ${caseItem['status']} • Date: ${caseItem['date']}"),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                context.push('/cases/${caseItem['id']}');
              },
            ),
          );
        },
      ),
    );
  }
}
