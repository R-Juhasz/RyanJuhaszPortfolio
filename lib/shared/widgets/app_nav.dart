import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/theme_controller.dart';
import '../utils/responsive_breakpoints.dart';

class AppTopNav extends ConsumerWidget {
  const AppTopNav({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Row(
              children: [
                Row(
                  children: [
                    const _LogoMark(),
                    const SizedBox(width: 12),
                    Container(
                      width: 1,
                      height: 22,
                      color: cs.outlineVariant.withValues(alpha: 0.55),
                    ),
                    const SizedBox(width: 12),
                    InkWell(
                      onTap: () => Scaffold.of(context).openDrawer(),
                      borderRadius: BorderRadius.circular(12),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                        child: Row(
                          children: [
                            Icon(Icons.menu_rounded, size: 18, color: cs.onSurface),
                            const SizedBox(width: 10),
                            Text(
                              'MENU',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                letterSpacing: 2.2,
                                fontWeight: FontWeight.w800,
                                color: cs.onSurface,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                if (!isMobile)
                  IconButton(
                    tooltip: 'Toggle theme',
                    onPressed: () => ref.read(themeControllerProvider.notifier).toggleLightDark(),
                    icon: Icon(Icons.dark_mode_outlined, color: cs.onSurface),
                  ),
                const SizedBox(width: 8),
                _HireMeButton(
                  onPressed: () => context.go('/contact'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppNavDrawer extends StatelessWidget {
  const AppNavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Drawer(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.6)),
                ),
                child: Row(
                  children: [
                    const _LogoMark(),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        AppStrings.name,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              _DrawerLink(label: 'Home', onTap: () => _go(context, '/')),
              _DrawerLink(label: 'Projects', onTap: () => _go(context, '/projects')),
              _DrawerLink(label: 'Case Studies', onTap: () => _go(context, '/case-studies')),
              _DrawerLink(label: 'About', onTap: () => _go(context, '/about')),
              _DrawerLink(label: 'Services', onTap: () => _go(context, '/services')),
              _DrawerLink(label: 'Contact', onTap: () => _go(context, '/contact')),
              const Spacer(),
              Text(
                AppStrings.ctaDownloadCv,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: cs.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _go(BuildContext context, String path) {
    Navigator.of(context).pop();
    context.go(path);
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.6)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(label, style: Theme.of(context).textTheme.titleMedium),
        ),
      ),
    );
  }
}

class _HireMeButton extends StatelessWidget {
  const _HireMeButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: cs.onSurface,
        side: BorderSide(color: cs.primary.withValues(alpha: 0.7)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      icon: Icon(Icons.chat_bubble_outline_rounded, size: 18, color: cs.primary.withValues(alpha: 0.9)),
      label: Text(
        'HIRE ME',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          letterSpacing: 2.2,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _LogoMark extends StatelessWidget {
  const _LogoMark();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      width: 34,
      height: 24,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: cs.onSurface.withValues(alpha: 0.06),
        border: Border.all(color: cs.primary.withValues(alpha: 0.45)),
        boxShadow: [
          BoxShadow(
            blurRadius: 18,
            offset: const Offset(0, 10),
            color: cs.primary.withValues(alpha: 0.14),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.primary.withValues(alpha: 0.95),
          ),
        ),
      ),
    );
  }
}