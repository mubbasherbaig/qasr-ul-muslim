import 'package:flutter/material.dart';

class StaticCounter extends StatefulWidget {
  final int currentCount;
  final Function(int) onCountChanged;
  final Color backgroundColor;
  final Color buttonColor;
  final Color textColor;

  const StaticCounter({
    Key? key,
    required this.currentCount,
    required this.onCountChanged,
    this.backgroundColor = const Color(0xFF4FC3F7),
    this.buttonColor = Colors.white,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  State<StaticCounter> createState() => _StaticCounterState();
}

class _StaticCounterState extends State<StaticCounter> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _incrementCounter() {
    widget.onCountChanged(widget.currentCount + 1);
    _animationController.forward().then((_) => _animationController.reverse());
  }

  void _resetCounter() {
    widget.onCountChanged(0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            widget.backgroundColor,
            widget.backgroundColor.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: widget.backgroundColor.withOpacity(0.4),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Counter Display - Centered on top
          AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${widget.currentCount}',
                    style: TextStyle(
                      color: widget.textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 4),

          // Buttons Row - Below the counter
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Reset Button
              _buildButton(
                icon: Icons.refresh,
                onTap: _resetCounter,
                color: Colors.orange.shade400,
              ),
              const SizedBox(width: 8),
              // Plus Button
              _buildButton(
                icon: Icons.add,
                onTap: _incrementCounter,
                color: Colors.green.shade400,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 15,
        ),
      ),
    );
  }
}