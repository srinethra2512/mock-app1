import 'package:flutter/material.dart';

import '../models/culture_category.dart';
import '../models/cultural_topic.dart';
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

  static const List<CulturalTopic> exploreTopics = [
    CulturalTopic(
      id: 'diwali',
      title: 'Diwali',
      location: 'Celebrated across India',
      description: 'The festival of lights symbolizing hope, joy, and the victory of good over evil.',
      categoryId: 'festivals',
      categoryLabel: 'Festivals',
      imageUrl: 'https://images.unsplash.com/photo-1605292356183-a77d0a9c9d1d?auto=format&fit=crop&w=1200&q=80',
      tag: 'Festival of Lights',
    ),
    CulturalTopic(
      id: 'holi',
      title: 'Holi',
      location: 'North India & beyond',
      description: 'A vibrant festival of colors that welcomes spring and celebrates togetherness.',
      categoryId: 'festivals',
      categoryLabel: 'Festivals',
      imageUrl: 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=1200&q=80',
      tag: 'Colors',
    ),
    CulturalTopic(
      id: 'madhubani',
      title: 'Madhubani Art',
      location: 'Bihar',
      description: 'A folk art style known for intricate patterns, nature motifs, and bright natural colors.',
      categoryId: 'art',
      categoryLabel: 'Art',
      imageUrl: 'https://images.unsplash.com/photo-1582555172866-f73bb12a2ab3?auto=format&fit=crop&w=1200&q=80',
      tag: 'Folk Art',
    ),
    CulturalTopic(
      id: 'bharatanatyam',
      title: 'Bharatanatyam',
      location: 'Tamil Nadu',
      description: 'One of India\'s oldest classical dance forms, rich in expression, rhythm, and storytelling.',
      categoryId: 'dance',
      categoryLabel: 'Dance',
      imageUrl: 'https://images.unsplash.com/photo-1535525153412-5a42439a210d?auto=format&fit=crop&w=1200&q=80',
      tag: 'Classical Dance',
    ),
    CulturalTopic(
      id: 'sitar',
      title: 'Sitar & Classical Music',
      location: 'Across India',
      description: 'Discover the soulful sounds of Indian classical music and instruments like the sitar and tabla.',
      categoryId: 'music',
      categoryLabel: 'Music',
      imageUrl: 'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=1200&q=80',
      tag: 'Classical',
    ),
    CulturalTopic(
      id: 'biryani',
      title: 'Biryani',
      location: 'Many regional styles',
      description: 'A beloved dish with regional variations, aromatic spices, and a story in every bite.',
      categoryId: 'food',
      categoryLabel: 'Food',
      imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=1200&q=80',
      tag: 'Regional Cuisine',
    ),
    CulturalTopic(
      id: 'hampi',
      title: 'Hampi',
      location: 'Karnataka',
      description: 'A UNESCO World Heritage Site with stunning ruins that tell the story of the Vijayanagara Empire.',
      categoryId: 'architecture',
      categoryLabel: 'Architecture',
      imageUrl: 'https://images.unsplash.com/photo-1600100397608-f010c8b8c5d3?auto=format&fit=crop&w=1200&q=80',
      tag: 'Heritage Site',
    ),
    CulturalTopic(
      id: 'namaste',
      title: 'Namaste & Greetings',
      location: 'Across India',
      description: 'A simple gesture of respect that reflects warmth, humility, and India\'s welcoming culture.',
      categoryId: 'traditions',
      categoryLabel: 'Traditions',
      imageUrl: 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1200&q=80',
      tag: 'Everyday Culture',
    ),
  ];

  static const String appTagline = 'Discover the soul of India, one story at a time.';
  static const String welcomeMessage =
      'Notelya helps students explore India\'s rich culture and heritage through stories, traditions, and timeless wonders.';
}