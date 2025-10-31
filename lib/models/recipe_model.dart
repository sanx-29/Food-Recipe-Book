import 'package:hive/hive.dart';

part 'recipe_model.g.dart';

@HiveType(typeId: 0)
class Recipe {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;
  
  @HiveField(2)
  final String description;
  
  @HiveField(3)
  final String imageUrl;
  
  @HiveField(4)
  final String cuisine;
  
  @HiveField(5)
  final int cookingTime; // in minutes
  
  @HiveField(6)
  final int servings;
  
  @HiveField(7)
  final double rating;
  
  @HiveField(8)
  final List<String> ingredients;
  
  @HiveField(9)
  final List<String> instructions;
  
  @HiveField(10)
  final List<String> tags;
  
  @HiveField(11)
  final String difficulty; // Easy, Medium, Hard
  
  @HiveField(12)
  final int calories;
  
  @HiveField(13)
  final String author;
  
  @HiveField(14)
  final DateTime createdAt;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.cuisine,
    required this.cookingTime,
    required this.servings,
    required this.rating,
    required this.ingredients,
    required this.instructions,
    required this.tags,
    required this.difficulty,
    required this.calories,
    required this.author,
    required this.createdAt,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      cuisine: json['cuisine'] ?? '',
      cookingTime: json['cookingTime'] ?? 0,
      servings: json['servings'] ?? 1,
      rating: (json['rating'] ?? 0.0).toDouble(),
      ingredients: List<String>.from(json['ingredients'] ?? []),
      instructions: List<String>.from(json['instructions'] ?? []),
      tags: List<String>.from(json['tags'] ?? []),
      difficulty: json['difficulty'] ?? 'Easy',
      calories: json['calories'] ?? 0,
      author: json['author'] ?? 'Unknown',
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'imageUrl': imageUrl,
      'cuisine': cuisine,
      'cookingTime': cookingTime,
      'servings': servings,
      'rating': rating,
      'ingredients': ingredients,
      'instructions': instructions,
      'tags': tags,
      'difficulty': difficulty,
      'calories': calories,
      'author': author,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Recipe copyWith({
    String? id,
    String? name,
    String? description,
    String? imageUrl,
    String? cuisine,
    int? cookingTime,
    int? servings,
    double? rating,
    List<String>? ingredients,
    List<String>? instructions,
    List<String>? tags,
    String? difficulty,
    int? calories,
    String? author,
    DateTime? createdAt,
  }) {
    return Recipe(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      cuisine: cuisine ?? this.cuisine,
      cookingTime: cookingTime ?? this.cookingTime,
      servings: servings ?? this.servings,
      rating: rating ?? this.rating,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      tags: tags ?? this.tags,
      difficulty: difficulty ?? this.difficulty,
      calories: calories ?? this.calories,
      author: author ?? this.author,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Recipe && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'Recipe{id: $id, name: $name, cuisine: $cuisine, cookingTime: $cookingTime}';
  }
}

@HiveType(typeId: 1)
class User {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String email;
  
  @HiveField(2)
  final String name;
  
  @HiveField(3)
  final String? profileImageUrl;
  
  @HiveField(4)
  final DateTime createdAt;
  
  @HiveField(5)
  final bool isDarkMode;
  
  @HiveField(6)
  final List<String> favoriteRecipeIds;

  User({
    required this.id,
    required this.email,
    required this.name,
    this.profileImageUrl,
    required this.createdAt,
    this.isDarkMode = false,
    this.favoriteRecipeIds = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      name: json['name'] ?? '',
      profileImageUrl: json['profileImageUrl'],
      createdAt: DateTime.tryParse(json['createdAt'] ?? '') ?? DateTime.now(),
      isDarkMode: json['isDarkMode'] ?? false,
      favoriteRecipeIds: List<String>.from(json['favoriteRecipeIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'profileImageUrl': profileImageUrl,
      'createdAt': createdAt.toIso8601String(),
      'isDarkMode': isDarkMode,
      'favoriteRecipeIds': favoriteRecipeIds,
    };
  }

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? profileImageUrl,
    DateTime? createdAt,
    bool? isDarkMode,
    List<String>? favoriteRecipeIds,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      favoriteRecipeIds: favoriteRecipeIds ?? this.favoriteRecipeIds,
    );
  }
}
