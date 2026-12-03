import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'engineering_card.dart';
import 'landing_theme.dart';
import 'landing_widgets.dart';

class LandingHero extends StatelessWidget {
  const LandingHero({
    super.key,
    required this.entranceAnimation,
    required this.onProjects,
    required this.onContact,
  });

  final Animation<double> entranceAnimation;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 590),
      padding: const EdgeInsets.fromLTRB(28, 54, 28, 76),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 800;
              return FadeTransition(
                opacity: CurvedAnimation(
                  parent: entranceAnimation,
                  curve: Curves.easeOut,
                ),
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: const Offset(0, 0.08),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: entranceAnimation,
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                  child: compact
                      ? Column(
                          children: [
                            _HeroCopy(
                              compact: true,
                              onProjects: onProjects,
                              onContact: onContact,
                            ),
                            const SizedBox(height: 42),
                            const EngineeringCard(),
                          ],
                        )
                      : Row(
                          children: [
                            Expanded(
                              flex: 6,
                              child: _HeroCopy(
                                compact: false,
                                onProjects: onProjects,
                                onContact: onContact,
                              ),
                            ),
                            const SizedBox(width: 64),
                            const Expanded(flex: 5, child: EngineeringCard()),
                          ],
                        ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.compact,
    required this.onProjects,
    required this.onContact,
  });

  final bool compact;
  final VoidCallback onProjects;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final textAlign = compact ? TextAlign.center : TextAlign.left;
    final alignment = compact ? WrapAlignment.center : WrapAlignment.start;
    return Column(
      crossAxisAlignment: compact
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.055),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF64E6A7),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 9),
              Text(
                'FLUTTER ENGINEER  ·  APPLICATION DEVELOPER',
                style: GoogleFonts.poppins(
                  color: const Color(0xFFC6D0E0),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.15,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Text.rich(
          TextSpan(
            text: 'Thoughtful software.\nBuilt to make an\n',
            style: GoogleFonts.montserrat(
              color: Colors.white,
              fontSize: compact ? 38 : 54,
              height: 1.12,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.8,
            ),
            children: [
              TextSpan(
                text: 'impact.',
                style: GoogleFonts.montserrat(
                  color: LandingColors.accent,
                  fontSize: compact ? 38 : 54,
                  height: 1.12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -1.8,
                ),
              ),
            ],
          ),
          textAlign: textAlign,
        ),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'I’m Igbana Israel, a Flutter engineer and Computer Engineering '
            'graduate. I design and build dependable cross-platform apps '
            'and practical backend systems.',
            textAlign: textAlign,
            style: GoogleFonts.poppins(
              color: LandingColors.muted,
              fontSize: 15,
              height: 1.85,
            ),
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          alignment: alignment,
          spacing: 14,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onProjects,
              icon: const Icon(Icons.arrow_downward_rounded, size: 18),
              label: const Text('View selected work'),
              style: FilledButton.styleFrom(
                backgroundColor: LandingColors.accent,
                foregroundColor: const Color(0xFF17120A),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 17,
                ),
                textStyle: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onContact,
              icon: const Icon(Icons.mail_outline_rounded, size: 18),
              label: const Text('Discuss a project'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 17,
                ),
                textStyle: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 38),
        Wrap(
          alignment: alignment,
          spacing: 22,
          runSpacing: 12,
          children: const [
            LandingHeroStat(value: '53', label: 'public repositories'),
            LandingHeroStat(value: 'Flutter', label: 'mobile · web · desktop'),
            LandingHeroStat(value: 'B.Eng', label: 'computer engineering'),
          ],
        ),
      ],
    );
  }
}
