import 'package:flutter/material.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Services', style: t.headlineLarge),
        const SizedBox(height: 8),
        Text('Milestone 4 will implement offers + process + CTAs.', style: t.bodyLarge),
      ],
    );
  }
}