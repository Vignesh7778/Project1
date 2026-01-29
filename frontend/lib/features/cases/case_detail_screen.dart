import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CaseDetailScreen extends ConsumerWidget {
  final String caseId;
  const CaseDetailScreen({super.key, required this.caseId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock Data
    final evidenceList = [
      {"id": 101, "name": "suspect_email.eml", "type": "Email", "risk": "High"},
      {"id": 102, "name": "invoice.pdf", "type": "Document", "risk": "Low"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Case #$caseId"),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () {
              // TODO: Generate Report
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Generating Report...")));
            },
          )
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Phishing Attack - FinCorp", style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    const Text("Investigation into suspicious emails received by finance department."),
                  ],
                ),
              ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text("Evidence Items", style: Theme.of(context).textTheme.titleMedium),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: evidenceList.length,
              itemBuilder: (context, index) {
                final item = evidenceList[index];
                return ListTile(
                  leading: Icon(item['type'] == "Email" ? Icons.email : Icons.description),
                  title: Text(item['name'] as String),
                  subtitle: Text("Risk Score: ${item['risk']}"),
                  trailing: ElevatedButton(
                    onPressed: () {
                      context.push('/evidence/${item['id']}/analyze');
                    },
                    child: const Text("Analyze"),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context.push('/cases/$caseId/upload');
        },
        label: const Text("Add Evidence"),
        icon: const Icon(Icons.upload_file),
      ),
    );
  }
}
