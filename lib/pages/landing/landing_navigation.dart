import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';

class LandingNavigation extends StatelessWidget {
  const LandingNavigation({
    super.key,
    required this.onAbout,
    required this.onProjects,
    required this.onContact,
    required this.onGitHub,
  });

  final VoidCallback onAbout;
  final VoidCallback onProjects;
  final VoidCallback onContact;
  final VoidCallback onGitHub;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 680;
              return Row(
                children: [
                  Text.rich(
                    TextSpan(
                      text: 'IGBANA',
                      style: GoogleFonts.bungee(
                        color: Colors.white,
                        fontSize: 20,
                        letterSpacing: 0.6,
                      ),
                      children: [
                        TextSpan(
                          text: '.',
                          style: GoogleFonts.bungee(
                            color: LandingColors.accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (compact)
                    PopupMenuButton<String>(
                      tooltip: 'Navigate',
                      color: LandingColors.surface,
                      icon: const Icon(Icons.menu_rounded, color: Colors.white),
                      onSelected: (destination) {
                        switch (destination) {
                          case 'About':
                            onAbout();
                          case 'Projects':
                            onProjects();
                          case 'Contact':
                            onContact();
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(value: 'About', child: Text('About')),
                        PopupMenuItem(
                          value: 'Projects',
                          child: Text('Projects'),
                        ),
                        PopupMenuItem(value: 'Contact', child: Text('Contact')),
                      ],
                    )
                  else ...[
                    _NavigationLink(label: 'About', onTap: onAbout),
                    _NavigationLink(label: 'Projects', onTap: onProjects),
                    _NavigationLink(label: 'Contact', onTap: onContact),
                    const SizedBox(width: 20),
                    OutlinedButton(
                      onPressed: onGitHub,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.2),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text('GitHub ↗'),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavigationLink extends StatefulWidget {
  const _NavigationLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  State<_NavigationLink> createState() => _NavigationLinkState();
}

class _NavigationLinkState extends State<_NavigationLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = _hovered ? LandingColors.accent : const Color(0xFFC1CAD8);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: TextButton(
        onPressed: widget.onTap,
        style: TextButton.styleFrom(
          foregroundColor: color,
          textStyle: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: _hovered ? FontWeight.w600 : FontWeight.w400,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
        child: Text(
          widget.label,
          style: GoogleFonts.poppins(
            color: color,
            fontSize: 13,
            fontWeight: _hovered ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
