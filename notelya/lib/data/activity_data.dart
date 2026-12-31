import '../models/activity_models.dart';

class TopicQuiz {
  final String id;
  final String title;
  final String categoryLabel;
  final List<QuizQuestion> questions;

  const TopicQuiz({
    required this.id,
    required this.title,
    required this.categoryLabel,
    required this.questions,
  });
}

class ActivityData {
  static const List<TopicQuiz> topicQuizzes = [
    TopicQuiz(id: 'festivals', title: 'Festivals Quiz', categoryLabel: 'Festivals', questions: [
      QuizQuestion(question: 'Which festival is known as the Festival of Lights?', options: ['Holi', 'Diwali', 'Pongal', 'Onam'], correctIndex: 1, explanation: 'Diwali is called the Festival of Lights.'),
      QuizQuestion(question: 'Pongal is mainly celebrated in which state?', options: ['Kerala', 'Tamil Nadu', 'Punjab', 'Gujarat'], correctIndex: 1, explanation: 'Pongal is a major harvest festival of Tamil Nadu.'),
      QuizQuestion(question: 'Holi is popularly known as the festival of what?', options: ['Lights', 'Colors', 'Harvest', 'Kites'], correctIndex: 1, explanation: 'Holi is celebrated with colors and joy.'),
      QuizQuestion(question: 'How many days is Pongal celebrated?', options: ['2 days', '3 days', '4 days', '7 days'], correctIndex: 2, explanation: 'Pongal is celebrated over four days.'),
      QuizQuestion(question: 'Which item is commonly lit during Diwali?', options: ['Diyas', 'Candles only', 'Lantern kites', 'Bonfires only'], correctIndex: 0, explanation: 'People light diyas (oil lamps) during Diwali.'),
    ]),
    TopicQuiz(id: 'art', title: 'Art Quiz', categoryLabel: 'Art', questions: [
      QuizQuestion(question: 'Tanjore painting originated in which place?', options: ['Jaipur', 'Thanjavur', 'Kolkata', 'Mumbai'], correctIndex: 1, explanation: 'Tanjore painting originated in Thanjavur, Tamil Nadu.'),
      QuizQuestion(question: 'Tanjore paintings are famous for what?', options: ['Gold foil work', 'Chalk art', 'Ice sculpture', 'Glass blowing'], correctIndex: 0, explanation: 'Tanjore paintings are known for rich colors and gold foil.'),
      QuizQuestion(question: 'Madhubani art comes from which region?', options: ['Mithila, Bihar', 'Kutch, Gujarat', 'Mysuru, Karnataka', 'Kochi, Kerala'], correctIndex: 0, explanation: 'Madhubani art originated in the Mithila region of Bihar.'),
      QuizQuestion(question: 'Which theme is common in Tanjore paintings?', options: ['Space travel', 'Hindu deities', 'Modern cars', 'Sports'], correctIndex: 1, explanation: 'Tanjore paintings often depict Hindu gods and goddesses.'),
      QuizQuestion(question: 'Madhubani art is known for its?', options: ['Intricate patterns', 'Plain white canvases', 'Only black photos', 'Metal casting'], correctIndex: 0, explanation: 'Madhubani art uses detailed patterns and bright colors.'),
    ]),
    TopicQuiz(id: 'dance', title: 'Dance Quiz', categoryLabel: 'Dance', questions: [
      QuizQuestion(question: 'Bharatanatyam originated in which state?', options: ['Tamil Nadu', 'Assam', 'Punjab', 'Rajasthan'], correctIndex: 0, explanation: 'Bharatanatyam originated in Tamil Nadu.'),
      QuizQuestion(question: 'Bharatanatyam is a form of what?', options: ['Folk painting', 'Classical dance', 'Classical music', 'Martial art'], correctIndex: 1, explanation: 'Bharatanatyam is one of India\'s classical dance forms.'),
      QuizQuestion(question: 'Which dance is known for energetic moves from Punjab?', options: ['Kathak', 'Bhangra', 'Odissi', 'Mohiniyattam'], correctIndex: 1, explanation: 'Bhangra is a lively folk dance from Punjab.'),
      QuizQuestion(question: 'Kathak is traditionally associated with what?', options: ['Storytelling', 'Pottery', 'Cooking', 'Weaving'], correctIndex: 0, explanation: 'Kathak is known for expressive storytelling through dance.'),
      QuizQuestion(question: 'Classical dances often use hand gestures called?', options: ['Mudras', 'Ragas', 'Talas', 'Kolams'], correctIndex: 0, explanation: 'Mudras are symbolic hand gestures used in classical dance.'),
    ]),
    TopicQuiz(id: 'music', title: 'Music Quiz', categoryLabel: 'Music', questions: [
      QuizQuestion(question: 'Which are the two major Indian classical music traditions?', options: ['Hindustani and Carnatic', 'Jazz and Blues', 'Folk and Pop', 'Western and Eastern'], correctIndex: 0, explanation: 'India has Hindustani (North) and Carnatic (South) classical traditions.'),
      QuizQuestion(question: 'The sitar is a type of what?', options: ['Drum', 'String instrument', 'Flute', 'Bell'], correctIndex: 1, explanation: 'The sitar is a plucked string instrument.'),
      QuizQuestion(question: 'Tabla is mainly used for what?', options: ['Melody', 'Rhythm', 'Painting', 'Dance steps'], correctIndex: 1, explanation: 'Tabla is a percussion instrument used for rhythm.'),
      QuizQuestion(question: 'A raga is best described as a?', options: ['Melodic framework', 'Dance costume', 'Festival dish', 'Temple'], correctIndex: 0, explanation: 'A raga is a melodic framework in Indian classical music.'),
      QuizQuestion(question: 'Carnatic music is mainly associated with which region?', options: ['North India', 'South India', 'East India only', 'West India only'], correctIndex: 1, explanation: 'Carnatic music is primarily associated with South India.'),
    ]),
    TopicQuiz(id: 'food', title: 'Food Quiz', categoryLabel: 'Food', questions: [
      QuizQuestion(question: 'Biryani is primarily a dish made with what?', options: ['Rice and spices', 'Bread only', 'Soup only', 'Noodles'], correctIndex: 0, explanation: 'Biryani is a fragrant rice dish cooked with spices.'),
      QuizQuestion(question: 'Which city is famous for Hyderabadi biryani?', options: ['Hyderabad', 'Patna', 'Shimla', 'Surat'], correctIndex: 0, explanation: 'Hyderabadi biryani is a famous style from Hyderabad.'),
      QuizQuestion(question: 'Which spice gives biryani a rich aroma and color?', options: ['Saffron', 'Salt only', 'Sugar', 'Vinegar'], correctIndex: 0, explanation: 'Saffron is often used for aroma and color.'),
      QuizQuestion(question: 'Indian food is known for being?', options: ['Regionally diverse', 'The same everywhere', 'Only sweet', 'Only spicy'], correctIndex: 0, explanation: 'Indian cuisine varies widely by region.'),
      QuizQuestion(question: 'Masala dosa is commonly associated with which region?', options: ['South India', 'North Pole', 'Central Europe', 'West America'], correctIndex: 0, explanation: 'Masala dosa is a popular South Indian dish.'),
    ]),
    TopicQuiz(id: 'architecture', title: 'Architecture Quiz', categoryLabel: 'Architecture', questions: [
      QuizQuestion(question: 'Where is the Taj Mahal located?', options: ['Delhi', 'Agra', 'Mumbai', 'Chennai'], correctIndex: 1, explanation: 'The Taj Mahal is located in Agra, Uttar Pradesh.'),
      QuizQuestion(question: 'Who built the Taj Mahal?', options: ['Akbar', 'Shah Jahan', 'Ashoka', 'Shivaji'], correctIndex: 1, explanation: 'Shah Jahan built the Taj Mahal in memory of Mumtaz Mahal.'),
      QuizQuestion(question: 'Hampi is located in which state?', options: ['Karnataka', 'Bihar', 'Kerala', 'Punjab'], correctIndex: 0, explanation: 'Hampi is in Karnataka.'),
      QuizQuestion(question: 'The Taj Mahal is made mainly of what?', options: ['White marble', 'Wood', 'Clay', 'Plastic'], correctIndex: 0, explanation: 'The Taj Mahal is famous for its white marble.'),
      QuizQuestion(question: 'Hampi was the capital of which empire?', options: ['Maurya', 'Vijayanagara', 'Mughal', 'Chola'], correctIndex: 1, explanation: 'Hampi was the capital of the Vijayanagara Empire.'),
    ]),
    TopicQuiz(id: 'traditions', title: 'Traditions Quiz', categoryLabel: 'Traditions', questions: [
      QuizQuestion(question: 'What does "Namaste" express?', options: ['Anger', 'Respect', 'Fear', 'Hurry'], correctIndex: 1, explanation: 'Namaste is a respectful greeting.'),
      QuizQuestion(question: 'How is Namaste usually performed?', options: ['Joining palms together', 'Waving a flag', 'Clapping loudly', 'Shaking feet'], correctIndex: 0, explanation: 'Namaste is done by joining palms together.'),
      QuizQuestion(question: 'Kolam/Rangoli is often made during?', options: ['Festivals', 'Exams only', 'Rainstorms', 'Eclipses only'], correctIndex: 0, explanation: 'Rangoli/kolam is commonly made during festivals and special occasions.'),
      QuizQuestion(question: 'Traditions help communities by?', options: ['Connecting people', 'Removing culture', 'Stopping celebrations', 'Ending languages'], correctIndex: 0, explanation: 'Traditions connect generations and communities.'),
      QuizQuestion(question: 'Which is an example of Indian tradition?', options: ['Namaste greeting', 'Ignoring elders', 'Forgetting festivals', 'None'], correctIndex: 0, explanation: 'Namaste is a common Indian tradition.'),
    ]),
  ];

