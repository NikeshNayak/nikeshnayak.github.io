/// Typed, immutable view of `assets/content/portfolio.json`.
///
/// The JSON is the single source of truth for every piece of copy on the
/// site, so it can be reused unchanged by a future React/Next.js version.
/// Missing optional strings default to `''` and missing lists to `[]`.
library;

typedef Json = Map<String, dynamic>;

String _str(Json j, String key) => (j[key] as String?) ?? '';

List<String> _strings(Json j, String key) =>
    ((j[key] as List?) ?? const []).cast<String>();

List<T> _list<T>(Json j, String key, T Function(Json) fromJson) =>
    ((j[key] as List?) ?? const [])
        .map((e) => fromJson(e as Json))
        .toList(growable: false);

Json _obj(Json j, String key) => (j[key] as Json?) ?? const {};

class PortfolioContent {
  const PortfolioContent({
    required this.profile,
    this.stats = const [],
    this.projects = const [],
    this.moreWork = const [],
    this.experience = const [],
    this.earlyCareer = '',
    this.education = '',
    this.skills = const [],
    this.howIWork = const [],
    this.testimonials = const [],
  });

  factory PortfolioContent.fromJson(Json j) => PortfolioContent(
        profile: Profile.fromJson(_obj(j, 'profile')),
        stats: _list(j, 'stats', Stat.fromJson),
        projects: _list(j, 'projects', Project.fromJson),
        moreWork: _list(j, 'moreWork', MoreWork.fromJson),
        experience: _list(j, 'experience', Experience.fromJson),
        earlyCareer: _str(j, 'earlyCareer'),
        education: _str(j, 'education'),
        skills: _list(j, 'skills', SkillGroup.fromJson),
        howIWork: _list(j, 'howIWork', WorkPrinciple.fromJson),
        testimonials: _list(j, 'testimonials', Testimonial.fromJson),
      );

  final Profile profile;
  final List<Stat> stats;
  final List<Project> projects;
  final List<MoreWork> moreWork;
  final List<Experience> experience;
  final String earlyCareer;
  final String education;
  final List<SkillGroup> skills;
  final List<WorkPrinciple> howIWork;
  final List<Testimonial> testimonials;

  PortfolioContent copyWith({Profile? profile}) => PortfolioContent(
        profile: profile ?? this.profile,
        stats: stats,
        projects: projects,
        moreWork: moreWork,
        experience: experience,
        earlyCareer: earlyCareer,
        education: education,
        skills: skills,
        howIWork: howIWork,
        testimonials: testimonials,
      );
}

class Profile {
  const Profile({
    required this.name,
    required this.title,
    this.pitch = '',
    this.about = '',
    this.photoAsset = '',
    this.email = '',
    this.githubUrl = '',
    this.linkedinUrl = '',
    this.upworkUrl = '',
    this.resumeUrl = '',
    this.coreStack = const [],
    this.yearsLabel = '',
    this.availability = '',
    this.contactNote = '',
  });

  factory Profile.fromJson(Json j) => Profile(
        name: _str(j, 'name'),
        title: _str(j, 'title'),
        pitch: _str(j, 'pitch'),
        about: _str(j, 'about'),
        photoAsset: _str(j, 'photoAsset'),
        email: _str(j, 'email'),
        githubUrl: _str(j, 'githubUrl'),
        linkedinUrl: _str(j, 'linkedinUrl'),
        upworkUrl: _str(j, 'upworkUrl'),
        resumeUrl: _str(j, 'resumeUrl'),
        coreStack: _strings(j, 'coreStack'),
        yearsLabel: _str(j, 'yearsLabel'),
        availability: _str(j, 'availability'),
        contactNote: _str(j, 'contactNote'),
      );

  final String name;
  final String title;
  final String pitch;
  final String about;
  final String photoAsset;
  final String email;
  final String githubUrl;
  final String linkedinUrl;
  final String upworkUrl;
  final String resumeUrl;
  final List<String> coreStack;

  /// Shown after the title in the hero, e.g. "8+ years".
  final String yearsLabel;

  /// Contact section headline, e.g. "Open to full-time remote roles…".
  final String availability;

  /// Contact section supporting line.
  final String contactNote;

