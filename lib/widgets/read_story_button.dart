import 'package:flutter/material.dart';
import '../providers/story_provider.dart';

class ReadStoryButton extends StatelessWidget {
  final StoryState state;
  final VoidCallback onTap;

  const ReadStoryButton({super.key, required this.state, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool enabled =
        state != StoryState.preparing && state != StoryState.speaking;

    String text = "Start Story Adventure";
    IconData icon = Icons.rocket_launch_rounded;

    if (state == StoryState.completed) {
      text = "Listen Again";
      icon = Icons.replay_rounded;
    } else if (state == StoryState.error) {
      text = "Try Again";
      icon = Icons.refresh_rounded;
    }

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: enabled ? 1 : 0.65,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(20),
          splashColor: Colors.white24,
          highlightColor: Colors.transparent,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 64,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF6D28D9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6D28D9).withValues(alpha: 0.25),
                  blurRadius: 15,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 24),

                const SizedBox(width: 10),

                Text(
                  text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
