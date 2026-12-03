import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'landing_theme.dart';
import 'landing_widgets.dart';

class EngineeringCard extends StatelessWidget {
  const EngineeringCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: LandingColors.surface.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF43528B).withValues(alpha: 0.12),
            blurRadius: 50,
            offset: const Offset(0, 24),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: LandingColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.terminal_rounded,
                  color: LandingColors.accent,
                  size: 21,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ENGINEERING PROFILE',
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFDCE4EF),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.15,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Igbana Israel',
                      style: GoogleFonts.montserrat(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF64E6A7),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          Divider(color: Colors.white.withValues(alpha: 0.09), height: 1),
          const SizedBox(height: 24),
          Text(
            'FOCUS AREAS',
            style: GoogleFonts.poppins(
              color: LandingColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 16),
          const LandingCapabilityRow(
            icon: Icons.devices_rounded,
            title: 'Cross-platform applications',
            detail: 'Flutter · Dart · responsive interfaces',
          ),
          const SizedBox(height: 18),
          const LandingCapabilityRow(
            icon: Icons.storage_rounded,
            title: 'Backend & integrations',
            detail: 'Python · APIs · MVP development',
          ),
          const SizedBox(height: 18),
          const LandingCapabilityRow(
            icon: Icons.auto_awesome_outlined,
            title: 'Thoughtful product details',
            detail: 'Clear flows · accessible UI · polish',
          ),
          const SizedBox(height: 24),
          const Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              LandingSkillChip(label: 'Flutter'),
              LandingSkillChip(label: 'Python'),
              LandingSkillChip(label: 'Product-minded'),
            ],
          ),
        ],
      ),
    );
  }
}
