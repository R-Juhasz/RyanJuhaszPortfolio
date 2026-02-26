import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_strings.dart';
import '../../shared/utils/responsive_breakpoints.dart';
import '../../shared/widgets/primary_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _LandingHero(),
        SizedBox(height: isDesktop ? 24 : 18),
        const _ProofStrip(),
        const SizedBox(height: 28),
        const _FeaturedProjects(),
        const SizedBox(height: 28),
        const _SkillsStack(),
        const SizedBox(height: 28),
        const _ExperienceTimeline(),
        const SizedBox(height: 28),
        const _ServicesSection(),
        const SizedBox(height: 28),
        const _Testimonials(),
        const SizedBox(height: 28),
        const _ContactCta(),
      ],
    );
  }
}

class _LandingHero extends StatelessWidget {
  const _LandingHero();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    final isMobile = ResponsiveBreakpoints.isMobile(context);
    final isDesktop = ResponsiveBreakpoints.isDesktop(context);

    final headlineStyle = (isMobile ? t.displayMedium : t.displayLarge)?.copyWith(
      fontWeight: FontWeight.w900,
      letterSpacing: -1.0,
      height: 0.95,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) {
        return Opacity(
          opacity: v,
          child: Transform.translate(
            offset: Offset(0, (1 - v) * 10),
            child: child,
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(isMobile ? 18 : 24),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.55)),
          boxShadow: [
            BoxShadow(
              blurRadius: 30,
              offset: const Offset(0, 18),
              color: cs.primary.withValues(alpha: 0.12),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, c) {
            final wide = c.maxWidth >= 940;

            final left = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hi, my\nname is',
                  style: headlineStyle,
                ),
                const SizedBox(height: 6),
                Text(
                  'Ryan.',
                  style: headlineStyle?.copyWith(
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  AppStrings.title,
                  style: t.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: cs.onSurface,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 10),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Text(
                    AppStrings.positioning,
                    style: t.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    PrimaryButton(
                      label: AppStrings.ctaProjects,
                      icon: Icons.work_outline_rounded,
                      onPressed: () => context.go('/projects'),
                    ),
                    _SecondaryButton(
                      label: AppStrings.ctaContact,
                      icon: Icons.mail_outline_rounded,
                      onPressed: () => context.go('/contact'),
                    ),
                    _SecondaryButton(
                      label: AppStrings.ctaDownloadCv,
                      icon: Icons.download_rounded,
                      onPressed: null,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: cs.outlineVariant.withValues(alpha: 0.45),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'SCROLL',
                      style: t.bodySmall?.copyWith(
                        letterSpacing: 3.0,
                        fontWeight: FontWeight.w900,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: cs.outlineVariant.withValues(alpha: 0.45),
                      ),
                    ),
                  ],
                ),
              ],
            );

            final right = Container(
              height: wide ? 360 : 280,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
                color: cs.onSurface.withValues(alpha: 0.02),
              ),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: CustomPaint(
                        painter: _HatchPainter(
                          lineColor: cs.primary.withValues(alpha: 0.18),
                          bg: cs.primary.withValues(alpha: 0.05),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: AspectRatio(
                      aspectRatio: 1.1,
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Image.asset('assets/images/toonRye.png',
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 14,
                    bottom: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: cs.surface.withValues(alpha: 0.92),
                        border: Border.all(color: cs.primary.withValues(alpha: 0.45)),
                      ),
                      child: Text(
                        'Avatar illustration: To fill in',
                        style: t.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );

            if (!wide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  left,
                  const SizedBox(height: 16),
                  right,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 6, child: left),
                const SizedBox(width: 18),
                Expanded(flex: 5, child: right),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HatchPainter extends CustomPainter {
  _HatchPainter({required this.lineColor, required this.bg});

  final Color lineColor;
  final Color bg;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bgPaint = Paint()..color = bg;
    canvas.drawRect(rect, bgPaint);

    final p = Paint()
      ..color = lineColor
      ..strokeWidth = 1;

    const gap = 8.0;
    for (double x = -size.height; x < size.width + size.height; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), p);
    }
  }

  @override
  bool shouldRepaint(covariant _HatchPainter oldDelegate) {
    return oldDelegate.lineColor != lineColor || oldDelegate.bg != bg;
  }
}

class _AvatarLineArtPainter extends CustomPainter {
  _AvatarLineArtPainter({
    required this.stroke,
    required this.fill,
    required this.glow,
  });

