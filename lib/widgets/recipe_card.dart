import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:lottie/lottie.dart';

import '../stores/recipe_store.dart';
import '../theme/app_theme.dart';
import '../widgets/rating_widget.dart';

class RecipeCard extends StatefulWidget {
  final dynamic recipe;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;
  final bool isFavorite;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
    required this.onFavoriteToggle,
    required this.isFavorite,
  });

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _favoriteController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _favoriteAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _favoriteController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.easeInOut,
    ));

    _favoriteAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _favoriteController,
      curve: Curves.elasticOut,
    ));
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _favoriteController.dispose();
    super.dispose();
  }

  void _handleTap() {
    _scaleController.forward().then((_) {
      _scaleController.reverse();
      widget.onTap();
    });
  }

  void _handleFavoriteToggle() {
    _favoriteController.forward().then((_) {
      _favoriteController.reverse();
      widget.onFavoriteToggle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeStore>(
      builder: (context, store, child) {
        return AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: GestureDetector(
                onTap: _handleTap,
                child: Container(
                  decoration: BoxDecoration(
                    color: store.isDarkMode ? AppTheme.darkSurface : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: store.isDarkMode 
                            ? Colors.black.withOpacity(0.2)
                            : Colors.black.withOpacity(0.1),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildImageSection(store),
                      _buildContentSection(store),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildImageSection(RecipeStore store) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          child: CachedNetworkImage(
            imageUrl: widget.recipe.imageUrl,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              height: 120,
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                  strokeWidth: 2,
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              height: 120,
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: const Icon(
                Icons.restaurant_menu,
                size: 40,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: _buildFavoriteButton(store),
        ),
        Positioned(
          bottom: 8,
          left: 8,
          child: _buildCookingTimeChip(store),
        ),
      ],
    );
  }

  Widget _buildFavoriteButton(RecipeStore store) {
    return AnimatedBuilder(
      animation: _favoriteAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: widget.isFavorite ? 1.0 + (_favoriteAnimation.value * 0.2) : 1.0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Stack(
              children: [
                IconButton(
                  onPressed: _handleFavoriteToggle,
                  icon: Icon(
                    widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: widget.isFavorite ? Colors.red : AppTheme.textSecondary,
                    size: 20,
                  ),
                  padding: const EdgeInsets.all(8),
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                ),
                // Lottie confetti animation when favorited
                if (widget.isFavorite && _favoriteAnimation.value > 0.5)
                  Positioned.fill(
                    child: Lottie.asset(
                      'assets/animations/confetti.json',
                      width: 36,
                      height: 36,
                      fit: BoxFit.contain,
                      repeat: false,
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCookingTimeChip(RecipeStore store) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.access_time,
            color: Colors.white,
            size: 12,
          ),
          const SizedBox(width: 4),
          Text(
            '${widget.recipe.cookingTime}m',
            style: AppTheme.caption.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContentSection(RecipeStore store) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.recipe.name,
            style: AppTheme.bodyLarge.copyWith(
              color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            widget.recipe.cuisine,
            style: AppTheme.bodySmall.copyWith(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: RatingWidget(
                  rating: widget.recipe.rating,
                  size: 14,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${widget.recipe.rating}',
                style: AppTheme.bodySmall.copyWith(
                  color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.people,
                size: 14,
                color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                '${widget.recipe.servings} servings',
                style: AppTheme.bodySmall.copyWith(
                  color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.local_fire_department,
                size: 14,
                color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
              ),
              const SizedBox(width: 4),
              Text(
                '${widget.recipe.calories} cal',
                style: AppTheme.bodySmall.copyWith(
                  color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
