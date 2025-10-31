import 'package:mobx/mobx.dart';
import 'package:hive/hive.dart';
import '../models/recipe_model.dart';
import '../services/notification_service.dart';

part 'recipe_store.g.dart';

class RecipeStore = _RecipeStore with _$RecipeStore;

abstract class _RecipeStore with Store {
  final Box<Recipe> _recipeBox = Hive.box<Recipe>('recipes');
  final Box<User> _userBox = Hive.box<User>('users');
  final NotificationService _notificationService = NotificationService();

  @observable
  ObservableList<Recipe> recipes = ObservableList<Recipe>();

  @observable
  ObservableList<Recipe> filteredRecipes = ObservableList<Recipe>();

  @observable
  ObservableList<String> favoriteRecipeIds = ObservableList<String>();

  @observable
  String searchQuery = '';

  @observable
  bool isLoading = false;

  @observable
  String? error;

  @observable
  User? currentUser;

  @observable
  bool isDarkMode = false;

  @computed
  List<Recipe> get favoriteRecipes {
    return recipes.where((recipe) => favoriteRecipeIds.contains(recipe.id)).toList();
  }

  @computed
  int get favoriteCount => favoriteRecipeIds.length;

  @computed
  List<Recipe> get searchResults {
    if (searchQuery.isEmpty) {
      return filteredRecipes;
    }
    
    return filteredRecipes.where((recipe) {
      final query = searchQuery.toLowerCase();
      return recipe.name.toLowerCase().contains(query) ||
             recipe.cuisine.toLowerCase().contains(query) ||
             recipe.tags.any((tag) => tag.toLowerCase().contains(query)) ||
             recipe.ingredients.any((ingredient) => 
               ingredient.toLowerCase().contains(query));
    }).toList();
  }

  @computed
  List<Recipe> get recipesByCuisine {
    final Map<String, List<Recipe>> grouped = {};
    for (final recipe in recipes) {
      grouped.putIfAbsent(recipe.cuisine, () => []).add(recipe);
    }
    return grouped.values.expand((list) => list).toList();
  }

  @computed
  List<Recipe> get quickRecipes {
    return recipes.where((recipe) => recipe.cookingTime <= 30).toList();
  }

  @computed
  List<Recipe> get popularRecipes {
    final sortedRecipes = List<Recipe>.from(recipes);
    sortedRecipes.sort((a, b) => b.rating.compareTo(a.rating));
    return sortedRecipes.take(10).toList();
  }

