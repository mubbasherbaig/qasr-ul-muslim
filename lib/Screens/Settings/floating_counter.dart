import 'package:flutter/material.dart';

class FloatingCounter extends StatefulWidget {
  final int currentPage;
  final int totalPages;
  final Function(int page, int count) onCountChanged;
  final Map<int, int> pageCounts;

  const FloatingCounter({
    Key? key,
    required this.currentPage,
    required this.totalPages,
    required this.onCountChanged,
    required this.pageCounts,
  }) : super(key: key);

  @override
  State<FloatingCounter> createState() => _FloatingCounterState();
}

class _FloatingCounterState extends State<FloatingCounter>
    with TickerProviderStateMixin {
  bool _isExpanded = false;
  Offset _position = const Offset(20, 200);
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _bounceController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    _bounceController.dispose();
    super.dispose();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
    if (_isExpanded) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  void _incrementCounter() {
    final currentCount = widget.pageCounts[widget.currentPage] ?? 0;
    widget.onCountChanged(widget.currentPage, currentCount + 1);
    _bounceController.forward().then((_) => _bounceController.reverse());
  }

  void _decrementCounter() {
    final currentCount = widget.pageCounts[widget.currentPage] ?? 0;
    if (currentCount > 0) {
      widget.onCountChanged(widget.currentPage, currentCount - 1);
    }
  }

  void _resetCounter() {
    widget.onCountChanged(widget.currentPage, 0);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final currentCount = widget.pageCounts[widget.currentPage] ?? 0;

    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _position = Offset(
              (_position.dx + details.delta.dx).clamp(0.0, screenSize.width - 80),
              (_position.dy + details.delta.dy).clamp(0.0, screenSize.height - 200),
            );
          });
        },
        child: Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(25),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: _isExpanded ? 160 : 60,
            height: _isExpanded ? 180 : 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF4FC3F7),
                  Color(0xFF29B6F6),
                  Color(0xFF03A9F4),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: _isExpanded ? _buildExpandedCounter(currentCount) : _buildCollapsedCounter(currentCount),
          ),
        ),
      ),
    );
  }

  Widget _buildCollapsedCounter(int count) {
    return GestureDetector(
      onTap: _toggleExpanded,
      child: AnimatedBuilder(
        animation: _bounceAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _bounceAnimation.value,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.touch_app,
                    color: Colors.white,
                    size: 20,
                  ),
                  Text(
                    '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExpandedCounter(int count) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Header with close button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Counter',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                GestureDetector(
                  onTap: _toggleExpanded,
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ],
            ),

            // Counter display
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),

            // Control buttons
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildControlButton(
                      icon: Icons.remove,
                      onTap: _decrementCounter,
                      color: Colors.orange,
                    ),
                    _buildControlButton(
                      icon: Icons.add,
                      onTap: _incrementCounter,
                      color: Colors.green,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildControlButton(
                  icon: Icons.refresh,
                  onTap: _resetCounter,
                  color: Colors.red,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color color,
    double size = 24,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: color.withOpacity(0.8),
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: size,
        ),
      ),
    );
  }
}