  Profile copyWith({String? resumeUrl, String? linkedinUrl}) => Profile(
        name: name,
        title: title,
        pitch: pitch,
        about: about,
        photoAsset: photoAsset,
        email: email,
        githubUrl: githubUrl,
        linkedinUrl: linkedinUrl ?? this.linkedinUrl,
        upworkUrl: upworkUrl,
        resumeUrl: resumeUrl ?? this.resumeUrl,
        coreStack: coreStack,
        yearsLabel: yearsLabel,
        availability: availability,
        contactNote: contactNote,
      );
}

class Stat {
  const Stat({required this.value, required this.label});
  factory Stat.fromJson(Json j) =>
      Stat(value: _str(j, 'value'), label: _str(j, 'label'));
  final String value;
  final String label;
}

class Project {
  const Project({
    required this.id,
    required this.name,
    this.subtitle = '',
    this.badge = '',
    this.period = '',
    this.problem = '',
    this.built = const [],
    this.result = '',
    this.tags = const [],
    this.playStoreUrl = '',
    this.appStoreUrl = '',
    this.websiteUrl = '',
    this.diagramAsset = '',
    this.diagramAlt = '',
  });

  factory Project.fromJson(Json j) => Project(
        id: _str(j, 'id'),
        name: _str(j, 'name'),
        subtitle: _str(j, 'subtitle'),
        badge: _str(j, 'badge'),
        period: _str(j, 'period'),
        problem: _str(j, 'problem'),
        built: _strings(j, 'built'),
        result: _str(j, 'result'),
        tags: _strings(j, 'tags'),
        playStoreUrl: _str(j, 'playStoreUrl'),
        appStoreUrl: _str(j, 'appStoreUrl'),
        websiteUrl: _str(j, 'websiteUrl'),
        diagramAsset: _str(j, 'diagramAsset'),
        diagramAlt: _str(j, 'diagramAlt'),
      );

  final String id;
  final String name;
  final String subtitle;

  /// '', 'Featured' or 'Current'.
  final String badge;
  final String period;
  final String problem;
  final List<String> built;
  final String result;
  final List<String> tags;
  final String playStoreUrl;
  final String appStoreUrl;
  final String websiteUrl;
  final String diagramAsset;

  /// Screen-reader description of [diagramAsset].
  final String diagramAlt;
}

class MoreWork {
  const MoreWork({required this.name, this.description = '', this.tags = const []});
  factory MoreWork.fromJson(Json j) => MoreWork(
        name: _str(j, 'name'),
        description: _str(j, 'description'),
        tags: _strings(j, 'tags'),
      );
  final String name;
  final String description;
  final List<String> tags;
}

class Experience {
  const Experience({
    required this.role,
    required this.company,
    this.period = '',
    this.location = '',
    this.summary = '',
    this.highlights = const [],
  });
  factory Experience.fromJson(Json j) => Experience(
        role: _str(j, 'role'),
        company: _str(j, 'company'),
        period: _str(j, 'period'),
        location: _str(j, 'location'),
        summary: _str(j, 'summary'),
        highlights: _strings(j, 'highlights'),
      );
  final String role;
  final String company;
  final String period;
  final String location;
  final String summary;
  final List<String> highlights;
}

class SkillGroup {
  const SkillGroup({required this.name, this.skills = const []});
  factory SkillGroup.fromJson(Json j) =>
      SkillGroup(name: _str(j, 'name'), skills: _strings(j, 'skills'));
  final String name;
  final List<String> skills;
}

class WorkPrinciple {
  const WorkPrinciple({required this.title, this.body = ''});
  factory WorkPrinciple.fromJson(Json j) =>
      WorkPrinciple(title: _str(j, 'title'), body: _str(j, 'body'));
  final String title;
  final String body;
}

class Testimonial {
  const Testimonial({
    required this.name,
    this.project = '',
    this.quote = '',
    this.pullQuote = '',
    this.photoAsset = '',
  });
  factory Testimonial.fromJson(Json j) => Testimonial(
        name: _str(j, 'name'),
        project: _str(j, 'project'),
        quote: _str(j, 'quote'),
        pullQuote: _str(j, 'pullQuote'),
        photoAsset: _str(j, 'photoAsset'),
      );
  final String name;
  final String project;
  final String quote;
  final String pullQuote;
  final String photoAsset;
}
