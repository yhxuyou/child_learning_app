import 'package:flutter/material.dart';

class LoadingAnimation extends StatefulWidget {
  final double size;
  final Color color;
  final String? text;

  const LoadingAnimation({
    Key? key,
    this.size = 50,
    this.color = const Color(0xFF4A90E2),
    this.text,
  }) : super(key: key);

  @override
  _LoadingAnimationState createState() => _LoadingAnimationState();
}

class _LoadingAnimationState extends State<LoadingAnimation> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.rotate(
              angle: _animation.value * 2 * 3.14159,
              child: Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: widget.color.withOpacity(0.3),
                    width: widget.size * 0.1,
                  ),
                  borderRadius: BorderRadius.circular(widget.size * 0.5),
                ),
                child: Container(
                  margin: EdgeInsets.all(widget.size * 0.1),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: widget.color,
                      width: widget.size * 0.1,
                    ),
                    borderRadius: BorderRadius.circular(widget.size * 0.4),
                  ),
                ),
              ),
            );
          },
        ),
        if (widget.text != null)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              widget.text!,
              style: TextStyle(
                color: widget.color,
                fontSize: 14,
              ),
            ),
          ),
      ],
    );
  }
}
