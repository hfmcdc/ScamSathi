import 'package:flutter/material.dart';

import '../../core/api_client.dart';
import '../../core/redaction.dart';
import '../result/result_screen.dart';

class AnalyseScreen extends StatefulWidget {
  const AnalyseScreen({super.key, this.api});

  /// Tests pass a fake here.
  final ApiClient? api;

  @override
  State<AnalyseScreen> createState() => _AnalyseScreenState();
}

class _AnalyseScreenState extends State<AnalyseScreen> {
  final _text = TextEditingController();
  late final _api = widget.api ?? ApiClient();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _check() async {
    final message = _text.text.trim();
    if (message.isEmpty) {
      setState(() => _error = 'Paste a message first.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await _api.analyseMessage(redact(message));
      if (!mounted) return;
      await Navigator.of(context).push(MaterialPageRoute<void>(
          builder: (_) => ResultScreen(result: result)));
    } catch (_) {
      if (mounted) {
        setState(() => _error =
            'Could not check the message. Check your internet and try again.');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check a message')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _text,
            minLines: 6,
            maxLines: 12,
            maxLength: 5000,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              hintText: 'Paste the SMS, WhatsApp message or email here',
            ),
          ),
          const SizedBox(height: 8),
          const Text('Long numbers and email or UPI IDs are hidden before '
              'sending. Remove names and addresses yourself.'),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _busy ? null : _check,
            style: FilledButton.styleFrom(
                padding: const EdgeInsets.all(18)),
            child: Text(_busy ? 'Checking…' : 'Check message'),
          ),
        ],
      ),
    );
  }
}
