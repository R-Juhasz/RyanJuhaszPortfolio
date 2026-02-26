class ProjectLinkSet {
  const ProjectLinkSet({
    this.github,
    this.demo,
    this.playStore,
    this.appStore,
  });

  final String? github;
  final String? demo;
  final String? playStore;
  final String? appStore;
}

class Project {
  const Project({
    required this.title,
    required this.slug,
    required this.summary,
    required this.role,
    required this.stack,
    required this.highlights,
    required this.screenshots,
    required this.links,
    required this.timeline,
    required this.outcomes,
    required this.tags,
  });

  final String title;
  final String slug;
  final String summary;
  final String role;
  final List<String> stack;
  final List<String> highlights;
  final List<String> screenshots;
  final ProjectLinkSet links;
  final String timeline;
  final List<String> outcomes;
  final List<String> tags;
}