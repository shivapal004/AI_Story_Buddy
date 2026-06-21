import 'package:ai_story_buddy/screens/quiz_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/story_provider.dart';
import '../providers/quiz_provider.dart';
import '../services/tts_service.dart';
import '../utils/app_colors.dart';
import '../utils/constants.dart';
import '../widgets/ai_buddy_widget.dart';
import '../widgets/read_story_button.dart';
import '../widgets/story_card.dart';

class StoryBuddyScreen extends StatefulWidget {
  const StoryBuddyScreen({super.key});

  @override
  State<StoryBuddyScreen> createState() => _StoryBuddyScreenState();
}

class _StoryBuddyScreenState extends State<StoryBuddyScreen> {
  late final TTSService _ttsService;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _ttsService = TTSService();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _ttsService.init();

      final storyProvider = context.read<StoryProvider>();

      final quizProvider = context.read<QuizProvider>();

      _ttsService.setCompletion(() {
        if (!mounted) return;

        storyProvider.setCompleted();
        quizProvider.resetQuiz();
        quizProvider.unlockQuiz();

        Future.delayed(const Duration(milliseconds: 300), () {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOut,
          );
        });
      });

      _ttsService.setError(() {
        if (!mounted) return;

        storyProvider.setError("Oops! Pip couldn't tell the story.");
      });
    });
  }

  Future<void> _readStory() async {
    final storyProvider = context.read<StoryProvider>();
    final quizProvider = context.read<QuizProvider>();

    quizProvider.resetQuiz();

    try {
      storyProvider.setPreparing();

      await Future.delayed(const Duration(milliseconds: 500));

      storyProvider.setSpeaking();

      await _ttsService.speak(storyText);
    } catch (e, stackTrace) {
      debugPrint("TTS ERROR: $e");
      debugPrintStack(stackTrace: stackTrace);
      storyProvider.setError("Oops! Something went wrong.");
    }
  }

  @override
  void dispose() {
    _ttsService.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final storyProvider = context.watch<StoryProvider>();
    final quizProvider = context.watch<QuizProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: const Text(
          "AI Story Buddy",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 16),

              AIBuddyWidget(state: storyProvider.state),

              const SizedBox(height: 24),

              const StoryCard(text: storyText),

              const SizedBox(height: 24),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _buildStatusMessage(storyProvider, quizProvider),
              ),

              const SizedBox(height: 16),

              ReadStoryButton(state: storyProvider.state, onTap: _readStory),

              const SizedBox(height: 30),

              if (quizProvider.quizAvailable)
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: storyProvider.state == StoryState.completed
                        ? Container(
                            margin: const EdgeInsets.only(top: 24),
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFD54F), Color(0xFFFFB300)],
                              ),
                              borderRadius: BorderRadius.circular(28),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 15,
                                  offset: Offset(0, 8),
                                  color: Colors.black12,
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                const Text(
                                  "🎉",
                                  style: TextStyle(fontSize: 60),
                                ),

                                const SizedBox(height: 12),

                                const Text(
                                  "Story Complete!",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                const Text(
                                  "Can you help Pip answer a question?",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(height: 20),

                                SizedBox(
                                  width: double.infinity,
                                  height: 56,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      quizProvider.hideQuizCard();

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => const QuizScreen(),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.star),
                                    label: const Text(
                                      "Start Quiz",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusMessage(
    StoryProvider provider,
    QuizProvider quizProvider,
  ) {
    switch (provider.state) {
      case StoryState.preparing:
        return const Text(
          "🎧 Preparing story...",
          key: ValueKey("preparing"),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        );

      case StoryState.speaking:
        return const Text(
          "📖 Pip is telling a story...",
          key: ValueKey("speaking"),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        );

      case StoryState.completed:
        if (quizProvider.quizAvailable) {
          return const Text(
            "🎉 Great! Let's answer a question!",
            key: ValueKey("quiz_available"),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          );
        }

        if (quizProvider.quizCompleted) {
          return const Text(
            "🏆 Awesome! You completed the quiz!",
            key: ValueKey("quiz_completed"),
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          );
        }

        return const Text(
          "⭐ Story completed!",
          key: ValueKey("story_completed"),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        );

      case StoryState.error:
        return Column(
          key: const ValueKey("error"),
          children: [
            Text(
              provider.errorMessage ?? "Something went wrong",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
          ],
        );

      case StoryState.idle:
      default:
        return const Text(
          "Tap the button to hear Pip's story!",
          key: ValueKey("idle"),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        );
    }
  }
}
