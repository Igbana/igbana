import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';
import 'landing_widgets.dart';

class LandingContact extends StatelessWidget {
  const LandingContact({super.key, required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(28, 24, 28, 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Container(
            padding: const EdgeInsets.all(36),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF18243A), Color(0xFF111827)],
              ),
              border: Border.all(color: Colors.white.withValues(alpha: 0.09)),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 640;
                final text = _ContactCopy(compact: compact);
                final button = FilledButton.icon(
                  onPressed: onContact,
                  icon: const Icon(Icons.arrow_outward_rounded, size: 17),
                  label: const Text('Say hello'),
                  style: FilledButton.styleFrom(
                    backgroundColor: LandingColors.accent,
                    foregroundColor: const Color(0xFF17120A),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 17,
                    ),
                    textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w700),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                );

                return compact
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [text, const SizedBox(height: 25), button],
                      )
                    : Row(
                        children: [
                          Expanded(child: text),
                          const SizedBox(width: 24),
                          button,
                        ],
                      );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactCopy extends StatelessWidget {
  const _ContactCopy({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LandingEyebrow(label: 'HAVE A GOOD ONE IN MIND?'),
        const SizedBox(height: 14),
        Text(
          'Let’s build something\nworth remembering.',
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontSize: compact ? 27 : 36,
            height: 1.2,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Have a project, a question, or just want to say hello?',
          style: GoogleFonts.poppins(color: LandingColors.muted, fontSize: 13),
        ),
      ],
    );
  }
}

class LandingFooter extends StatelessWidget {
  const LandingFooter({super.key, required this.onGitHub});

  final VoidCallback onGitHub;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 0, 28, 30),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Row(
            children: [
              Text(
                '© ${DateTime.now().year} Igbana Israel',
                style: GoogleFonts.poppins(
                  color: LandingColors.muted,
                  fontSize: 11,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'GitHub',
                onPressed: onGitHub,
                icon: const Icon(Icons.code_rounded, size: 19),
                color: LandingColors.muted,
              ),
              Text(
                'Made with Flutter',
                style: GoogleFonts.poppins(
                  color: LandingColors.muted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
