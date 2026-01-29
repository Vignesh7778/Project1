import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

class AnalysisResultScreen extends ConsumerWidget {
  final String evidenceId;
  const AnalysisResultScreen({super.key, required this.evidenceId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Mock Result
    const riskScore = 85.0; // High risk

    return Scaffold(
      appBar: AppBar(title: Text("Analysis Result - #$evidenceId")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _RiskGauge(score: riskScore),
            const SizedBox(height: 24),
            Text("Verdict: MALICIOUS", 
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.red, fontWeight: FontWeight.bold
              ),
            ),
            const SizedBox(height: 16),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Indicators of Compromise (IoCs)", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Divider(),
                    ListTile(
                      leading: Icon(Icons.warning, color: Colors.orange),
                      title: Text("Suspicious Sender Domain"),
                    ),
                    ListTile(
                      leading: Icon(Icons.link_off, color: Colors.red),
                      title: Text("Phishing Link Detected"),
                      subtitle: Text("http://malicious-site.com/login"),
                    ),
                    ListTile(
                      leading: Icon(Icons.onetwothree, color: Colors.amber),
                      title: Text("High Entropy"),
                      subtitle: Text("Possible packed executable code"),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text("AI Recommendation:", style: TextStyle(fontWeight: FontWeight.bold)),
            const Text("Quarantine this file immediately and reset user credentials."),
          ],
        ),
      ),
    );
  }
}

class _RiskGauge extends StatelessWidget {
  final double score;
  const _RiskGauge({required this.score});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: Stack(
        children: [
          PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(color: Colors.red, value: score, radius: 20, showTitle: false),
                PieChartSectionData(color: Colors.grey[800], value: 100 - score, radius: 20, showTitle: false),
              ],
              startDegreeOffset: 270,
              sectionsSpace: 0,
              centerSpaceRadius: 60,
            ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("${score.toInt()}%", 
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold)
                ),
                Text("RISK SCORE", style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
