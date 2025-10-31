import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RatingWidget extends StatefulWidget {
  final double rating;
  final double size;
  final bool showNumber;
  final Color? color;

  const RatingWidget({
    super.key,
    required this.rating,
    this.size = 16.0,
    this.showNumber = false,
    this.color,
  });

  @override
  State<RatingWidget> createState() => _RatingWidgetState();
}

class _RatingWidgetState extends State<RatingWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filledStars = widget.rating.floor();
    final hasHalfStar = widget.rating - filledStars >= 0.5;
    final emptyStars = 5 - filledStars - (hasHalfStar ? 1 : 0);

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Filled stars
            ...List.generate(filledStars, (index) {
              return Transform.scale(
                scale: _animation.value,
                child: _buildStar(
                  Icons.star,
                  widget.color ?? AppTheme.accentColor,
                  index,
                ),
              );
            }),
            
            // Half star
            if (hasHalfStar)
              Transform.scale(
                scale: _animation.value,
                child: _buildStar(
                  Icons.star_half,
                  widget.color ?? AppTheme.accentColor,
                  filledStars,
                ),
              ),
            
            // Empty stars
            ...List.generate(emptyStars, (index) {
              return Transform.scale(
                scale: _animation.value,
                child: _buildStar(
                  Icons.star_border,
                  widget.color ?? AppTheme.textSecondary.withOpacity(0.3),
                  filledStars + (hasHalfStar ? 1 : 0) + index,
                ),
              );
            }),
            
            // Rating number
            if (widget.showNumber) ...[
              const SizedBox(width: 4),
              Text(
                widget.rating.toStringAsFixed(1),
                style: AppTheme.bodySmall.copyWith(
                  color: widget.color ?? AppTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildStar(IconData icon, Color color, int index) {
    return Container(
      margin: EdgeInsets.only(right: index < 4 ? 2 : 0),
      child: Icon(
        icon,
        size: widget.size,
        color: color,
      ),
    );
  }
}

class AnimatedRatingWidget extends StatefulWidget {
  final double rating;
  final double size;
  final bool showNumber;
  final Color? color;
  final Duration animationDuration;

  const AnimatedRatingWidget({
    super.key,
    required this.rating,
    this.size = 16.0,
    this.showNumber = false,
    this.color,
    this.animationDuration = const Duration(milliseconds: 300),
  });

  @override
  State<AnimatedRatingWidget> createState() => _AnimatedRatingWidgetState();
}

class _AnimatedRatingWidgetState extends State<AnimatedRatingWidget>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  double _currentRating = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: widget.rating).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    
    _animation.addListener(() {
      setState(() {
        _currentRating = _animation.value;
      });
    });
    
    _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedRatingWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rating != widget.rating) {
      _animation = Tween<double>(begin: _currentRating, end: widget.rating).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      _controller.reset();
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RatingWidget(
      rating: _currentRating,
      size: widget.size,
      showNumber: widget.showNumber,
      color: widget.color,
    );
  }
}
