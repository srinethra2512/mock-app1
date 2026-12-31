import 'package:flutter/material.dart';

import '../models/culture_category.dart';
import '../models/featured_topic.dart';

class CultureData {
  static const List<CultureCategory> categories = [
    CultureCategory(
      id: 'festivals',
      title: 'Festivals',
      subtitle: 'Colors of celebration',
      description:
          'Discover the meaning behind Diwali, Holi, Eid, Pongal, Bihu, and many more celebrations across India.',
      icon: Icons.celebration_outlined,
      accentColor: Color(0xFFE0A63A),
      imageLabel: '??',
    ),
    CultureCategory(
      id: 'art',
      title: 'Art',
      subtitle: 'Stories on canvas',
      description:
          'Explore Madhubani, Warli, Pattachitra, and other folk and classical art forms that reflect India\'s creativity.',
      icon: Icons.palette_outlined,
      accentColor: Color(0xFF7A8B4A),
      imageLabel: '??',
    ),
    CultureCategory(
      id: 'dance',
      title: 'Dance',
      subtitle: 'Rhythms of tradition',
      description:
          'Learn about classical and folk dances like Bharatanatyam, Kathak, Odissi, Bhangra, and Garba.',
      icon: Icons.self_improvement_outlined,
      accentColor: Color(0xFFD96C80),
      imageLabel: '??',
    ),
    CultureCategory(
      id: 'music',
      title: 'Music',
      subtitle: 'Melodies of India',
      description:
          'Experience Hindustani and Carnatic traditions, folk songs, instruments, and the sounds that unite generations.',
      icon: Icons.music_note_outlined,
      accentColor: Color(0xFF5C7FA6),
      imageLabel: '??',
    ),
    CultureCategory(
      id: 'food',
      title: 'Food',
      subtitle: 'Flavors of India',
      description:
          'Journey through regional dishes, spices, and food traditions that make Indian cuisine diverse and unforgettable.',
      icon: Icons.restaurant_outlined,
      accentColor: Color(0xFFCB6B5A),
      imageLabel: '??',
    ),
    CultureCategory(
      id: 'architecture',
      title: 'Architecture',
      subtitle: 'Stories in stone',
      description:
          'Explore temples, forts, stepwells, and iconic monuments that showcase India\'s architectural brilliance.',
      icon: Icons.account_balance_outlined,
      accentColor: Color(0xFFD97745),
      imageLabel: '???',
    ),
    CultureCategory(
      id: 'traditions',
      title: 'Traditions',
      subtitle: 'Living customs',
      description:
          'Understand rituals, greetings, attire, and everyday customs that shape community life across the country.',
      icon: Icons.diversity_3_outlined,
      accentColor: Color(0xFF7A6AAE),
      imageLabel: '??',
    ),
  ];

  static const FeaturedTopic featuredTopic = FeaturedTopic(
    title: 'Taj Mahal',
    subtitle: 'A timeless symbol of love',
    description:
        'Discover the story behind India\'s most iconic monument — a masterpiece of Mughal architecture and a UNESCO World Heritage Site in Agra.',
    imageUrl:
        'https://images.unsplash.com/photo-1564507592333-c60657eea523?auto=format&fit=crop&w=1200&q=80',
    categoryLabel: 'Featured Monument',
  );

  static const String appTagline = 'Discover the soul of India, one story at a time.';
  static const String welcomeMessage =
      'Notelya helps students explore India\'s rich culture and heritage through stories, traditions, and timeless wonders.';
}