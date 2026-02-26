import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/routing/route_names.dart';
import '../../core/seo/seo_service.dart';
import '../../features/about/about_screen.dart';
import '../../features/case_studies/case_studies_screen.dart';
import '../../features/contact/contact_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/project_detail/project_detail_screen.dart';
import '../../features/projects/projects_screen.dart';
import '../../features/services/services_screen.dart';
import '../../shared/widgets/app_shell.dart';

class AppRouter {
  static final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

  static final GoRouter router = GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/',
    routes: <RouteBase>[
      ShellRoute(
        builder: (context, state, child) {
          return AppShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            name: RouteNames.home,
            pageBuilder: (context, state) {
              SeoService.setTitle('Ryan • Flutter Developer Portfolio');
              SeoService.setDescription(
                'UK-based Flutter developer portfolio. Projects, services, and contact. (Placeholder)',
              );
              return const NoTransitionPage(child: HomeScreen());
            },
          ),
          GoRoute(
            path: '/projects',
            name: RouteNames.projects,
            pageBuilder: (context, state) {
              SeoService.setTitle('Projects • Ryan');
              SeoService.setDescription(
                'Selected Flutter, Firebase, Web & Mobile projects. (Placeholder)',
              );
              return const NoTransitionPage(child: ProjectsScreen());
            },
          ),
          GoRoute(
            path: '/projects/:slug',
            name: RouteNames.projectDetail,
            pageBuilder: (context, state) {
              final slug = state.pathParameters['slug'] ?? 'unknown';
              SeoService.setTitle('Project • $slug • Ryan');
              SeoService.setDescription('Case study template for $slug. (Placeholder)');
              return NoTransitionPage(child: ProjectDetailScreen(slug: slug));
            },
          ),
          GoRoute(
            path: '/case-studies',
            name: RouteNames.caseStudies,
            pageBuilder: (context, state) {
              SeoService.setTitle('Case Studies • Ryan');
              SeoService.setDescription(
                'Deeper engineering write-ups and architecture decisions. (Placeholder)',
              );
              return const NoTransitionPage(child: CaseStudiesScreen());
            },
          ),
          GoRoute(
            path: '/about',
            name: RouteNames.about,
            pageBuilder: (context, state) {
              SeoService.setTitle('About • Ryan');
              SeoService.setDescription('CV-style bio, timeline, and capabilities. (Placeholder)');
              return const NoTransitionPage(child: AboutScreen());
            },
          ),
          GoRoute(
            path: '/services',
            name: RouteNames.services,
            pageBuilder: (context, state) {
              SeoService.setTitle('Services • Ryan');
              SeoService.setDescription('Freelance offer, process, and outcomes. (Placeholder)');
              return const NoTransitionPage(child: ServicesScreen());
            },
          ),
          GoRoute(
            path: '/contact',
            name: RouteNames.contact,
            pageBuilder: (context, state) {
              SeoService.setTitle('Contact • Ryan');
              SeoService.setDescription('Book a call, email, or request a quote. (Placeholder)');
              return const NoTransitionPage(child: ContactScreen());
            },
          ),
        ],
      ),
    ],
    errorPageBuilder: (context, state) {
      SeoService.setTitle('Page not found • Ryan');
      return MaterialPage(
        child: Scaffold(
          body: Center(
            child: Text(
              '404 — Page not found\n${state.uri}',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    },
  );
}