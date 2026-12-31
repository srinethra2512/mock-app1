import 'package:flutter/material.dart';

import '../models/culture_category.dart';
import '../models/cultural_topic.dart';
import '../models/cultural_fact.dart';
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
        'Discover the story behind India\'s most iconic monument � a masterpiece of Mughal architecture and a UNESCO World Heritage Site in Agra.',
    imageUrl:
        'https://images.unsplash.com/photo-1564507592333-c60657eea523?auto=format&fit=crop&w=1200&q=80',
    categoryLabel: 'Featured Monument',
  );

  static const CulturalTopic tajMahalTopic = CulturalTopic(
    id: 'taj-mahal',
    title: 'Taj Mahal',
    location: 'Agra, Uttar Pradesh',
    description: 'A masterpiece of Mughal architecture and a UNESCO World Heritage Site.',
    introduction:
        'The Taj Mahal is one of the most famous monuments in the world. Built on the banks of the Yamuna River in Agra, it is admired for its white marble beauty, symmetry, and the deep love story behind its creation.',
    history:
        'The Taj Mahal was commissioned in 1632 by Mughal Emperor Shah Jahan in memory of his wife Mumtaz Mahal. Construction involved thousands of artisans and craftsmen, and the main mausoleum was completed around 1648, with surrounding structures finished later. Over time, it became a global symbol of India\'s rich history and architectural excellence.',
    importantPoints: [
      'Built by Mughal Emperor Shah Jahan in memory of Mumtaz Mahal.',
      'Located in Agra, Uttar Pradesh, on the banks of the Yamuna River.',
      'Made of white marble with intricate carvings and inlay work.',
      'Recognized as a UNESCO World Heritage Site.',
      'A symbol of love, art, and Mughal architecture.',
    ],
    categoryId: 'architecture',
    categoryLabel: 'Architecture',
    imageUrl: 'https://images.unsplash.com/photo-1564507592333-c60657eea523?auto=format&fit=crop&w=1200&q=80',
    tag: 'UNESCO Site',
    keywords: ['taj mahal', 'agra', 'mughal', 'monument', 'marble', 'unesco', 'architecture'],
  );

  static const List<CulturalTopic> exploreTopics = [
    CulturalTopic(
      id: 'diwali',
      title: 'Diwali',
      location: 'Celebrated across India',
      description: 'The festival of lights symbolizing hope, joy, and the victory of good over evil.',
      introduction:
          'Diwali, also known as Deepavali, is one of India\'s most loved festivals. Homes are decorated with lamps, rangoli, and lights to celebrate joy, new beginnings, and togetherness.',
      history:
          'Diwali has roots in ancient Indian traditions and is associated with different legends across regions. A widely known story connects it to the return of Lord Rama to Ayodhya after defeating Ravana, when people lit lamps to welcome him home.',
      importantPoints: [
        'Known as the Festival of Lights.',
        'Celebrated with diyas, rangoli, sweets, and family gatherings.',
        'Symbolizes the victory of light over darkness and good over evil.',
        'Observed by many communities across India with regional traditions.',
      ],
      categoryId: 'festivals',
      categoryLabel: 'Festivals',
      imageUrl: 'https://images.unsplash.com/photo-1605292356183-a77d0a9c9d1d?auto=format&fit=crop&w=1200&q=80',
      tag: 'Festival of Lights',
      keywords: ['diwali', 'deepavali', 'lamps', 'lights', 'festival', 'rangoli', 'sweets'],
    ),
    CulturalTopic(
      id: 'pongal',
      title: 'Pongal',
      location: 'Tamil Nadu',
      description: 'A harvest festival thanking the Sun, nature, and farmers for abundance and prosperity.',
      introduction:
          'Pongal is a joyful harvest festival celebrated mainly in Tamil Nadu. It marks gratitude to the Sun God, nature, and farm animals for a good harvest and the blessings of life.',
      history:
          'Pongal has ancient roots in Tamil culture and is linked to the Sangam period. The festival is celebrated during the Tamil month of Thai and reflects agrarian traditions, where families cook the special dish Pongal as an offering of thanks.',
      importantPoints: [
        'Celebrated over four days: Bhogi, Thai Pongal, Mattu Pongal, and Kaanum Pongal.',
        'Named after the traditional dish Pongal, made with newly harvested rice and milk.',
        'Homes are decorated with kolam to welcome prosperity.',
        'Highlights Tamil culture, farming traditions, and respect for nature.',
      ],
      categoryId: 'festivals',
      categoryLabel: 'Festivals',
      imageUrl: 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1200&q=80',
      tag: 'Harvest Festival',
      keywords: ['pongal', 'harvest', 'tamil nadu', 'thai', 'farmers', 'kolam', 'sun'],
    ),    CulturalTopic(
      id: 'holi',
      title: 'Holi',
      location: 'North India & beyond',
      description: 'A vibrant festival of colors that welcomes spring and celebrates togetherness.',
      introduction:
          'Holi is a joyful festival where people play with colors, share sweets, and celebrate the arrival of spring. It brings communities together in a spirit of fun and forgiveness.',
      history:
          'Holi is linked to legends such as the story of Prahlada and Holika, which represents the triumph of devotion and good over evil. Over centuries, it has grown into a popular spring celebration across India.',
      importantPoints: [
        'Celebrated with colors, music, and festive foods.',
        'Marks the arrival of spring and the end of winter.',
        'Associated with the legend of Holika and Prahlada.',
        'Encourages unity, joy, and friendship.',
      ],
      categoryId: 'festivals',
      categoryLabel: 'Festivals',
      imageUrl: 'https://images.unsplash.com/photo-1596461404969-9ae70f2830c1?auto=format&fit=crop&w=1200&q=80',
      tag: 'Colors',
      keywords: ['holi', 'colors', 'spring', 'gulal', 'festival', 'celebration'],
    ),
    CulturalTopic(
      id: 'madhubani',
      title: 'Madhubani Art',
      location: 'Bihar',
      description: 'A folk art style known for intricate patterns, nature motifs, and bright natural colors.',
      introduction:
          'Madhubani art is a traditional folk painting style from the Mithila region of Bihar. It is famous for its detailed patterns, bold outlines, and vibrant depictions of nature, gods, and daily life.',
      history:
          'Madhubani painting is believed to have ancient roots and was traditionally created on walls and floors during festivals and special occasions. Over time, artists began painting on paper and cloth, helping the art form gain national and global recognition.',
      importantPoints: [
        'Originated in the Mithila region of Bihar.',
        'Uses geometric patterns, nature themes, and mythological stories.',
        'Traditionally made with natural colors and tools.',
        'Now practiced on paper, fabric, and canvas for wider reach.',
      ],
      categoryId: 'art',
      categoryLabel: 'Art',
      imageUrl: 'https://images.unsplash.com/photo-1582555172866-f73bb12a2ab3?auto=format&fit=crop&w=1200&q=80',
      tag: 'Folk Art',
      keywords: ['madhubani', 'mithila', 'bihar', 'folk art', 'painting', 'patterns'],
    ),
    CulturalTopic(
      id: 'tanjore-painting',
      title: 'Tanjore Painting',
      location: 'Thanjavur, Tamil Nadu',
      description: 'A classical South Indian painting style famous for rich colors and gold foil work.',
      introduction:
          'Tanjore painting, also called Thanjavur painting, is a traditional South Indian art form known for rich colors, devotional themes, and distinctive gold foil that gives the artwork a radiant glow.',
      history:
          'Tanjore painting flourished under the Nayak and Maratha rulers of Thanjavur from the 16th to 19th centuries. Artists often depicted Hindu gods and goddesses on wooden panels, making it a treasured heritage of Tamil Nadu.',
      importantPoints: [
        'Originated in Thanjavur (Tanjore), Tamil Nadu.',
        'Known for gold foil, bright colors, and gem-like decorations.',
        'Common subjects include Hindu deities and religious stories.',
        'Traditionally painted on wooden boards with rich detailing.',
      ],
      categoryId: 'art',
      categoryLabel: 'Art',
      imageUrl: 'https://images.unsplash.com/photo-1578301978693-85fa9c0320b9?auto=format&fit=crop&w=1200&q=80',
      tag: 'Classical Art',
      keywords: ['tanjore', 'thanjavur', 'painting', 'gold foil', 'tamil nadu', 'classical art'],
    ),    CulturalTopic(
      id: 'bharatanatyam',
      title: 'Bharatanatyam',
      location: 'Tamil Nadu',
      description: 'One of India\'s oldest classical dance forms, rich in expression, rhythm, and storytelling.',
      introduction:
          'Bharatanatyam is a classical dance form from Tamil Nadu known for its graceful movements, expressive gestures, and strong rhythm. It often tells stories from Indian mythology and devotion.',
      history:
          'Bharatanatyam has ancient origins in temple traditions of South India. It was preserved and performed by temple dancers for centuries and later revived and brought to the modern stage as a respected classical art form.',
      importantPoints: [
        'Classical dance form originating in Tamil Nadu.',
        'Combines expressions (abhinaya), rhythm (tala), and melody (raga).',
        'Often portrays stories from Hindu epics and mythology.',
        'Recognized for its geometric postures and detailed hand gestures.',
      ],
      categoryId: 'dance',
      categoryLabel: 'Dance',
      imageUrl: 'https://images.unsplash.com/photo-1535525153412-5a42439a210d?auto=format&fit=crop&w=1200&q=80',
      tag: 'Classical Dance',
      keywords: ['bharatanatyam', 'dance', 'tamil nadu', 'classical', 'mudras', 'temple'],
    ),
    CulturalTopic(
      id: 'sitar',
      title: 'Sitar & Classical Music',
      location: 'Across India',
      description: 'Discover the soulful sounds of Indian classical music and instruments like the sitar and tabla.',
      introduction:
          'Indian classical music is known for its depth, improvisation, and emotional power. The sitar is one of its most iconic instruments, creating rich melodies that have captivated listeners for generations.',
      history:
          'Indian classical music developed over many centuries through traditions like Hindustani and Carnatic music. The sitar evolved into a prominent instrument in North India and gained worldwide recognition through legendary musicians.',
      importantPoints: [
        'Includes two major traditions: Hindustani and Carnatic.',
        'The sitar is a plucked string instrument popular in Hindustani music.',
        'Performances often use raga (melodic framework) and tala (rhythm cycle).',
        'Indian classical music has influenced global music and culture.',
      ],
      categoryId: 'music',
      categoryLabel: 'Music',
      imageUrl: 'https://images.unsplash.com/photo-1511379938547-c1f69419868d?auto=format&fit=crop&w=1200&q=80',
      tag: 'Classical',
      keywords: ['sitar', 'music', 'hindustani', 'carnatic', 'raga', 'tabla', 'classical'],
    ),
    CulturalTopic(
      id: 'biryani',
      title: 'Biryani',
      location: 'Many regional styles',
      description: 'A beloved dish with regional variations, aromatic spices, and a story in every bite.',
      introduction:
          'Biryani is a fragrant rice dish loved across India. Made with spices, rice, and vegetables or meat, it reflects how local ingredients and traditions shape Indian food culture.',
      history:
          'Biryani is believed to have been influenced by Persian cuisine and developed in royal kitchens of the Indian subcontinent. Over time, different regions created their own styles, such as Hyderabadi, Lucknowi, and Kolkata biryani.',
      importantPoints: [
        'A popular rice dish with many regional variations.',
        'Known for aromatic spices like saffron, cardamom, and cloves.',
        'Reflects the blend of cultures in Indian culinary history.',
        'Hyderabadi and Lucknowi biryani are among famous styles.',
      ],
      categoryId: 'food',
      categoryLabel: 'Food',
      imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?auto=format&fit=crop&w=1200&q=80',
      tag: 'Regional Cuisine',
      keywords: ['biryani', 'food', 'rice', 'spices', 'hyderabadi', 'cuisine'],
    ),
    CulturalTopic(
      id: 'hampi',
      title: 'Hampi',
      location: 'Karnataka',
      description: 'A UNESCO World Heritage Site with stunning ruins that tell the story of the Vijayanagara Empire.',
      introduction:
          'Hampi is a historic site in Karnataka filled with temples, stone chariots, and ancient ruins. It offers a glimpse into the grandeur of one of South India\'s greatest empires.',
      history:
          'Hampi was the capital of the Vijayanagara Empire in the 14th to 16th centuries. It became a prosperous center of trade, art, and religion before being conquered in 1565, leaving behind remarkable ruins that still inspire visitors today.',
      importantPoints: [
        'Located in Karnataka and recognized as a UNESCO World Heritage Site.',
        'Once the capital of the Vijayanagara Empire.',
        'Famous for the Virupaksha Temple and stone chariot.',
        'Shows the rich architectural and cultural history of South India.',
      ],
      categoryId: 'architecture',
      categoryLabel: 'Architecture',
      imageUrl: 'https://images.unsplash.com/photo-1600100397608-f010c8b8c5d3?auto=format&fit=crop&w=1200&q=80',
      tag: 'Heritage Site',
      keywords: ['hampi', 'karnataka', 'vijayanagara', 'ruins', 'heritage', 'temple', 'architecture'],
    ),
    CulturalTopic(
      id: 'namaste',
      title: 'Namaste & Greetings',
      location: 'Across India',
      description: 'A simple gesture of respect that reflects warmth, humility, and India\'s welcoming culture.',
      introduction:
          'Namaste is a traditional Indian greeting made by joining the palms together. It is a simple but meaningful way to show respect, kindness, and connection to others.',
      history:
          'The practice of Namaste comes from ancient Indian customs and is rooted in the idea of honoring the divine or goodness in another person. It is widely used in daily life, prayer, yoga, and cultural ceremonies.',
      importantPoints: [
        'A respectful greeting used across India.',
        'Often accompanied by the words �Namaste� or �Namaskar�.',
        'Represents humility, respect, and positivity.',
        'Common in homes, schools, temples, and cultural events.',
      ],
      categoryId: 'traditions',
      categoryLabel: 'Traditions',
      imageUrl: 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1200&q=80',
      tag: 'Everyday Culture',
      keywords: ['namaste', 'greeting', 'tradition', 'respect', 'culture', 'customs'],
    ),
  ];

  static const List<CulturalFact> didYouKnowFacts = [
    CulturalFact(
      fact: 'India is home to 40+ UNESCO World Heritage Sites, from the Taj Mahal to Hampi.',
      category: 'Heritage',
      colorValue: 0xFFD97745,
    ),
    CulturalFact(
      fact: 'Pongal is a four-day harvest festival in Tamil Nadu that thanks the Sun, nature, and farmers.',
      category: 'Festivals',
      colorValue: 0xFFE0A63A,
    ),
    CulturalFact(
      fact: 'Bharatanatyam is one of the oldest classical dance forms, with roots in Tamil Nadu temple traditions.',
      category: 'Dance',
      colorValue: 0xFFD96C80,
    ),
    CulturalFact(
      fact: 'Tanjore paintings are famous for real gold foil work and rich, glowing colors.',
      category: 'Art',
      colorValue: 0xFF7A8B4A,
    ),
    CulturalFact(
      fact: 'India has 22 officially recognized languages and hundreds of regional dialects.',
      category: 'Culture',
      colorValue: 0xFF5C7FA6,
    ),
  ];

  static const String appTagline = 'Discover the soul of India, one story at a time.';
  static const String welcomeMessage =
      'Notelya helps students explore India\'s rich culture and heritage through stories, traditions, and timeless wonders.';
}