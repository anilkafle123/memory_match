import 'package:flutter/material.dart';
import 'game_controller.dart';
import 'flip_card.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with SingleTickerProviderStateMixin {
  late GameController _controller;
  late AnimationController _winAnimController;
  late Animation<double> _winScaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = GameController();
    _controller.addListener(_onGameUpdate);
    _winAnimController = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));
    _winScaleAnim = CurvedAnimation(parent: _winAnimController, curve: Curves.elasticOut);
  }

  void _onGameUpdate() {
    setState(() {});
    if (_controller.isGameWon) {
      Future.delayed(const Duration(milliseconds: 300), () => _winAnimController.forward(from: 0));
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_onGameUpdate);
    _controller.dispose();
    _winAnimController.dispose();
    super.dispose();
  }

  void _restart() { _winAnimController.reset(); _controller.restartGame(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EFF8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF7F77DD),
        foregroundColor: Colors.white,
        title: const Text('Memory Match', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20)),
        centerTitle: true,
        elevation: 0,
        actions: [IconButton(icon: const Icon(Icons.refresh_rounded), onPressed: _restart)],
      ),
      body: SafeArea(
        child: Column(children: [
          _buildStatsBar(),
          if (_controller.isGameWon) _buildWinBanner(),
          Expanded(child: _buildBoard()),
          _buildRestartButton(),
        ]),
      ),
    );
  }

  Widget _buildStatsBar() => Container(
    color: const Color(0xFF7F77DD),
    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
    child: Row(children: [
      _StatPill(icon: Icons.touch_app_rounded, label: '${_controller.moves} moves'),
      const SizedBox(width: 12),
      _StatPill(icon: Icons.check_circle_outline_rounded, label: '${_controller.matchedPairs}/8 pairs'),
      const Spacer(),
      Text('Find all pairs! 🐾', style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12, fontWeight: FontWeight.w600)),
    ]),
  );

  Widget _buildWinBanner() => ScaleTransition(
    scale: _winScaleAnim,
    child: Container(
      margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFE1F5EE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF5DCAA5), width: 2)),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text('🎉', style: TextStyle(fontSize: 24)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('You matched all pairs!', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF085041))),
          Text('Completed in ${_controller.moves} moves', style: const TextStyle(fontSize: 12, color: Color(0xFF0F6E56))),
        ]),
      ]),
    ),
  );

  Widget _buildBoard() => Padding(
    padding: const EdgeInsets.all(8),
    child: GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.4,
      ),
      itemCount: _controller.cards.length,
      itemBuilder: (context, index) => FlipCard(
        card: _controller.cards[index],
        onTap: () => _controller.onCardTap(index),
      ),
    ),
  );

  Widget _buildRestartButton() => Padding(
    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
    child: SizedBox(width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: _restart,
        icon: const Icon(Icons.refresh_rounded),
        label: const Text('Restart Game', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF7F77DD),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
      ),
    ),
  );
}

class _StatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatPill({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.2),
      borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 14, color: Colors.white),
      const SizedBox(width: 6),
      Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
    ]),
  );
}
