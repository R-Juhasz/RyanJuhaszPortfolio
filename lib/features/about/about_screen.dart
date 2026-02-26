import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About', style: t.headlineLarge),
        const SizedBox(height: 8),
        Text('Milestone 4 will implement CV bio + timeline.', style: t.bodyLarge),
      ],
    );
  }
}