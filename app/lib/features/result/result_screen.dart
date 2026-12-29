import 'package:flutter/material.dart';

import '../../core/api_client.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});

  final AnalysisResult result;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // Words and an icon, so the warning never depends on colour alone.
    final (title, icon, color) = switch (result.level) {
      'high_risk' => ('High risk', Icons.dangerous, const Color(0xFFB00020)),
      'be_careful' => ('Be careful', Icons.warning, const Color(0xFF8A5300)),
      'no_warning_signs' => (
          'No warning signs found',
          Icons.info,
          const Color(0xFF0B1F3A)
        ),
      _ => ('Not checked', Icons.help, const Color(0xFF0B1F3A)),
    };

    return Scaffold(
      appBar: AppBar(title: const Text('Result')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Icon(icon, size: 72, color: color),
          Text(title,
              textAlign: TextAlign.center,
              style: text.headlineSmall?.copyWith(color: color)),
          const SizedBox(height: 24),
          if (result.reasons.isNotEmpty) ...[
            Text('Why (rule checks)', style: text.titleLarge),
            for (final reason in result.reasons)
              Text('• $reason', style: text.bodyLarge),
            const SizedBox(height: 20),
          ],
          Text('What to do next', style: text.titleLarge),
          for (final step in result.nextSteps)
            Text('• $step', style: text.bodyLarge),
          const SizedBox(height: 20),
          Text(result.note, style: text.bodyMedium),
        ],
      ),
    );
  }
}
