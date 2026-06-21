import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../providers/story_provider.dart';

class AIBuddyWidget extends StatelessWidget {
  final StoryState state;

  const AIBuddyWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    String animationPath = 'assets/animations/idle_robot.json';

    switch (state) {
      case StoryState.speaking:
        animationPath = 'assets/animations/voice.json';
        break;

      case StoryState.completed:
        animationPath = 'assets/animations/idle_robot.json';
        break;

      default:
        animationPath = 'assets/animations/idle_robot.json';
    }

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Color(0xFFEDE9FE), Color(0xFFC4B5FD)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(.2),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
            ),

            Positioned(
              top: 12,
              right: 24,
              child: Icon(Icons.auto_awesome, color: Colors.amber),
            ),

            Positioned(
              bottom: 20,
              left: 15,
              child: Icon(Icons.star, color: Colors.orange, size: 18),
            ),

            SizedBox(
              height: 130,
              width: 130,
              child: Lottie.asset(animationPath),
            ),
          ],
        ),

        const SizedBox(height: 12),

        const Text(
          "Pip the Story Buddy",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFF4338CA),
          ),
        ),

        const SizedBox(height: 4),

        Text(
          state == StoryState.speaking
              ? "Reading your story..."
              : "Ready for an adventure!",
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
