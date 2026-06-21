import 'package:flutter/material.dart';

import 'shake_widget.dart';

class OptionTile extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  final bool isWrong;
  final bool isCorrect;

  const OptionTile({
    super.key,
    required this.text,
    required this.onTap,
    this.isWrong = false,
    this.isCorrect = false,
  });

  @override
  Widget build(BuildContext context) {
    Color background;

    if (isCorrect) {
      background = Colors.green.shade400;
    } else if (isWrong) {
      background = Colors.red.shade300;
    } else {
      background = Colors.blue.shade50;
    }

    return ShakeWidget(
      shake: isWrong,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 14),
        child: Material(
          color: background,
          borderRadius: BorderRadius.circular(22),
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      text,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: isWrong || isCorrect
                            ? Colors.white
                            : Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
