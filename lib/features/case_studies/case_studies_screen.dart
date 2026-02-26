import 'package:flutter/material.dart';

class CaseStudiesScreen extends StatelessWidget {
  const CaseStudiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Case Studies', style: t.headlineLarge),
        const SizedBox(height: 8),
        Text('Optional route. Will be populated after Projects system.', style: t.bodyLarge),
      ],
    );
  }
}