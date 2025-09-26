import 'package:flutter/material.dart';

class AnswerButton extends StatefulWidget {
  final int answer;
  final VoidCallback onTap;
  final bool? isCorrect; // null = nie wybrano jeszcze

  const AnswerButton({
    super.key,
    required this.answer,
    required this.onTap,
    this.isCorrect,
  });

  @override
  State<AnswerButton> createState() => _AnswerButtonState();
}

class _AnswerButtonState extends State<AnswerButton> {
  bool _isPressed = false;

  void _handleTap() async {
    setState(() => _isPressed = true);
    await Future.delayed(const Duration(milliseconds: 200));
    setState(() => _isPressed = false);
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    Color color = Colors.blue; // domyślny kolor

    if (widget.isCorrect != null) {
      color = widget.isCorrect! ? Colors.green : Colors.red;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0, // animacja skali
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 60),
              backgroundColor: color,
            ),
            onPressed: _handleTap,
            child: Text(
              '${widget.answer}',
              style: const TextStyle(fontSize: 24),
            ),
          ),
        ),
      ),
    );
  }
}
