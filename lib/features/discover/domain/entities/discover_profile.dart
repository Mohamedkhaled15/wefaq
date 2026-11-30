/// Bilingual demo copy used by the Wefaq prototype screens.
///
/// The Figma file ships demo members; real profiles will arrive from the
/// members API, so the UI keeps every label replaceable.
class LocalizedText {
  const LocalizedText(this.ar, this.en);

  final String ar;
  final String en;

  String resolve(bool isArabic) => isArabic ? ar : en;
}

/// A member card rendered in the Discover feed.
class DiscoverProfile {
  const DiscoverProfile({
    required this.name,
    required this.age,
    required this.profession,
    required this.city,
    required this.distanceKm,
    required this.matchPercent,
    required this.maritalStatus,
    required this.religion,
    required this.nationality,
    required this.traits,
    this.isVerified = false,
    this.isNew = false,
    this.isActiveNow = true,
    this.membership = 'Free',
  });

  final LocalizedText name;
  final int age;
  final LocalizedText profession;
  final LocalizedText city;
  final int distanceKm;
  final int matchPercent;
  final LocalizedText maritalStatus;
  final LocalizedText religion;
  final LocalizedText nationality;
  final List<LocalizedText> traits;
  final bool isVerified;
  final bool isNew;
  final bool isActiveNow;
  final String membership;
}

/// Demo feed mirroring the Figma prototype content.
const List<DiscoverProfile> demoDiscoverProfiles = [
  DiscoverProfile(
    name: LocalizedText('أحمد', 'Ahmed'),
    age: 32,
    profession: LocalizedText('مهندس معماري', 'Architect'),
    city: LocalizedText('الرياض', 'Riyadh'),
    distanceKm: 12,
    matchPercent: 92,
    maritalStatus: LocalizedText('أعزب', 'Single'),
    religion: LocalizedText('مسلم', 'Muslim'),
    nationality: LocalizedText('سعودي', 'Saudi'),
    traits: [
      LocalizedText('العائلة أولاً', 'Family first'),
      LocalizedText('زواج جاد', 'Serious marriage'),
    ],
    isVerified: true,
    isNew: true,
  ),
  DiscoverProfile(
    name: LocalizedText('عمر', 'Omar'),
    age: 34,
    profession: LocalizedText('مستشار أعمال', 'Business consultant'),
    city: LocalizedText('جدة', 'Jeddah'),
    distanceKm: 86,
    matchPercent: 88,
    maritalStatus: LocalizedText('مطلق', 'Divorced'),
    religion: LocalizedText('مسلم', 'Muslim'),
    nationality: LocalizedText('مصري', 'Egyptian'),
    traits: [LocalizedText('طموح', 'Ambitious'), LocalizedText('هادئ', 'Calm')],
    isNew: true,
  ),
  DiscoverProfile(
    name: LocalizedText('خالد', 'Khaled'),
    age: 30,
    profession: LocalizedText('طبيب أسنان', 'Dentist'),
    city: LocalizedText('الخبر', 'Khobar'),
    distanceKm: 421,
    matchPercent: 84,
    maritalStatus: LocalizedText('أعزب', 'Single'),
    religion: LocalizedText('مسلم', 'Muslim'),
    nationality: LocalizedText('إماراتي', 'Emirati'),
    traits: [
      LocalizedText('رياضي', 'Sporty'),
      LocalizedText('محب للسفر', 'Loves travel'),
    ],
    isVerified: true,
  ),
  DiscoverProfile(
    name: LocalizedText('يوسف', 'Youssef'),
    age: 36,
    profession: LocalizedText('مدير مشاريع', 'Project manager'),
    city: LocalizedText('الدوحة', 'Doha'),
    distanceKm: 168,
    matchPercent: 79,
    maritalStatus: LocalizedText('أرمل', 'Widowed'),
    religion: LocalizedText('مسلم', 'Muslim'),
    nationality: LocalizedText('قطري', 'Qatari'),
    traits: [
      LocalizedText('قريب من عائلته', 'Close to family'),
      LocalizedText('متوازن', 'Balanced'),
    ],
  ),
];
