import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/theme_provider.dart';
import 'recipe_detail_simple.dart';

class HomeScreenSimple extends StatefulWidget {
  const HomeScreenSimple({super.key});

  @override
  State<HomeScreenSimple> createState() => _HomeScreenSimpleState();
}

class _HomeScreenSimpleState extends State<HomeScreenSimple>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: themeProvider.isDarkMode 
                  ? AppTheme.darkGradient 
                  : AppTheme.primaryGradient,
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _buildAppBar(context, themeProvider),
                  _buildSearchBar(themeProvider),
                  _buildTabBar(themeProvider),
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          _buildHomeContent(themeProvider),
                          _buildFavoritesContent(themeProvider),
                          _buildSettingsContent(themeProvider),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildAppBar(BuildContext context, ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome back!',
                style: AppTheme.bodyMedium.copyWith(
                  color: themeProvider.isDarkMode 
                      ? AppTheme.darkHighlight 
                      : AppTheme.textSecondary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Chef Book',
                style: AppTheme.heading2.copyWith(
                  color: themeProvider.isDarkMode 
                      ? AppTheme.darkText 
                      : AppTheme.textPrimary,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () {
                // Profile action
              },
              icon: Icon(
                Icons.person_outline,
                color: themeProvider.isDarkMode 
                    ? AppTheme.darkText 
                    : AppTheme.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search recipes, ingredients...',
            hintStyle: TextStyle(
              color: themeProvider.isDarkMode 
                  ? AppTheme.darkHighlight 
                  : AppTheme.textSecondary,
            ),
            prefixIcon: Icon(
              Icons.search, 
              color: themeProvider.isDarkMode 
                  ? AppTheme.darkHighlight 
                  : AppTheme.textSecondary,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar(ThemeProvider themeProvider) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: themeProvider.isDarkMode 
              ? AppTheme.darkPrimary 
              : AppTheme.primaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        labelColor: Colors.white,
        unselectedLabelColor: themeProvider.isDarkMode 
            ? AppTheme.darkHighlight 
            : AppTheme.textSecondary,
        labelStyle: AppTheme.bodyMedium.copyWith(
          fontWeight: FontWeight.w600,
        ),
        tabs: const [
          Tab(text: 'Home'),
          Tab(text: 'Favorites'),
          Tab(text: 'Settings'),
        ],
      ),
    );
  }

  Widget _buildHomeContent(ThemeProvider themeProvider) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildQuickStats(themeProvider),
          const SizedBox(height: 24),
          _buildSectionHeader('Popular Recipes', 'See all', themeProvider),
          const SizedBox(height: 16),
          _buildRecipeGrid(themeProvider),
          const SizedBox(height: 24),
          _buildSectionHeader('Quick & Easy', 'See all', themeProvider),
          const SizedBox(height: 16),
          _buildRecipeGrid(themeProvider),
        ],
      ),
    );
  }

  Widget _buildQuickStats(ThemeProvider themeProvider) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem('Recipes', '12', Icons.restaurant_menu, themeProvider),
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.white.withOpacity(0.3),
          ),
          Expanded(
            child: _buildStatItem('Favorites', '0', Icons.favorite, themeProvider),
          ),
          Container(
            width: 1,
            height: 40,
            color: Colors.white.withOpacity(0.3),
          ),
          Expanded(
            child: _buildStatItem('Cuisines', '8', Icons.public, themeProvider),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon, ThemeProvider themeProvider) {
    return Column(
      children: [
        Icon(
          icon,
          color: themeProvider.isDarkMode 
              ? AppTheme.darkPrimary 
              : AppTheme.primaryColor,
          size: 24,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTheme.heading3.copyWith(
            color: themeProvider.isDarkMode 
                ? AppTheme.darkText 
                : AppTheme.textPrimary,
            fontSize: 20,
          ),
        ),
        Text(
          label,
          style: AppTheme.bodySmall.copyWith(
            color: themeProvider.isDarkMode 
                ? AppTheme.darkHighlight 
                : AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, String action, ThemeProvider themeProvider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTheme.heading3.copyWith(
            color: themeProvider.isDarkMode 
                ? AppTheme.darkText 
                : AppTheme.textPrimary,
          ),
        ),
        TextButton(
          onPressed: () {
            // Handle see all action
          },
          child: Text(
            action,
            style: AppTheme.bodyMedium.copyWith(
              color: themeProvider.isDarkMode 
                  ? AppTheme.darkPrimary 
                  : AppTheme.primaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRecipeGrid(ThemeProvider themeProvider) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: 4,
      itemBuilder: (context, index) {
        return _buildRecipeCard(themeProvider, index);
      },
    );
  }

  Widget _buildRecipeCard(ThemeProvider themeProvider, int index) {
    final recipes = [
      {
        'id': '1',
        'name': 'Creamy Pasta Carbonara',
        'description': 'A classic Italian pasta dish with eggs, cheese, and pancetta',
        'imageUrl': 'https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=500',
        'cuisine': 'Italian',
        'cookingTime': 25,
        'servings': 4,
        'rating': 4.8,
        'ingredients': [
          '400g spaghetti',
          '200g pancetta',
          '4 large eggs',
          '100g parmesan cheese',
          '2 cloves garlic',
          'Black pepper',
          'Salt'
        ],
        'instructions': [
          'Cook spaghetti according to package instructions',
          'Cut pancetta into small cubes and cook until crispy',
          'Beat eggs with grated parmesan and black pepper',
          'Drain pasta and mix with pancetta',
          'Remove from heat and quickly stir in egg mixture',
          'Serve immediately with extra parmesan'
        ],
        'calories': 520,
      },
      {
        'id': '2',
        'name': 'Chicken Tikka Masala',
        'description': 'Spicy Indian curry with tender chicken in creamy tomato sauce',
        'imageUrl': 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=500',
        'cuisine': 'Indian',
        'cookingTime': 45,
        'servings': 6,
        'rating': 4.6,
        'ingredients': [
          '1kg chicken breast',
          '400ml coconut milk',
          '400g diced tomatoes',
          '2 onions',
          '4 cloves garlic',
          '2 tbsp garam masala',
          '1 tbsp turmeric',
          'Fresh cilantro',
          'Basmati rice'
        ],
        'instructions': [
          'Marinate chicken with yogurt and spices for 30 minutes',
          'Cook chicken until golden brown',
          'Sauté onions and garlic until fragrant',
          'Add tomatoes and spices, simmer for 15 minutes',
          'Add coconut milk and cooked chicken',
          'Simmer for 20 minutes, garnish with cilantro'
        ],
        'calories': 420,
      },
      {
        'id': '3',
        'name': 'Beef Stir Fry',
        'description': 'Quick and healthy Asian-style beef with vegetables',
        'imageUrl': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500',
        'cuisine': 'Asian',
        'cookingTime': 20,
        'servings': 4,
        'rating': 4.7,
        'ingredients': [
          '500g beef sirloin',
          '2 bell peppers',
          '1 broccoli head',
          '2 carrots',
          '3 cloves garlic',
          '2 tbsp soy sauce',
          '1 tbsp oyster sauce',
          'Sesame oil',
          'Ginger'
        ],
        'instructions': [
          'Slice beef thinly and marinate with soy sauce',
          'Heat oil in wok over high heat',
          'Stir-fry beef for 2-3 minutes, remove',
          'Add vegetables and stir-fry for 4-5 minutes',
          'Return beef to wok with sauce',
          'Toss everything together and serve hot'
        ],
        'calories': 380,
      },
      {
        'id': '4',
        'name': 'Mediterranean Salmon',
        'description': 'Herb-crusted salmon with lemon and olive oil',
        'imageUrl': 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=500',
        'cuisine': 'Mediterranean',
        'cookingTime': 30,
        'servings': 4,
        'rating': 4.9,
        'ingredients': [
          '4 salmon fillets',
          '2 lemons',
          'Fresh dill',
          'Fresh parsley',
          '3 cloves garlic',
          'Extra virgin olive oil',
          'Salt and pepper',
          'Cherry tomatoes',
          'Asparagus'
        ],
        'instructions': [
          'Preheat oven to 200°C',
          'Mix herbs, garlic, and olive oil',
          'Season salmon and coat with herb mixture',
          'Place on baking sheet with vegetables',
          'Bake for 15-20 minutes',
          'Serve with lemon wedges'
        ],
        'calories': 350,
      },
    ];

    final sampleRecipe = recipes[index % recipes.length];

    return GestureDetector(
      onTap: () => _navigateToRecipeDetail(sampleRecipe),
      child: Container(
        decoration: BoxDecoration(
          color: themeProvider.isDarkMode ? AppTheme.darkSurface : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: (themeProvider.isDarkMode 
                    ? AppTheme.darkPrimary 
                    : AppTheme.primaryColor).withOpacity(0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.restaurant_menu,
                  size: 40,
                  color: themeProvider.isDarkMode 
                      ? AppTheme.darkPrimary 
                      : AppTheme.primaryColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sampleRecipe['name'] as String,
                    style: AppTheme.bodyLarge.copyWith(
                      color: themeProvider.isDarkMode 
                          ? AppTheme.darkText 
                          : AppTheme.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    sampleRecipe['cuisine'] as String,
                    style: AppTheme.bodySmall.copyWith(
                      color: themeProvider.isDarkMode 
                          ? AppTheme.darkPrimary 
                          : AppTheme.primaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: themeProvider.isDarkMode 
                            ? AppTheme.darkHighlight 
                            : AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${sampleRecipe['cookingTime']} min',
                        style: AppTheme.bodySmall.copyWith(
                          color: themeProvider.isDarkMode 
                              ? AppTheme.darkHighlight 
                              : AppTheme.textSecondary,
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.star,
                        size: 14,
                        color: themeProvider.isDarkMode 
                            ? AppTheme.darkAccent 
                            : AppTheme.accentColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${sampleRecipe['rating']}',
                        style: AppTheme.bodySmall.copyWith(
                          color: themeProvider.isDarkMode 
                              ? AppTheme.darkHighlight 
                              : AppTheme.textSecondary,
                          fontWeight: FontWeight.w600,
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

  void _navigateToRecipeDetail(recipe) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => RecipeDetailSimple(recipe: recipe),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.0, 0.3),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  Widget _buildFavoritesContent(ThemeProvider themeProvider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: themeProvider.isDarkMode 
                ? AppTheme.darkPrimary 
                : AppTheme.primaryColor,
          ),
          const SizedBox(height: 20),
          Text(
            'No Favorites Yet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: themeProvider.isDarkMode 
                  ? AppTheme.darkText 
                  : AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Start exploring recipes and add them to favorites',
            style: TextStyle(
              color: themeProvider.isDarkMode 
                  ? AppTheme.darkHighlight 
                  : AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsContent(ThemeProvider themeProvider) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildSettingsTile(
            Icons.dark_mode,
            'Dark Mode',
            'Switch between light and dark themes',
            Switch(
              value: themeProvider.isDarkMode, 
              onChanged: (value) => themeProvider.toggleTheme(),
            ),
            themeProvider,
          ),
          _buildSettingsTile(
            Icons.notifications,
            'Notifications',
            'Receive cooking reminders',
            Switch(value: true, onChanged: (value) {}),
            themeProvider,
          ),
          _buildSettingsTile(
            Icons.info,
            'About',
            'App version 1.0.0',
            const Icon(Icons.arrow_forward_ios, size: 16),
            themeProvider,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, String subtitle, Widget trailing, ThemeProvider themeProvider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: themeProvider.isDarkMode ? AppTheme.darkSurface : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (themeProvider.isDarkMode 
                  ? AppTheme.darkPrimary 
                  : AppTheme.primaryColor).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: themeProvider.isDarkMode 
                  ? AppTheme.darkPrimary 
                  : AppTheme.primaryColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.bodyLarge.copyWith(
                    color: themeProvider.isDarkMode 
                        ? AppTheme.darkText 
                        : AppTheme.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTheme.bodyMedium.copyWith(
                    color: themeProvider.isDarkMode 
                        ? AppTheme.darkHighlight 
                        : AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}