import '../models/timeline_event.dart';

class TimelineData {
  static const List<TimelineEvent> events = [
    TimelineEvent(
      period: 'Indus Valley Civilization',
      title: 'Early Urban Culture',
      years: 'c. 3300–1300 BCE',
      description: 'One of the world\'s earliest urban civilizations, known for planned cities like Harappa and Mohenjo-daro, trade, crafts, and drainage systems.',
      iconLabel: '🏺',
    ),
    TimelineEvent(
      period: 'Vedic Period',
      title: 'Foundations of Traditions',
      years: 'c. 1500–500 BCE',
      description: 'A formative period when Vedic texts, rituals, language traditions, and early social ideas shaped Indian culture.',
      iconLabel: '📜',
    ),
    TimelineEvent(
      period: 'Maurya & Gupta Eras',
      title: 'Classical Growth',
      years: 'c. 322 BCE–550 CE',
      description: 'Major advances in art, science, literature, and governance. The Gupta period is often called a classical age of Indian culture.',
      iconLabel: '🏛️',
    ),
    TimelineEvent(
      period: 'Medieval Period',
      title: 'Regional Kingdoms & Cultural Fusion',
      years: 'c. 600–1600 CE',
      description: 'Temples, forts, Bhakti and Sufi movements, regional languages, music, and dance traditions flourished across India.',
      iconLabel: '🕌',
    ),
    TimelineEvent(
      period: 'Mughal Era',
      title: 'Art, Architecture & Synthesis',
      years: 'c. 1526–1857',
      description: 'A period of rich cultural synthesis seen in architecture (like the Taj Mahal), painting, music, cuisine, and crafts.',
      iconLabel: '👑',
    ),
    TimelineEvent(
      period: 'Freedom Movement',
      title: 'Unity in Diversity',
      years: '1857–1947',
      description: 'Cultural identity and national unity grew through literature, art, songs, and movements that led to India\'s independence.',
      iconLabel: '🕊️',
    ),
    TimelineEvent(
      period: 'Modern India',
      title: 'Living Heritage',
      years: '1947–Present',
      description: 'India continues to celebrate its diverse heritage while blending tradition with modern creativity in arts, festivals, and daily life.',
      iconLabel: '🇮🇳',
    ),
  ];
}
