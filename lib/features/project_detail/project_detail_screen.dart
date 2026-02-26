import 'package:flutter/material.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Project: $slug', style: t.headlineLarge),
        const SizedBox(height: 8),
        Text('Milestone 3 will build the case study template.', style: t.bodyLarge),
      ],
    );
  }
}