  final Color stroke;
  final Color fill;
  final Color glow;

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.width, size.height);
    final center = Offset(size.width / 2, size.height / 2);

    final glowPaint = Paint()
      ..color = glow
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);

    canvas.drawCircle(center, s * 0.44, glowPaint);

    final line = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final softFill = Paint()
      ..color = fill
      ..style = PaintingStyle.fill;

    final headR = s * 0.26;
    canvas.drawCircle(center.translate(0, -s * 0.02), headR, softFill);
    canvas.drawCircle(center.translate(0, -s * 0.02), headR, line);

    final hair = Path()
      ..moveTo(center.dx - headR * 0.85, center.dy - headR * 0.55)
      ..quadraticBezierTo(center.dx - headR * 0.2, center.dy - headR * 1.05, center.dx + headR * 0.55, center.dy - headR * 0.75)
      ..quadraticBezierTo(center.dx + headR * 0.95, center.dy - headR * 0.55, center.dx + headR * 0.75, center.dy - headR * 0.25)
      ..quadraticBezierTo(center.dx + headR * 0.1, center.dy - headR * 0.05, center.dx - headR * 0.85, center.dy - headR * 0.55)
      ..close();

    canvas.drawPath(hair, Paint()..color = stroke.withValues(alpha: 0.12));
    canvas.drawPath(hair, line);

    final glassesY = center.dy - headR * 0.05;
    final lensW = headR * 0.78;
    final lensH = headR * 0.48;
    final gap = headR * 0.18;

    final leftRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx - gap - lensW * 0.5, glassesY), width: lensW, height: lensH),
      Radius.circular(headR * 0.16),
    );

    final rightRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(center.dx + gap + lensW * 0.5, glassesY), width: lensW, height: lensH),
      Radius.circular(headR * 0.16),
    );

    canvas.drawRRect(leftRect, line);
    canvas.drawRRect(rightRect, line);
    canvas.drawLine(Offset(center.dx - gap * 0.5, glassesY), Offset(center.dx + gap * 0.5, glassesY), line);

    canvas.drawCircle(Offset(center.dx - gap - lensW * 0.25, glassesY), headR * 0.04, Paint()..color = stroke.withValues(alpha: 0.9));
    canvas.drawCircle(Offset(center.dx + gap + lensW * 0.25, glassesY), headR * 0.04, Paint()..color = stroke.withValues(alpha: 0.9));

    final mouth = Path()
      ..moveTo(center.dx - headR * 0.22, center.dy + headR * 0.20)
      ..quadraticBezierTo(center.dx, center.dy + headR * 0.30, center.dx + headR * 0.22, center.dy + headR * 0.20);
    canvas.drawPath(mouth, line);

    final neck = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center.translate(0, headR * 0.78), width: headR * 0.62, height: headR * 0.5),
      Radius.circular(headR * 0.18),
    );
    canvas.drawRRect(neck, softFill);
    canvas.drawRRect(neck, line);

    final shoulders = Path()
      ..moveTo(center.dx - headR * 1.15, center.dy + headR * 1.55)
      ..quadraticBezierTo(center.dx, center.dy + headR * 1.20, center.dx + headR * 1.15, center.dy + headR * 1.55)
      ..lineTo(center.dx + headR * 1.15, center.dy + headR * 1.95)
      ..lineTo(center.dx - headR * 1.15, center.dy + headR * 1.95)
      ..close();

    canvas.drawPath(shoulders, softFill);
    canvas.drawPath(shoulders, line);
  }

  @override
  bool shouldRepaint(covariant _AvatarLineArtPainter oldDelegate) {
    return oldDelegate.stroke != stroke || oldDelegate.fill != fill || oldDelegate.glow != glow;
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SizedBox(
      height: 46,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: cs.onSurface,
          side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.65)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: onPressed == null ? cs.onSurfaceVariant : cs.onSurface),
            const SizedBox(width: 10),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class _ProofStrip extends StatelessWidget {
  const _ProofStrip();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    final items = const <_ProofItem>[
      _ProofItem(value: 'X+', label: 'Apps shipped (To fill in)'),
      _ProofItem(value: 'Flutter', label: 'Web + Mobile delivery'),
      _ProofItem(value: 'Firebase', label: 'Auth, Firestore, Storage'),
      _ProofItem(value: 'Scale', label: 'Cost-aware data design'),
    ];

    return Container(
      padding: EdgeInsets.all(isMobile ? 14 : 16),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: Wrap(
        spacing: 14,
        runSpacing: 12,
        children: items.map((e) => _ProofPill(item: e)).toList(),
      ),
    );
  }
}

