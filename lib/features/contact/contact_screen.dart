import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Contact', style: t.headlineLarge),
        const SizedBox(height: 8),
        Text('Milestone 4 will implement UI-only form + links.', style: t.bodyLarge),
      ],
    );
  }
}