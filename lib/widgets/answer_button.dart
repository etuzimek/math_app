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
  _AnswerButtonState createState() => _AnswerButtonState();
}

class _AnswerButtonState extends State<AnswerButton> {
  bool _isPressed = false;

  void _handleTap() async {
    setState(() => _isPressed = true);
    await Future.delayed(Duration(milliseconds: 200));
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
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        transform: _isPressed
            ? (Matrix4.identity()..scale(0.95))
            : Matrix4.identity(),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 60),
            backgroundColor: color,
          ),
          onPressed: _handleTap,
          child: Text('${widget.answer}', style: TextStyle(fontSize: 24)),
        ),
      ),
    );
  }
}