class _ProofItem {
  const _ProofItem({required this.value, required this.label});
  final String value;
  final String label;
}

class _ProofPill extends StatelessWidget {
  const _ProofPill({required this.item});

  final _ProofItem item;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: cs.onSurface.withValues(alpha: 0.03),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.value,
            style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(width: 10),
          Text(
            item.label,
            style: t.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _FeaturedProjects extends StatelessWidget {
  const _FeaturedProjects();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    final cards = const <_ProjectCardModel>[
      _ProjectCardModel(
        title: 'GoldenBallz',
        outcome: 'Football prediction product with scalable architecture. (To fill in)',
        stack: ['Flutter', 'Firebase', 'Riverpod', 'GoRouter'],
        slug: 'goldenballz',
      ),
      _ProjectCardModel(
        title: 'Achieve75',
        outcome: '75-day challenge app with reminders and tracking. (To fill in)',
        stack: ['Flutter', 'Local storage', 'Notifications'],
        slug: 'achieve75',
      ),
      _ProjectCardModel(
        title: 'Cleaniverse',
        outcome: 'Service business app/web experience. (To fill in)',
        stack: ['Flutter', 'Web', 'UI/UX'],
        slug: 'cleaniverse',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text('Featured Projects', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
            ),
            if (!isMobile)
              _TextLink(
                label: 'View all',
                onTap: () => context.go('/projects'),
              ),
          ],
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            final cols = w >= 980 ? 3 : (w >= 640 ? 2 : 1);
            final gap = 14.0;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: List.generate(cards.length, (i) {
                final width = (w - gap * (cols - 1)) / cols;
                return SizedBox(width: width, child: _ProjectCard(model: cards[i]));
              }),
            );
          },
        ),
        const SizedBox(height: 10),
        if (isMobile)
          Align(
            alignment: Alignment.centerLeft,
            child: _TextLink(
              label: 'View all projects',
              onTap: () => context.go('/projects'),
            ),
          ),
        const SizedBox(height: 6),
        Divider(color: cs.outlineVariant.withValues(alpha: 0.35)),
      ],
    );
  }
}

class _ProjectCardModel {
  const _ProjectCardModel({
    required this.title,
    required this.outcome,
    required this.stack,
    required this.slug,
  });

