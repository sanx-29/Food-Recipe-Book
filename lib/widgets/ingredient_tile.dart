import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class IngredientTile extends StatefulWidget {
  final String ingredient;
  final bool isDarkMode;

  const IngredientTile({
    super.key,
    required this.ingredient,
    required this.isDarkMode,
  });

  @override
  State<IngredientTile> createState() => _IngredientTileState();
}

class _IngredientTileState extends State<IngredientTile>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  bool _isChecked = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 400),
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
      begin: const Offset(-0.3, 0),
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

  void _toggleChecked() {
    setState(() {
      _isChecked = !_isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _toggleChecked,
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: widget.isDarkMode 
                      ? AppTheme.darkSurface.withOpacity(0.5)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isChecked 
                        ? AppTheme.primaryColor
                        : (widget.isDarkMode 
                            ? AppTheme.darkHighlight.withOpacity(0.2)
                            : AppTheme.primaryColor.withOpacity(0.1)),
                    width: _isChecked ? 2 : 1,
                  ),
                  boxShadow: _isChecked ? [
                    BoxShadow(
                      color: AppTheme.primaryColor.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ] : null,
                ),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: _isChecked 
                            ? AppTheme.primaryColor
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _isChecked 
                              ? AppTheme.primaryColor
                              : (widget.isDarkMode 
                                  ? AppTheme.darkHighlight
                                  : AppTheme.textSecondary),
                          width: 2,
                        ),
                      ),
                      child: _isChecked
                          ? const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 16,
                            )
                          : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        widget.ingredient,
                        style: AppTheme.bodyLarge.copyWith(
                          color: _isChecked
                              ? (widget.isDarkMode 
                                  ? AppTheme.darkHighlight
                                  : AppTheme.textSecondary)
                              : (widget.isDarkMode 
                                  ? AppTheme.darkText
                                  : AppTheme.textPrimary),
                          decoration: _isChecked 
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: widget.isDarkMode 
                              ? AppTheme.darkHighlight
                              : AppTheme.textSecondary,
                          decorationThickness: 2,
                        ),
                      ),
                    ),
                    if (_isChecked)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Added',
                          style: AppTheme.bodySmall.copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
