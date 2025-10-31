
You said:
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../stores/recipe_store.dart';
import '../theme/app_theme.dart';
import '../widgets/ingredient_tile.dart';
import '../widgets/rating_widget.dart';
import '../services/notification_service.dart';

class RecipeDetailScreen extends StatefulWidget {
  final dynamic recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  bool _isCooking = false;
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeController.forward();
    _slideController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _startCooking() async {
    setState(() {
      _isCooking = true;
    });

    // Schedule cooking reminder
    await _notificationService.scheduleCookingReminder(
      recipeName: widget.recipe.name,
      minutes: widget.recipe.cookingTime ~/ 2, // Remind halfway through
    );

    // Show cooking started notification
    await _notificationService.showNotification(
      'Cooking Started! 👨‍🍳',
      'Time to cook ${widget.recipe.name}!',
    );

    // Simulate cooking process
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isCooking = false;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Cooking ${widget.recipe.name} started!'),
          backgroundColor: AppTheme.primaryColor,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.primaryGradient,
        ),
        child: CustomScrollView(
          slivers: [
            _buildAppBar(context),
            _buildRecipeContent(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Container(
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            onPressed: () {
              // Handle favorite toggle
            },
            icon: const Icon(
              Icons.favorite_border,
              color: Colors.white,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'recipe_${widget.recipe.id}',
          child: CachedNetworkImage(
            imageUrl: widget.recipe.imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) => Container(
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              color: AppTheme.primaryColor.withOpacity(0.1),
              child: const Icon(
                Icons.restaurant_menu,
                size: 80,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecipeContent() {
    return SliverToBoxAdapter(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRecipeHeader(),
                  const SizedBox(height: 24),
                  _buildRecipeInfo(),
                  const SizedBox(height: 24),
                  _buildDescription(),
                  const SizedBox(height: 24),
                  _buildIngredients(),
                  const SizedBox(height: 24),
                  _buildInstructions(),
                  const SizedBox(height: 32),
                  _buildCookingButton(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecipeHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.recipe.name,
                style: AppTheme.heading1.copyWith(
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
            RatingWidget(rating: widget.recipe.rating),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          widget.recipe.cuisine,
          style: AppTheme.bodyLarge.copyWith(
            color: AppTheme.primaryColor,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildRecipeInfo() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          _buildInfoItem(
            Icons.access_time,
            '${widget.recipe.cookingTime} min',
            store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
          const SizedBox(width: 24),
          _buildInfoItem(
            Icons.people,
            '${widget.recipe.servings} servings',
            store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
          const SizedBox(width: 24),
          _buildInfoItem(
            Icons.local_fire_department,
            '${widget.recipe.calories} cal',
            store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.primaryColor, size: 20),
        const SizedBox(width: 8),
        Text(
          text,
          style: AppTheme.bodyMedium.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(RecipeStore store) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: AppTheme.heading3.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          widget.recipe.description,
          style: AppTheme.bodyLarge.copyWith(
            color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildIngredients(RecipeStore store) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ingredients',
          style: AppTheme.heading3.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        ...widget.recipe.ingredients.map((ingredient) =>
            IngredientTile(
              ingredient: ingredient,
              isDarkMode: store.isDarkMode,
            ),
        ),
      ],
    );
  }

  Widget _buildInstructions(RecipeStore store) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Instructions',
          style: AppTheme.heading3.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        ...widget.recipe.instructions.asMap().entries.map((entry) {
          final index = entry.key;
          final instruction = entry.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Text(
                      '${index + 1}',
                      style: AppTheme.bodyMedium.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    instruction,
                    style: AppTheme.bodyLarge.copyWith(
                      color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildCookingButton(RecipeStore store) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isCooking ? null : _startCooking,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: _isCooking
            ? const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            SizedBox(width: 12),
            Text('Starting...'),
          ],
        )
            : const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.play_arrow, size: 24),
            SizedBox(width: 8),
            Text('Start Cooking', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}