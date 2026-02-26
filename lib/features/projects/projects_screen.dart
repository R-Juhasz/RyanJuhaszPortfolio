import 'package:flutter/material.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Projects', style: t.headlineLarge),
        const SizedBox(height: 8),
        Text('Milestone 3 will add search/filter + project cards.', style: t.bodyLarge),
      ],
    );
  }
}