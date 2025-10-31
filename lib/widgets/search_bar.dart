import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

import '../stores/recipe_store.dart';
import '../theme/app_theme.dart';

class CustomSearchBar extends StatefulWidget {
  final String hintText;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  final bool showFilter;

  const CustomSearchBar({
    super.key,
    required this.hintText,
    required this.onChanged,
    this.onClear,
    this.showFilter = true,
  });

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar>
    with TickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  late AnimationController _animationController;
  late Animation<double> _animation;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _onFocusChange(bool hasFocus) {
    setState(() {
      _isFocused = hasFocus;
    });
    
    if (hasFocus) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  void _clearSearch() {
    _controller.clear();
    widget.onChanged('');
    if (widget.onClear != null) {
      widget.onClear!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeStore>(
      builder: (context, store, child) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isFocused 
                  ? AppTheme.primaryColor
                  : Colors.white.withOpacity(0.3),
              width: _isFocused ? 2 : 1,
            ),
            boxShadow: _isFocused ? [
              BoxShadow(
                color: AppTheme.primaryColor.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ] : null,
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  onChanged: widget.onChanged,
                  onTap: () => _onFocusChange(true),
                  onSubmitted: (value) => _onFocusChange(false),
                  style: AppTheme.bodyLarge.copyWith(
                    color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
                  ),
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: AppTheme.bodyLarge.copyWith(
                      color: store.isDarkMode 
                          ? AppTheme.darkHighlight.withOpacity(0.7)
                          : AppTheme.textSecondary.withOpacity(0.7),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: _isFocused 
                          ? AppTheme.primaryColor
                          : (store.isDarkMode 
                              ? AppTheme.darkHighlight
                              : AppTheme.textSecondary),
                    ),
                    suffixIcon: _controller.text.isNotEmpty
                        ? IconButton(
                            onPressed: _clearSearch,
                            icon: Icon(
                              Icons.clear,
                              color: store.isDarkMode 
                                  ? AppTheme.darkHighlight
                                  : AppTheme.textSecondary,
                            ),
                          )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                  ),
                ),
              ),
              if (widget.showFilter)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: IconButton(
                    onPressed: () => _showFilterBottomSheet(store),
                    icon: Icon(
                      Icons.tune,
                      color: store.isDarkMode 
                          ? AppTheme.darkHighlight
                          : AppTheme.textSecondary,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  void _showFilterBottomSheet(RecipeStore store) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.6,
        decoration: BoxDecoration(
          color: store.isDarkMode ? AppTheme.darkSurface : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: store.isDarkMode ? AppTheme.darkHighlight : AppTheme.textSecondary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Filter Recipes',
                    style: AppTheme.heading2.copyWith(
                      color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildFilterSection(
                    'Cuisine',
                    _getCuisineOptions(store),
                    (cuisine) => store.filterByCuisine(cuisine),
                    store,
                  ),
                  const SizedBox(height: 24),
                  _buildFilterSection(
                    'Difficulty',
                    ['Easy', 'Medium', 'Hard'],
                    (difficulty) => store.filterByDifficulty(difficulty),
                    store,
                  ),
                  const SizedBox(height: 24),
                  _buildFilterSection(
                    'Cooking Time',
                    ['Under 30 min', '30-60 min', 'Over 60 min'],
                    (time) => _handleTimeFilter(time, store),
                    store,
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            store.clearFilters();
                            Navigator.of(context).pop();
                          },
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Clear All',
                            style: AppTheme.bodyLarge.copyWith(
                              color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text('Apply'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<String> _getCuisineOptions(RecipeStore store) {
    final cuisines = store.recipes.map((recipe) => recipe.cuisine).toSet().toList();
    cuisines.insert(0, 'All');
    return cuisines;
  }

  Widget _buildFilterSection(
    String title,
    List<String> options,
    Function(String) onTap,
    RecipeStore store,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTheme.heading3.copyWith(
            color: store.isDarkMode ? AppTheme.darkText : AppTheme.textPrimary,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((option) {
            return GestureDetector(
              onTap: () => onTap(option),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.primaryColor.withOpacity(0.3),
                  ),
                ),
                child: Text(
                  option,
                  style: AppTheme.bodyMedium.copyWith(
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _handleTimeFilter(String time, RecipeStore store) {
    switch (time) {
      case 'Under 30 min':
        store.filterByCookingTime(30);
        break;
      case '30-60 min':
        store.filterByCookingTime(60);
        break;
      case 'Over 60 min':
        store.filterByCookingTime(999);
        break;
    }
  }
}