  final String title;
  final String outcome;
  final List<String> stack;
  final String slug;
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.model});

  final _ProjectCardModel model;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    final border = _hover
        ? cs.primary.withValues(alpha: 0.55)
        : cs.outlineVariant.withValues(alpha: 0.45);

    final shadow = _hover
        ? [
      BoxShadow(
        blurRadius: 24,
        offset: const Offset(0, 14),
        color: cs.primary.withValues(alpha: 0.14),
      ),
    ]
        : [
      BoxShadow(
        blurRadius: 18,
        offset: const Offset(0, 12),
        color: Colors.black.withValues(alpha: 0.08),
      ),
    ];

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border),
          boxShadow: shadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.model.title,
              style: t.titleLarge?.copyWith(fontWeight: FontWeight.w900, letterSpacing: -0.2),
            ),
            const SizedBox(height: 10),
            Text(
              widget.model.outcome,
              style: t.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.model.stack.map((s) => _Chip(label: s)).toList(),
            ),
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: _TextLink(
                label: 'View project',
                onTap: () => context.go('/projects/${widget.model.slug}'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillsStack extends StatelessWidget {
  const _SkillsStack();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Skills + Tech Stack', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            final cols = w >= 980 ? 4 : (w >= 720 ? 2 : 1);
            final gap = 14.0;

            const blocks = [
              _SkillBlock(
                title: 'Flutter / Dart',
                items: ['Flutter Web', 'Flutter Mobile', 'Dart 3+', 'Widgets', 'Animations'],
              ),
              _SkillBlock(
                title: 'Architecture',
                items: ['Clean Architecture', 'Riverpod', 'GoRouter', 'State management', 'Tradeoffs'],
              ),
              _SkillBlock(
                title: 'Firebase',
                items: ['Auth', 'Firestore', 'Storage', 'Rules', 'Cost-aware modeling'],
              ),
              _SkillBlock(
                title: 'Backend + Tooling',
                items: ['SQL / MySQL', 'C# / .NET', 'ASP.NET MVC', 'Git', 'CI-ready structure'],
              ),
            ];

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: List.generate(blocks.length, (i) {
                final width = (w - gap * (cols - 1)) / cols;
                return SizedBox(width: width, child: _SkillCard(block: blocks[i]));
              }),
            );
          },
        ),
      ],
    );
  }
}

class _SkillBlock {
  const _SkillBlock({required this.title, required this.items});
  final String title;
  final List<String> items;
}

class _SkillCard extends StatelessWidget {
  const _SkillCard({required this.block});

  final _SkillBlock block;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(block.title, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: block.items.map((e) => _Chip(label: e)).toList(),
          ),
        ],
      ),
    );
  }
}