  static const List<MatchingPair> matchingPairs = [
    MatchingPair(left: 'Pongal', right: 'Harvest festival'),
    MatchingPair(left: 'Bharatanatyam', right: 'Classical dance'),
    MatchingPair(left: 'Tanjore Painting', right: 'Gold foil art'),
    MatchingPair(left: 'Taj Mahal', right: 'Monument in Agra'),
  ];

  static const List<CulturalChecklist> checklists = [
    CulturalChecklist(id: 'festivals', title: 'Festival Explorer', categoryLabel: 'Festivals', items: [
      ChecklistItem(id: 'f1', title: 'Read about Diwali', subtitle: 'Learn why it is called the Festival of Lights.'),
      ChecklistItem(id: 'f2', title: 'Discover Pongal traditions', subtitle: 'Find out how Tamil Nadu celebrates harvest.'),
      ChecklistItem(id: 'f3', title: 'Learn about Holi colors', subtitle: 'Understand the story behind Holi.'),
      ChecklistItem(id: 'f4', title: 'Take the Festivals quiz', subtitle: 'Test your festival knowledge.'),
    ]),
    CulturalChecklist(id: 'arts', title: 'Art & Dance Explorer', categoryLabel: 'Art & Dance', items: [
      ChecklistItem(id: 'a1', title: 'Explore Tanjore painting', subtitle: 'See what makes gold foil art special.'),
      ChecklistItem(id: 'a2', title: 'Learn about Madhubani art', subtitle: 'Discover folk art from Bihar.'),
      ChecklistItem(id: 'a3', title: 'Read about Bharatanatyam', subtitle: 'Learn a classical dance from Tamil Nadu.'),
      ChecklistItem(id: 'a4', title: 'Try a matching game', subtitle: 'Match cultural items to their meanings.'),
    ]),
    CulturalChecklist(id: 'heritage', title: 'Heritage Explorer', categoryLabel: 'Heritage', items: [
      ChecklistItem(id: 'h1', title: 'Visit the Taj Mahal topic', subtitle: 'Read history and important points.'),
      ChecklistItem(id: 'h2', title: 'Explore Hampi', subtitle: 'Learn about the Vijayanagara Empire.'),
      ChecklistItem(id: 'h3', title: 'Listen to an audio summary', subtitle: 'Use the Listen button on a topic page.'),
      ChecklistItem(id: 'h4', title: 'Save a topic to My Notebook', subtitle: 'Bookmark your favorite cultural topic.'),
    ]),
  ];

  static const List<WritingTask> writingTasks = [
    WritingTask(id: 'festival-memory', title: 'My Favorite Festival', prompt: 'Write about your favorite Indian festival. What do people do, eat, and celebrate?', hint: 'Mention the name, where it is celebrated, and why you like it.'),
    WritingTask(id: 'heritage-place', title: 'A Heritage Place I Want to Visit', prompt: 'Choose an Indian monument or heritage place and write why you want to visit it.', hint: 'Include its location, history, and what makes it special.'),
    WritingTask(id: 'art-form', title: 'An Art Form I Learned About', prompt: 'Write a short note about an Indian art, dance, or music form you discovered in Notelya.', hint: 'Explain where it comes from and one interesting fact.'),
  ];
}