  @action
  Future<void> initializeStore() async {
    isLoading = true;
    error = null;
    
    try {
      // Load user data
      await _loadUserData();
      
      // Load recipes from local storage
      await _loadRecipes();
      
      // Load favorites
      await _loadFavorites();
      
      // Initialize filtered recipes
      filteredRecipes.addAll(recipes);
      
      // Schedule notifications
      await _notificationService.initialize();
      await _scheduleNotifications();
      
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> _loadUserData() async {
    final userData = _userBox.get('current_user');
    if (userData != null) {
      currentUser = userData;
      isDarkMode = userData.isDarkMode;
    }
  }

  @action
  Future<void> _loadRecipes() async {
    final storedRecipes = _recipeBox.values.toList();
    if (storedRecipes.isNotEmpty) {
      recipes.addAll(storedRecipes);
    } else {
      // Load sample recipes if none exist
      await _loadSampleRecipes();
    }
  }

  @action
  Future<void> _loadFavorites() async {
    if (currentUser != null) {
      favoriteRecipeIds.addAll(currentUser!.favoriteRecipeIds);
    }
  }

  @action
  Future<void> _loadSampleRecipes() async {
    final sampleRecipes = [
      Recipe(
        id: '1',
        name: 'Creamy Pasta Carbonara',
        description: 'A classic Italian pasta dish with eggs, cheese, and pancetta',
        imageUrl: 'https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=500',
        cuisine: 'Italian',
        cookingTime: 25,
        servings: 4,
        rating: 4.8,
        ingredients: [
          '400g spaghetti',
          '200g pancetta',
          '4 large eggs',
          '100g parmesan cheese',
          '2 cloves garlic',
          'Black pepper',
          'Salt'
        ],
        instructions: [
          'Cook spaghetti according to package instructions',
          'Cut pancetta into small cubes and cook until crispy',
          'Beat eggs with grated parmesan and black pepper',
          'Drain pasta and mix with pancetta',
          'Remove from heat and quickly stir in egg mixture',
          'Serve immediately with extra parmesan'
        ],
        tags: ['pasta', 'italian', 'comfort food'],
        difficulty: 'Medium',
        calories: 520,
        author: 'Chef Marco',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Recipe(
        id: '2',
        name: 'Chicken Teriyaki Bowl',
        description: 'Tender chicken glazed with sweet teriyaki sauce over steamed rice',
        imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500',
        cuisine: 'Japanese',
        cookingTime: 20,
        servings: 2,
        rating: 4.6,
        ingredients: [
          '500g (1 lb) boneless chicken thighs or breasts (cut into bite-sized pieces)'

         ' 3 tbsp soy sauce'

          '2 tbsp mirin (or rice wine vinegar + ½ tsp sugar if unavailable)'

         ' 1½ tbsp brown sugar or honey'

         ' 1 tbsp sake (optional, can skip)'

          '1 tsp sesame oil'

          '1 clove garlic, minced'

          '1 tsp fresh ginger, grated'
        ],
        instructions: [
          'Cook rice according to package instructions',
          'Cut chicken into bite-sized pieces',
          'Make teriyaki sauce with soy sauce, honey, and sesame oil',
          'Cook chicken until golden brown',
          'Add garlic and ginger, then pour in teriyaki sauce',
          'Simmer until sauce thickens',
          'Serve over rice with green onions and sesame seeds'
        ],
        tags: ['chicken', 'asian', 'healthy'],
        difficulty: 'Easy',
        calories: 380,
        author: 'Chef Yuki',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Recipe(
        id: '3',
        name: 'Chocolate Lava Cake',
        description: 'Decadent chocolate cake with a molten center, perfect for dessert',
        imageUrl: 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=500',
        cuisine: 'French',
        cookingTime: 15,
        servings: 4,
        rating: 4.9,
        ingredients: [
          '100g dark chocolate',
          '100g butter',
          '2 eggs',
          '50g sugar',
          '30g flour',
          'Pinch of salt',
          'Vanilla ice cream',
          'Powdered sugar'
        ],
        instructions: [
          'Preheat oven to 200°C',
          'Melt chocolate and butter together',
          'Beat eggs with sugar until pale',
          'Mix in melted chocolate mixture',
          'Fold in flour and salt',
          'Divide into ramekins and bake for 12 minutes',
          'Serve immediately with ice cream'
        ],
        tags: ['dessert', 'chocolate', 'french'],
        difficulty: 'Medium',
        calories: 420,
        author: 'Chef Pierre',
        createdAt: DateTime.now(),
      ),
    ];

    for (final recipe in sampleRecipes) {
      await _recipeBox.put(recipe.id, recipe);
      recipes.add(recipe);
    }
  }

  @action
  Future<void> _scheduleNotifications() async {
    // Schedule daily reminder
    await _notificationService.scheduleDailyReminder();
    
    // Schedule weekly recipe suggestion
    await _notificationService.scheduleWeeklySuggestion();
  }

  @action
  void updateSearchQuery(String query) {
    searchQuery = query;
  }

  @action
  void filterByCuisine(String cuisine) {
    if (cuisine.isEmpty) {
      filteredRecipes.clear();
      filteredRecipes.addAll(recipes);
    } else {
      filteredRecipes.clear();
      filteredRecipes.addAll(
        recipes.where((recipe) => recipe.cuisine.toLowerCase() == cuisine.toLowerCase())
      );
    }
  }

  @action
  void filterByDifficulty(String difficulty) {
    filteredRecipes.clear();
    filteredRecipes.addAll(
      recipes.where((recipe) => recipe.difficulty.toLowerCase() == difficulty.toLowerCase())
    );
  }

  @action
  void filterByCookingTime(int maxTime) {
    filteredRecipes.clear();
    filteredRecipes.addAll(
      recipes.where((recipe) => recipe.cookingTime <= maxTime)
    );
  }

  @action
  void clearFilters() {
    filteredRecipes.clear();
    filteredRecipes.addAll(recipes);
    searchQuery = '';
  }

  @action
  Future<void> toggleFavorite(String recipeId) async {
    if (favoriteRecipeIds.contains(recipeId)) {
      favoriteRecipeIds.remove(recipeId);
      await _notificationService.showNotification(
        'Recipe Removed',
        'Recipe removed from favorites',
      );
    } else {
      favoriteRecipeIds.add(recipeId);
      await _notificationService.showNotification(
        'Recipe Added! 🍳',
        'New recipe added to your favorites!',
      );
    }
    
    // Update user data
    if (currentUser != null) {
      final updatedUser = currentUser!.copyWith(
        favoriteRecipeIds: favoriteRecipeIds.toList(),
      );
      currentUser = updatedUser;
      await _userBox.put('current_user', updatedUser);
    }
  }

  @action
  bool isFavorite(String recipeId) {
    return favoriteRecipeIds.contains(recipeId);
  }

  @action
  Future<void> addRecipe(Recipe recipe) async {
    try {
      await _recipeBox.put(recipe.id, recipe);
      recipes.add(recipe);
      filteredRecipes.add(recipe);
      
      await _notificationService.showNotification(
        'New Recipe Added!',
        '${recipe.name} has been added to your collection',
      );
    } catch (e) {
      error = e.toString();
    }
  }

  @action
  Future<void> deleteRecipe(String recipeId) async {
    try {
      await _recipeBox.delete(recipeId);
      recipes.removeWhere((recipe) => recipe.id == recipeId);
      filteredRecipes.removeWhere((recipe) => recipe.id == recipeId);
      favoriteRecipeIds.remove(recipeId);
    } catch (e) {
      error = e.toString();
    }
  }

  @action
  Future<void> login(String email, String password) async {
    isLoading = true;
    error = null;
    
    try {
      // Simple authentication (in real app, use proper auth service)
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: email.split('@')[0],
        createdAt: DateTime.now(),
        isDarkMode: false,
        favoriteRecipeIds: [],
      );
      
      currentUser = user;
      await _userBox.put('current_user', user);
      
      await _notificationService.showNotification(
        'Welcome to CookEase! 👨‍🍳',
        'Start exploring delicious recipes',
      );
      
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> logout() async {
    currentUser = null;
    favoriteRecipeIds.clear();
    await _userBox.delete('current_user');
  }

  @action
  Future<void> toggleTheme() async {
    isDarkMode = !isDarkMode;
    
    if (currentUser != null) {
      final updatedUser = currentUser!.copyWith(isDarkMode: isDarkMode);
      currentUser = updatedUser;
      await _userBox.put('current_user', updatedUser);
    }
  }

  @action
  Future<void> clearFavorites() async {
    favoriteRecipeIds.clear();
    
    if (currentUser != null) {
      final updatedUser = currentUser!.copyWith(favoriteRecipeIds: []);
      currentUser = updatedUser;
      await _userBox.put('current_user', updatedUser);
    }
  }

  @action
  void clearError() {
    error = null;
  }
}
