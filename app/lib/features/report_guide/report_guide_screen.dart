import 'package:flutter/material.dart';

class ReportGuideScreen extends StatelessWidget {
  const ReportGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Lost money? Call your bank and the 1930 cybercrime helpline now. '
          'You can also report at cybercrime.gov.in.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}
