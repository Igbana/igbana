import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';
import 'landing_widgets.dart';

class LandingAbout extends StatelessWidget {
  const LandingAbout({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 65),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 760;
              final intro = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LandingEyebrow(label: 'A LITTLE ABOUT ME'),
                  const SizedBox(height: 18),
                  Text(
                    'Engineering with a\ncreative edge.',
                    style: GoogleFonts.montserrat(
                      color: Colors.white,
                      fontSize: 34,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -1,
                    ),
                  ),
                ],
              );
              final details = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'I love building applications that feel considered from '
                    'the first tap to the last pixel. My work spans Flutter '
                    'apps, practical Python backends, and automation — with '
                    'a soft spot for ideas that make everyday life easier.',
                    style: GoogleFonts.poppins(
                      color: LandingColors.muted,
                      fontSize: 14,
                      height: 1.9,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      LandingSkillChip(label: 'Flutter & Dart'),
                      LandingSkillChip(label: 'Python & APIs'),
                      LandingSkillChip(label: 'UI / UX'),
                      LandingSkillChip(label: 'Automation'),
                    ],
                  ),
                ],
              );

              return compact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [intro, const SizedBox(height: 24), details],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: intro),
                        const SizedBox(width: 72),
                        Expanded(child: details),
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}
