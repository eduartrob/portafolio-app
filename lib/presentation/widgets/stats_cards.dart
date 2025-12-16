import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Stats cards showing repos, contributions, years of experience
class StatsCards extends StatefulWidget {
  final int repos;
  final int followers;
  final int yearsExperience;

  const StatsCards({
    super.key,
    required this.repos,
    required this.followers,
    required this.yearsExperience,
  });

  @override
  State<StatsCards> createState() => _StatsCardsState();
}

class _StatsCardsState extends State<StatsCards>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              _StatCard(
                value: widget.repos.toString(),
                label: 'REPOS',
                delay: 0,
              ),
              const SizedBox(width: 8),
              _StatCard(
                value: widget.followers.toString(),
                label: 'FOLLOWERS',
                delay: 100,
                highlight: true,
              ),
              const SizedBox(width: 8),
              _StatCard(
                value: '${widget.yearsExperience}+',
                label: 'YEARS',
                delay: 200,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatefulWidget {
  final String value;
  final String label;
  final int delay;
  final bool highlight;

  const _StatCard({
    required this.value,
    required this.label,
    required this.delay,
    this.highlight = false,
  });

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  late AnimationController _countController;
  late Animation<int> _countAnimation;

  @override
  void initState() {
    super.initState();
    
    // Parse value for count animation
    final numericValue = int.tryParse(widget.value.replaceAll('+', '')) ?? 0;
    
    _countController = AnimationController(
      duration: Duration(milliseconds: 800 + widget.delay),
      vsync: this,
    );

    _countAnimation = IntTween(
      begin: 0,
      end: numericValue,
    ).animate(CurvedAnimation(
      parent: _countController,
      curve: Curves.easeOutCubic,
    ));

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _countController.forward();
    });
  }

  @override
  void dispose() {
    _countController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: _isPressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            decoration: BoxDecoration(
              color: AppTheme.surfaceDark,
              borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              border: Border.all(
                color: AppTheme.borderDark.withOpacity(0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedBuilder(
                  animation: _countAnimation,
                  builder: (context, child) {
                    final displayValue = widget.value.contains('+')
                        ? '${_countAnimation.value}+'
                        : _countAnimation.value.toString();
                    return Text(
                      displayValue,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: widget.highlight
                            ? AppTheme.primary
                            : Colors.white,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 2),
                Text(
                  widget.label,
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
