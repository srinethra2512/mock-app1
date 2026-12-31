import '../models/activity_models.dart';

class ActivityData {
  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'Which festival is known as the Festival of Lights?',
      options: ['Holi', 'Diwali', 'Pongal', 'Bihu'],
      correctIndex: 1,
      explanation: 'Diwali is called the Festival of Lights and is celebrated with diyas and lamps.',
    ),
    QuizQuestion(
      question: 'Bharatanatyam originated in which Indian state?',
      options: ['Kerala', 'Tamil Nadu', 'Odisha', 'Manipur'],
      correctIndex: 1,
      explanation: 'Bharatanatyam is a classical dance form that originated in Tamil Nadu.',
    ),
    QuizQuestion(
      question: 'Tanjore painting is famous for which special feature?',
      options: ['Watercolor wash', 'Gold foil work', 'Black ink only', 'Sand art'],
      correctIndex: 1,
      explanation: 'Tanjore paintings are known for rich colors and distinctive gold foil work.',
    ),
    QuizQuestion(
      question: 'Pongal is mainly celebrated to thank what?',
      options: ['The ocean', 'The Sun and nature', 'Mountains', 'Rivers only'],
      correctIndex: 1,
      explanation: 'Pongal is a harvest festival thanking the Sun God, nature, and farmers.',
    ),
  ];

  static const List<MatchingPair> matchingPairs = [
    MatchingPair(left: 'Pongal', right: 'Harvest festival'),
    MatchingPair(left: 'Bharatanatyam', right: 'Classical dance'),
    MatchingPair(left: 'Tanjore Painting', right: 'Gold foil art'),
    MatchingPair(left: 'Taj Mahal', right: 'Monument in Agra'),
  ];

  static const List<WritingTask> writingTasks = [
    WritingTask(
      id: 'festival-memory',
      title: 'My Favorite Festival',
      prompt: 'Write about your favorite Indian festival. What do people do, eat, and celebrate?',
      hint: 'Mention the name, where it is celebrated, and why you like it.',
    ),
    WritingTask(
      id: 'heritage-place',
      title: 'A Heritage Place I Want to Visit',
      prompt: 'Choose an Indian monument or heritage place and write why you want to visit it.',
      hint: 'Include its location, history, and what makes it special.',
    ),
    WritingTask(
      id: 'art-form',
      title: 'An Art Form I Learned About',
      prompt: 'Write a short note about an Indian art, dance, or music form you discovered in Notelya.',
      hint: 'Explain where it comes from and one interesting fact.',
    ),
  ];
}
