import 'package:flutter/material.dart';

import 'models/portfolio_content.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/how_i_work_section.dart';
import 'sections/nav_bar.dart';
import 'sections/skills_section.dart';
import 'sections/stats_strip.dart';
import 'sections/testimonials_section.dart';
import 'sections/work_section.dart';
import 'widgets/section.dart';

/// Single-page portfolio: sticky [NavBar] above a scrolling column of sections.
class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.content});

  final PortfolioContent content;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Map<String, GlobalKey> sectionKeys = {
    for (final id in const [
      'hero',
      'work',
      'experience',
      'skills',
      'about',
      'testimonials',
      'contact',
    ])
      id: GlobalKey(debugLabel: id),
  };

  void scrollToSection(String id) {
    final ctx = sectionKeys[id]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.content;
    return Scaffold(
      endDrawer: NavDrawer(
        resumeUrl: c.profile.resumeUrl,
        onNavigate: scrollToSection,
      ),
      body: Column(
        children: [
          NavBar(
            name: c.profile.name,
            resumeUrl: c.profile.resumeUrl,
            onNavigate: scrollToSection,
          ),
          Expanded(
            child: SingleChildScrollView(
              key: const ValueKey('home-scroll'),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  KeyedSubtree(
                    key: sectionKeys['hero'],
                    child: HeroSection(
                      profile: c.profile,
                      onContact: () => scrollToSection('contact'),
                    ),
                  ),
                  StatsStrip(stats: c.stats),
                  Section(
                    key: sectionKeys['work'],
                    id: 'work',
                    eyebrow: 'Portfolio',
                    title: 'Selected work',
                    child: WorkSection(projects: c.projects, moreWork: c.moreWork),
                  ),
                  Section(
                    key: sectionKeys['experience'],
                    id: 'experience',
                    eyebrow: 'Career',
                    title: 'Experience',
                    child: ExperienceSection(
                      experience: c.experience,
                      earlyCareer: c.earlyCareer,
                      education: c.education,
                    ),
                  ),
                  Section(
                    key: sectionKeys['skills'],
                    id: 'skills',
                    eyebrow: 'Toolbox',
                    title: 'Skills',
                    child: SkillsSection(skills: c.skills),
                  ),
                  Section(
                    key: sectionKeys['about'],
                    id: 'about',
                    eyebrow: 'About',
                    title: 'How I work',
                    child: HowIWorkSection(principles: c.howIWork),
                  ),
                  Section(
                    key: sectionKeys['testimonials'],
                    id: 'testimonials',
                    eyebrow: 'Testimonials',
                    title: 'What clients say',
                    child: TestimonialsSection(testimonials: c.testimonials),
                  ),
                  Section(
                    key: sectionKeys['contact'],
                    id: 'contact',
                    eyebrow: 'Contact',
                    title: "Let's work together",
                    child: ContactSection(profile: c.profile),
                  ),
                  Footer(name: c.profile.name),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
