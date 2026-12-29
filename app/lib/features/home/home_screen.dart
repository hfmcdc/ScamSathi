import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../analyse_message/analyse_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    // A ListView scrolls, so large font settings never cut content off.
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('What would you like to check?', style: text.headlineSmall),
        const SizedBox(height: 20),
        const _ActionButton(
          icon: Icons.sms,
          title: 'Check a message',
          subtitle: 'SMS, WhatsApp or email',
          screen: AnalyseScreen(),
        ),
        const SizedBox(height: 12),
        const _ActionButton(
          icon: Icons.link,
          title: 'Check a link',
          subtitle: 'A website address you are unsure about',
          screen: _LinkScreen(),
        ),
        const SizedBox(height: 24),
        Text(
          'Never share your OTP, password or UPI PIN with anyone.',
          style: text.bodyLarge,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.screen,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget screen;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Material(
      color: paleBlue,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => screen),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, size: 36, color: navy),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: text.titleLarge),
                    Text(subtitle, style: text.bodyMedium),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LinkScreen extends StatelessWidget {
  const _LinkScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check a link')),
      body: const Center(child: Text('This screen is not built yet.')),
    );
  }
}
