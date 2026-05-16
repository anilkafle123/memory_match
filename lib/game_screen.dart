import 'package:flutter/material.dart';
import 'card_model.dart';

class FlipCard extends StatefulWidget {
  final CardModel card;
  final VoidCallback onTap;
  const FlipCard({super.key, required this.card, required this.onTap});
  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void didUpdateWidget(FlipCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final shouldShow = widget.card.isFlipped || widget.card.isMatched;
    final wasShowing = oldWidget.card.isFlipped || oldWidget.card.isMatched;
    if (shouldShow && !wasShowing) _controller.forward();
    else if (!shouldShow && wasShowing) _controller.reverse();
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final isFlipped = widget.card.isFlipped || widget.card.isMatched;
          return AnimatedCrossFade(
            duration: const Duration(milliseconds: 300),
            crossFadeState: isFlipped
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: _buildBack(),
            secondChild: _buildFront(),
          );
        },
      ),
    );
  }

  Widget _buildBack() => Container(
    decoration: BoxDecoration(
      color: widget.card.cardColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.white.withOpacity(0.3), width: 2),
      boxShadow: [BoxShadow(
          color: widget.card.cardColor.withOpacity(0.4),
          blurRadius: 8, offset: const Offset(0, 3))],
    ),
    child: const Center(
      child: Text('?', style: TextStyle(
          fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
    ),
  );

  Widget _buildFront() => Container(
    decoration: BoxDecoration(
      color: widget.card.isMatched ? const Color(0xFFE1F5EE) : Colors.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
          color: widget.card.isMatched
              ? const Color(0xFF5DCAA5)
              : Colors.grey.withOpacity(0.3),
          width: 2),
      boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 6, offset: const Offset(0, 2))],
    ),
    child: Center(
      child: Text(
        widget.card.emoji,
        style: const TextStyle(fontSize: 52),
      ),
    ),
  );
}