class _ExperienceTimeline extends StatelessWidget {
  const _ExperienceTimeline();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    const items = <_TimelineItem>[
      _TimelineItem(
        when: 'Now',
        title: 'Flutter Engineer • Products + Freelance',
        detail: 'Building scalable Flutter apps/web experiences. (Dates: To fill in)',
      ),
      _TimelineItem(
        when: 'Earlier',
        title: 'Personal Products + Contracts',
        detail: 'End-to-end delivery across multiple projects. (Dates: To fill in)',
      ),
      _TimelineItem(
        when: 'Earlier',
        title: 'Learning + Upskilling',
        detail: 'Courses, bootcamps, and continuous improvement. (Details: To fill in)',
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Experience Timeline', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 14),
          Column(
            children: List.generate(items.length, (i) {
              final isLast = i == items.length - 1;
              return _TimelineRow(item: items[i], isLast: isLast);
            }),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem {
  const _TimelineItem({
    required this.when,
    required this.title,
    required this.detail,
  });

  final String when;
  final String title;
  final String detail;
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.item, required this.isLast});

  final _TimelineItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 64,
          child: Text(
            item.when,
            style: t.bodySmall?.copyWith(color: cs.onSurfaceVariant, fontWeight: FontWeight.w800),
          ),
        ),
        Column(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: cs.primary.withValues(alpha: 0.9),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 14,
                    color: cs.primary.withValues(alpha: 0.18),
                  ),
                ],
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 52,
                margin: const EdgeInsets.symmetric(vertical: 6),
                decoration: BoxDecoration(
                  color: cs.outlineVariant.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.title, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(item.detail, style: t.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ServicesSection extends StatelessWidget {
  const _ServicesSection();

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    const services = [
      _ServiceCardModel(title: 'MVP Build', detail: 'From idea to investor-ready MVP with clean structure. (To fill in)'),
      _ServiceCardModel(title: 'Flutter App Build', detail: 'Web + mobile delivery with responsive UI and polish. (To fill in)'),
      _ServiceCardModel(title: 'Firebase Architecture', detail: 'Auth, Firestore modeling, rules, and scaling tradeoffs. (To fill in)'),
      _ServiceCardModel(title: 'Refactor / Rescue', detail: 'Stabilise, speed up, and unblock complex Flutter codebases. (To fill in)'),
      _ServiceCardModel(title: 'Ongoing Support', detail: 'Iterate, maintain, ship improvements without chaos. (To fill in)'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Services', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, c) {
            final w = c.maxWidth;
            final cols = w >= 980 ? 3 : (w >= 640 ? 2 : 1);
            final gap = 14.0;

            return Wrap(
              spacing: gap,
              runSpacing: gap,
              children: List.generate(services.length, (i) {
                final width = (w - gap * (cols - 1)) / cols;
                return SizedBox(width: width, child: _ServiceCard(model: services[i]));
              }),
            );
          },
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cs.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('How I work', style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              const Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _StepPill(step: '1', label: 'Discovery'),
                  _StepPill(step: '2', label: 'Build'),
                  _StepPill(step: '3', label: 'Review'),
                  _StepPill(step: '4', label: 'Launch / Support'),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServiceCardModel {
  const _ServiceCardModel({required this.title, required this.detail});
  final String title;
  final String detail;
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.model});

  final _ServiceCardModel model;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(model.title, style: t.titleMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(model.detail, style: t.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _StepPill extends StatelessWidget {
  const _StepPill({required this.step, required this.label});

  final String step;
  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: cs.onSurface.withValues(alpha: 0.03),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: cs.primary.withValues(alpha: 0.55)),
              color: cs.primary.withValues(alpha: 0.08),
            ),
            child: Center(
              child: Text(
                step,
                style: t.bodySmall?.copyWith(fontWeight: FontWeight.w900, color: cs.primary.withValues(alpha: 0.9)),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(label, style: t.bodyMedium?.copyWith(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class _Testimonials extends StatelessWidget {
  const _Testimonials();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Testimonials', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text('Available on request.', style: t.bodyLarge?.copyWith(color: cs.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _ContactCta extends StatelessWidget {
  const _ContactCta();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;
    final isMobile = ResponsiveBreakpoints.isMobile(context);

    return Container(
      padding: EdgeInsets.all(isMobile ? 16 : 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: cs.primary.withValues(alpha: 0.45)),
        color: cs.primary.withValues(alpha: 0.08),
        boxShadow: [
          BoxShadow(
            blurRadius: 34,
            offset: const Offset(0, 18),
            color: cs.primary.withValues(alpha: 0.14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Let’s build something sharp.', style: t.headlineMedium?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text(
            'Remote roles, freelance builds, or quick architecture help — message me with your goal and timeline.',
            style: t.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 840;

              final form = Column(
                children: const [
                  TextField(decoration: InputDecoration(labelText: 'Name (To fill in)')),
                  SizedBox(height: 12),
                  TextField(decoration: InputDecoration(labelText: 'Email (To fill in)')),
                  SizedBox(height: 12),
                  TextField(
                    maxLines: 5,
                    decoration: InputDecoration(labelText: 'What do you need built? (To fill in)'),
                  ),
                ],
              );

              final actions = Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PrimaryButton(
                    label: 'Request a quote',
                    icon: Icons.send_rounded,
                    isFullWidth: true,
                    onPressed: null,
                  ),
                  const SizedBox(height: 10),
                  _SecondaryWideButton(
                    label: 'Email me (To fill in)',
                    icon: Icons.mail_outline_rounded,
                    onPressed: null,
                  ),
                ],
              );

              if (!wide) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    form,
                    const SizedBox(height: 14),
                    actions,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: form),
                  const SizedBox(width: 14),
                  SizedBox(width: 280, child: actions),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SecondaryWideButton extends StatelessWidget {
  const _SecondaryWideButton({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SizedBox(
      height: 46,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: cs.onSurface,
          side: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.65)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 18, color: onPressed == null ? cs.onSurfaceVariant : cs.onSurface),
            const SizedBox(width: 10),
            Text(label),
          ],
        ),
      ),
    );
  }
}

class _TextLink extends StatelessWidget {
  const _TextLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: t.bodyMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: cs.primary.withValues(alpha: 0.95),
              ),
            ),
            const SizedBox(width: 6),
            Icon(Icons.arrow_forward_rounded, size: 18, color: cs.primary.withValues(alpha: 0.9)),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: cs.onSurface.withValues(alpha: 0.03),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.45)),
      ),
      child: Text(
        label,
        style: t.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: cs.onSurfaceVariant),
      ),
    );
  }
}