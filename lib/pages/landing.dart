import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'landing/landing_about.dart';
import 'landing/landing_background.dart';
import 'landing/landing_contact.dart';
import 'landing/landing_hero.dart';
import 'landing/landing_navigation.dart';
import 'landing/landing_projects.dart';
import 'landing/landing_theme.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with TickerProviderStateMixin {
  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _contactKey = GlobalKey();
  late final AnimationController _entranceAnimation;
  late final AnimationController _backgroundAnimation;

  @override
  void initState() {
    super.initState();
    _entranceAnimation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _backgroundAnimation = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _entranceAnimation.dispose();
    _backgroundAnimation.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final target = key.currentContext;
    if (target == null) return;

    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
      alignment: 0.08,
    );
  }

  void _openLink(String url) {
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication).then((
      opened,
    ) {
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open that link.')),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LandingColors.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: LandingBackground(animation: _backgroundAnimation),
          ),
          SafeArea(
            child: Column(
              children: [
                LandingNavigation(
                  onAbout: () => _scrollTo(_aboutKey),
                  onProjects: () => _scrollTo(_projectsKey),
                  onContact: () => _scrollTo(_contactKey),
                  onGitHub: () => _openLink('https://github.com/Igbana'),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        LandingHero(
                          key: _homeKey,
                          entranceAnimation: _entranceAnimation,
                          onProjects: () => _scrollTo(_projectsKey),
                          onContact: () => _openLink(
                            'mailto:igbanaaondosoo13@gmail.com?subject=Let%27s%20work%20together',
                          ),
                        ),
                        LandingAbout(key: _aboutKey),
                        LandingProjects(key: _projectsKey, onOpen: _openLink),
                        LandingContact(
                          key: _contactKey,
                          onContact: () => _openLink(
                            'mailto:igbanaaondosoo13@gmail.com?subject=Let%27s%20build%20something',
                          ),
                        ),
                        LandingFooter(
                          onGitHub: () =>
                              _openLink('https://github.com/Igbana'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
