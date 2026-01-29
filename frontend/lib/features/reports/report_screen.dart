import 'package:flutter/material.dart';

class ReportScreen extends StatelessWidget {
  final String caseId;
  const ReportScreen({super.key, required this.caseId});

  @override
  Widget build(BuildContext context) {
    // In a real app, this would render HTML or PDF
    // For now, we show a preview text
    return Scaffold(
      appBar: AppBar(title: Text("Report Preview - Case #$caseId")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white, // Paper look
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const Center(child: Text("FORENSIX INVESTIGATION REPORT", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black))),
                   const Divider(color: Colors.black),
                   const SizedBox(height: 20),
                   _reportRow("Case Ref:", "#$caseId"),
                   _reportRow("Generated:", DateTime.now().toString()),
                   _reportRow("Investigator:", "Admin User"),
                   const SizedBox(height: 20),
                   const Text("EXECUTIVE SUMMARY", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                   const SizedBox(height: 10),
                   const Text(
                     "Automated analysis detected 1 high-risk artifact indicating a potential phishing campaign targeting financial assets. The evidence 'suspect_email.eml' contains known malicious indicators.",
                     style: TextStyle(color: Colors.black87),
                   ),
                   const SizedBox(height: 20),
                   const Text("EVIDENCE LIST", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                   const SizedBox(height: 10),
                   _evidenceRow("suspect_email.eml", "High Risk (85%)"),
                   _evidenceRow("invoice.pdf", "Low Risk (12%)"),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Exporting to PDF...")));
        },
        child: const Icon(Icons.download),
      ),
    );
  }

  Widget _reportRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 100, child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black))),
          Expanded(child: Text(value, style: const TextStyle(color: Colors.black))),
        ],
      ),
    );
  }

  Widget _evidenceRow(String name, String status) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
          Text(status, style: TextStyle(color: status.contains("High") ? Colors.red : Colors.green, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
