import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';
import 'landing_widgets.dart';

class LandingProjects extends StatelessWidget {
  const LandingProjects({super.key, required this.onOpen});

  final ValueChanged<String> onOpen;

  static const _projects = [
    _Project(
      name: 'Your Band Store',
      subtitle: 'A storefront for independent music.',
      description:
          'A responsive Flutter web experience for browsing and buying '
          'music stems, with a product catalog, cart, and polished shop flow.',
      language: 'Flutter',
      icon: Icons.graphic_eq_rounded,
      color: Color(0xFFFF8C69),
      repository: 'https://github.com/Igbana/bmdmusic',
      liveUrl: 'https://bmdmusic.vercel.app',
    ),
    _Project(
      name: 'QR Attendance',
      subtitle: 'Check-ins, without the clipboard.',
      description:
          'A QR-code-based attendance system designed for quick, simple '
          'check-ins at meetings.',
      language: 'Python',
      icon: Icons.qr_code_2_rounded,
      color: Color(0xFF72D7B5),
      repository: 'https://github.com/Igbana/qr-attendance',
    ),
    _Project(
      name: 'Wishlist',
      subtitle: 'Good gift ideas, shared.',
      description:
          'A Flutter wishlist concept for collecting things you would '
          'love to buy and sharing your list with friends.',
      language: 'Flutter',
      icon: Icons.card_giftcard_rounded,
      color: Color(0xFF9A8CFF),
      repository: 'https://github.com/Igbana/wishlist',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 62, 28, 82),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const LandingEyebrow(label: 'SELECTED WORK'),
              const SizedBox(height: 14),
              _buildHeading(),
              const SizedBox(height: 30),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = switch (constraints.maxWidth) {
                    >= 900 => 3,
                    >= 600 => 2,
                    _ => 1,
                  };
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _projects.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 18,
                      mainAxisExtent: 355,
                    ),
                    itemBuilder: (context, index) =>
                        _ProjectCard(project: _projects[index], onOpen: onOpen),
                  );
                },
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.center,
                child: TextButton.icon(
                  onPressed: () => onOpen('https://github.com/Igbana'),
                  icon: const Icon(Icons.open_in_new_rounded, size: 17),
                  label: const Text('More on GitHub'),
                  style: TextButton.styleFrom(
                    foregroundColor: LandingColors.accent,
                    textStyle: GoogleFonts.poppins(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 680;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                'Ideas, made real.',
                style: GoogleFonts.montserrat(
                  color: Colors.white,
                  fontSize: compact ? 32 : 40,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.5,
                ),
              ),
            ),
            if (!compact)
              Text(
                'A few things I’ve been building',
                style: GoogleFonts.poppins(
                  color: LandingColors.muted,
                  fontSize: 12,
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Project {
  const _Project({
    required this.name,
    required this.subtitle,
    required this.description,
    required this.language,
    required this.icon,
    required this.color,
    required this.repository,
    this.liveUrl,
  });

  final String name;
  final String subtitle;
  final String description;
  final String language;
  final IconData icon;
  final Color color;
  final String repository;
  final String? liveUrl;
}

class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project, required this.onOpen});

  final _Project project;
  final ValueChanged<String> onOpen;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final project = widget.project;
    final liveUrl = project.liveUrl;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hovered ? -5 : 0, 0),
        decoration: BoxDecoration(
          color: LandingColors.surface.withValues(alpha: 0.94),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: _hovered
                ? project.color.withValues(alpha: 0.48)
                : Colors.white.withValues(alpha: 0.08),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: project.color.withValues(alpha: 0.1),
                    blurRadius: 30,
                    offset: const Offset(0, 14),
                  ),
                ]
              : const [],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(21),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ProjectArtwork(project: project),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(21, 17, 21, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        project.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        project.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          color: project.color,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Text(
                          project.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            color: LandingColors.muted,
                            fontSize: 11,
                            height: 1.65,
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () => widget.onOpen(project.repository),
                            icon: const Icon(Icons.code_rounded, size: 16),
                            label: const Text('Source'),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 7,
                              ),
                              textStyle: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Spacer(),
                          if (liveUrl != null)
                            IconButton(
                              tooltip: 'Open live project',
                              onPressed: () => widget.onOpen(liveUrl),
                              icon: const Icon(
                                Icons.arrow_outward_rounded,
                                size: 17,
                              ),
                              color: project.color,
                              visualDensity: VisualDensity.compact,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProjectArtwork extends StatelessWidget {
  const _ProjectArtwork({required this.project});

  final _Project project;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            project.color.withValues(alpha: 0.26),
            project.color.withValues(alpha: 0.06),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 18,
            top: -30,
            child: Icon(
              project.icon,
              size: 160,
              color: project.color.withValues(alpha: 0.11),
            ),
          ),
          Positioned(
            left: 22,
            bottom: 18,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: project.color.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: project.color.withValues(alpha: 0.28),
                ),
              ),
              child: Icon(project.icon, color: project.color, size: 27),
            ),
          ),
          Positioned(
            right: 18,
            bottom: 20,
            child: LandingSkillChip(label: project.language),
          ),
        ],
      ),
    );
  }
}
