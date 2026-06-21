import 'package:ai_story_buddy/providers/quiz_provider.dart';
import 'package:ai_story_buddy/providers/story_provider.dart';
import 'package:ai_story_buddy/screens/story_buddy_screen.dart';
import 'package:ai_story_buddy/utils/constants.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/quiz_model.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => StoryProvider()),
        ChangeNotifierProvider(
          create: (_) => QuizProvider(QuizModel.fromJson(quizJson)),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Story Buddy',
      debugShowCheckedModeBanner: false,
      home: const StoryBuddyScreen(),
    );
  }
}
