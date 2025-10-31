import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';

class ApiService {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';
  static const String _spoonacularBaseUrl = 'https://api.spoonacular.com/recipes';
  static const String _spoonacularApiKey = 'YOUR_SPOONACULAR_API_KEY'; // Replace with actual API key

  // Get random recipes from TheMealDB
  Future<List<Recipe>> getRandomRecipes({int count = 10}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/random.php'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List<dynamic>;
        
        return meals.take(count).map((meal) => _convertMealToRecipe(meal)).toList();
      } else {
        throw Exception('Failed to load recipes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching recipes: $e');
    }
  }

  // Search recipes by name
  Future<List<Recipe>> searchRecipes(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/search.php?s=$query'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List<dynamic>? ?? [];
        
        return meals.map((meal) => _convertMealToRecipe(meal)).toList();
      } else {
        throw Exception('Failed to search recipes: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching recipes: $e');
    }
  }

  // Get recipes by category
  Future<List<Recipe>> getRecipesByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/filter.php?c=$category'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List<dynamic>? ?? [];
        
        // Get detailed info for each recipe
        final List<Recipe> recipes = [];
        for (final meal in meals.take(10)) { // Limit to 10 for performance
          try {
            final recipe = await getRecipeById(meal['idMeal']);
            if (recipe != null) {
              recipes.add(recipe);
            }
          } catch (e) {
            // Skip recipes that fail to load
            continue;
          }
        }
        
        return recipes;
      } else {
        throw Exception('Failed to load recipes by category: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching recipes by category: $e');
    }
  }

  // Get recipe by ID
  Future<Recipe?> getRecipeById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/lookup.php?i=$id'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final meals = data['meals'] as List<dynamic>?;
        
        if (meals != null && meals.isNotEmpty) {
          return _convertMealToRecipe(meals.first);
        }
      }
      
      return null;
    } catch (e) {
      return null;
    }
  }

  // Get popular recipes (using Spoonacular API if available)
  Future<List<Recipe>> getPopularRecipes() async {
    try {
      // For demo purposes, return some hardcoded popular recipes
      // In production, you would use Spoonacular API
      return _getHardcodedPopularRecipes();
    } catch (e) {
      return _getHardcodedPopularRecipes();
    }
  }

  // Convert TheMealDB meal to Recipe model
  Recipe _convertMealToRecipe(Map<String, dynamic> meal) {
    final ingredients = <String>[];
    final instructions = <String>[];
    
    // Extract ingredients (TheMealDB has ingredients up to 20)
    for (int i = 1; i <= 20; i++) {
      final ingredient = meal['strIngredient$i'];
      final measure = meal['strMeasure$i'];
      
      if (ingredient != null && ingredient.isNotEmpty) {
        final ingredientText = measure != null && measure.isNotEmpty 
            ? '$measure $ingredient' 
            : ingredient;
        ingredients.add(ingredientText);
      }
    }
    
    // Extract instructions
    final instructionText = meal['strInstructions'] ?? '';
    if (instructionText.isNotEmpty) {
      // Split instructions by periods and clean up
      final steps = instructionText
          .split('.')
          .where((step) => step.trim().isNotEmpty)
          .map((step) => step.trim())
          .toList();
      instructions.addAll(steps);
    }
    
    // Determine cuisine based on category
    String cuisine = 'International';
    final category = meal['strCategory']?.toLowerCase() ?? '';
    if (category.contains('italian')) {
      cuisine = 'Italian';
    } else if (category.contains('mexican')) {
      cuisine = 'Mexican';
    } else if (category.contains('chinese')) {
      cuisine = 'Chinese';
    } else if (category.contains('indian')) {
      cuisine = 'Indian';
    } else if (category.contains('french')) {
      cuisine = 'French';
    } else if (category.contains('japanese')) {
      cuisine = 'Japanese';
    }
    
    // Estimate cooking time based on category
    int cookingTime = 30; // Default
    if (category.contains('dessert')) {
      cookingTime = 45;
    } else if (category.contains('beef') || category.contains('lamb')) {
      cookingTime = 60;
    } else if (category.contains('chicken') || category.contains('pork')) {
      cookingTime = 40;
    } else if (category.contains('vegetarian')) {
      cookingTime = 25;
    }
    
    return Recipe(
      id: meal['idMeal'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: meal['strMeal'] ?? 'Unknown Recipe',
      description: meal['strInstructions']?.substring(0, 100) ?? 'Delicious recipe',
      imageUrl: meal['strMealThumb'] ?? '',
      cuisine: cuisine,
      cookingTime: cookingTime,
      servings: 4, // Default serving size
      rating: 4.0 + (DateTime.now().millisecondsSinceEpoch % 100) / 100, // Random rating between 4.0-5.0
      ingredients: ingredients,
      instructions: instructions,
      tags: [category, cuisine.toLowerCase()],
      difficulty: _getDifficultyFromTime(cookingTime),
      calories: 300 + (DateTime.now().millisecondsSinceEpoch % 500), // Random calories
      author: 'TheMealDB',
      createdAt: DateTime.now(),
    );
  }

  String _getDifficultyFromTime(int cookingTime) {
    if (cookingTime <= 30) {
      return 'Easy';
    } else if (cookingTime <= 60) {
      return 'Medium';
    } else {
      return 'Hard';
    }
  }

  // Hardcoded popular recipes for demo
  List<Recipe> _getHardcodedPopularRecipes() {
    return [
      Recipe(
        id: 'popular_1',
        name: 'Classic Margherita Pizza',
        description: 'Traditional Italian pizza with fresh tomatoes, mozzarella, and basil',
        imageUrl: 'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=500',
        cuisine: 'Italian',
        cookingTime: 30,
        servings: 4,
        rating: 4.7,
        ingredients: [
          '500g pizza dough',
          '200ml tomato sauce',
          '250g fresh mozzarella',
          'Fresh basil leaves',
          '2 tbsp olive oil',
          'Salt and pepper'
        ],
        instructions: [
          'Preheat oven to 250°C',
          'Roll out pizza dough',
          'Spread tomato sauce evenly',
          'Add sliced mozzarella',
          'Drizzle with olive oil',
          'Bake for 12-15 minutes',
          'Garnish with fresh basil'
        ],
        tags: ['pizza', 'italian', 'vegetarian'],
        difficulty: 'Easy',
        calories: 320,
        author: 'Chef Antonio',
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
      Recipe(
        id: 'popular_2',
        name: 'Beef Tacos',
        description: 'Spicy ground beef tacos with fresh vegetables and salsa',
        imageUrl: 'https://images.unsplash.com/photo-1565299624946-b28f40a0ca4b?w=500',
        cuisine: 'Mexican',
        cookingTime: 25,
        servings: 6,
        rating: 4.5,
        ingredients: [
          '500g ground beef',
          '8 taco shells',
          '1 onion, diced',
          '2 cloves garlic',
          '1 packet taco seasoning',
          'Lettuce, shredded',
          'Tomatoes, diced',
          'Cheese, grated',
          'Sour cream'
        ],
        instructions: [
          'Brown ground beef in a pan',
          'Add diced onion and garlic',
          'Stir in taco seasoning',
          'Warm taco shells',
          'Fill shells with beef mixture',
          'Top with lettuce, tomatoes, cheese',
          'Serve with sour cream'
        ],
        tags: ['tacos', 'mexican', 'beef'],
        difficulty: 'Easy',
        calories: 280,
        author: 'Chef Maria',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Recipe(
        id: 'popular_3',
        name: 'Chicken Stir Fry',
        description: 'Quick and healthy chicken stir fry with mixed vegetables',
        imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=500',
        cuisine: 'Asian',
        cookingTime: 20,
        servings: 4,
        rating: 4.6,
        ingredients: [
          '400g chicken breast, sliced',
          '2 cups mixed vegetables',
          '2 tbsp soy sauce',
          '1 tbsp sesame oil',
          '2 cloves garlic',
          '1 inch ginger',
          '2 tbsp vegetable oil',
          'Sesame seeds'
        ],
        instructions: [
          'Heat oil in a wok or large pan',
          'Cook chicken until golden',
          'Add garlic and ginger',
          'Add vegetables and stir fry',
          'Add soy sauce and sesame oil',
          'Cook until vegetables are tender',
          'Garnish with sesame seeds'
        ],
        tags: ['chicken', 'asian', 'healthy'],
        difficulty: 'Easy',
        calories: 250,
        author: 'Chef Li',
        createdAt: DateTime.now(),
      ),
    ];
  }

  // Get trending recipes (mock implementation)
  Future<List<Recipe>> getTrendingRecipes() async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));
    return _getHardcodedPopularRecipes();
  }

  // Get recipes by dietary restrictions
  Future<List<Recipe>> getRecipesByDiet(String diet) async {
    // Mock implementation - in real app, filter by dietary tags
    final allRecipes = await getRandomRecipes(count: 20);
    return allRecipes.where((recipe) {
      switch (diet.toLowerCase()) {
        case 'vegetarian':
          return recipe.tags.contains('vegetarian');
        case 'vegan':
          return recipe.tags.contains('vegan');
        case 'gluten-free':
          return recipe.tags.contains('gluten-free');
        case 'keto':
          return recipe.tags.contains('keto');
        default:
          return true;
      }
    }).toList();
  }
}
