import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  final int answer;
  final VoidCallback onTap;

  const AnswerButton({super.key, required this.answer, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 60)),
        onPressed: onTap,
        child: Text('$answer', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
