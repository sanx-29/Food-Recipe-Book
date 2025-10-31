// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_store.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$RecipeStore on _RecipeStore, Store {
  Computed<List<Recipe>>? _$favoriteRecipesComputed;

  @override
  List<Recipe> get favoriteRecipes => (_$favoriteRecipesComputed ??=
          Computed<List<Recipe>>(() => super.favoriteRecipes,
              name: '_RecipeStore.favoriteRecipes'))
      .value;
  Computed<int>? _$favoriteCountComputed;

  @override
  int get favoriteCount =>
      (_$favoriteCountComputed ??= Computed<int>(() => super.favoriteCount,
              name: '_RecipeStore.favoriteCount'))
          .value;
  Computed<List<Recipe>>? _$searchResultsComputed;

  @override
  List<Recipe> get searchResults => (_$searchResultsComputed ??=
          Computed<List<Recipe>>(() => super.searchResults,
              name: '_RecipeStore.searchResults'))
      .value;
  Computed<List<Recipe>>? _$recipesByCuisineComputed;

  @override
  List<Recipe> get recipesByCuisine => (_$recipesByCuisineComputed ??=
          Computed<List<Recipe>>(() => super.recipesByCuisine,
              name: '_RecipeStore.recipesByCuisine'))
      .value;
  Computed<List<Recipe>>? _$quickRecipesComputed;

  @override
  List<Recipe> get quickRecipes => (_$quickRecipesComputed ??=
          Computed<List<Recipe>>(() => super.quickRecipes,
              name: '_RecipeStore.quickRecipes'))
      .value;
  Computed<List<Recipe>>? _$popularRecipesComputed;

  @override
  List<Recipe> get popularRecipes => (_$popularRecipesComputed ??=
          Computed<List<Recipe>>(() => super.popularRecipes,
              name: '_RecipeStore.popularRecipes'))
      .value;

  late final _$recipesAtom =
      Atom(name: '_RecipeStore.recipes', context: context);

  @override
  ObservableList<Recipe> get recipes {
    _$recipesAtom.reportRead();
    return super.recipes;
  }

  @override
  set recipes(ObservableList<Recipe> value) {
    _$recipesAtom.reportWrite(value, super.recipes, () {
      super.recipes = value;
    });
  }

  late final _$filteredRecipesAtom =
      Atom(name: '_RecipeStore.filteredRecipes', context: context);

  @override
  ObservableList<Recipe> get filteredRecipes {
    _$filteredRecipesAtom.reportRead();
    return super.filteredRecipes;
  }

  @override
  set filteredRecipes(ObservableList<Recipe> value) {
    _$filteredRecipesAtom.reportWrite(value, super.filteredRecipes, () {
      super.filteredRecipes = value;
    });
  }

  late final _$favoriteRecipeIdsAtom =
      Atom(name: '_RecipeStore.favoriteRecipeIds', context: context);

  @override
  ObservableList<String> get favoriteRecipeIds {
    _$favoriteRecipeIdsAtom.reportRead();
    return super.favoriteRecipeIds;
  }

  @override
  set favoriteRecipeIds(ObservableList<String> value) {
    _$favoriteRecipeIdsAtom.reportWrite(value, super.favoriteRecipeIds, () {
      super.favoriteRecipeIds = value;
    });
  }

  late final _$searchQueryAtom =
      Atom(name: '_RecipeStore.searchQuery', context: context);

  @override
  String get searchQuery {
    _$searchQueryAtom.reportRead();
    return super.searchQuery;
  }

  @override
  set searchQuery(String value) {
    _$searchQueryAtom.reportWrite(value, super.searchQuery, () {
      super.searchQuery = value;
    });
  }

  late final _$isLoadingAtom =
      Atom(name: '_RecipeStore.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorAtom = Atom(name: '_RecipeStore.error', context: context);

  @override
  String? get error {
    _$errorAtom.reportRead();
    return super.error;
  }

  @override
  set error(String? value) {
    _$errorAtom.reportWrite(value, super.error, () {
      super.error = value;
    });
  }

  late final _$currentUserAtom =
      Atom(name: '_RecipeStore.currentUser', context: context);

  @override
  User? get currentUser {
    _$currentUserAtom.reportRead();
    return super.currentUser;
  }

  @override
  set currentUser(User? value) {
    _$currentUserAtom.reportWrite(value, super.currentUser, () {
      super.currentUser = value;
    });
  }

  late final _$isDarkModeAtom =
      Atom(name: '_RecipeStore.isDarkMode', context: context);

  @override
  bool get isDarkMode {
    _$isDarkModeAtom.reportRead();
    return super.isDarkMode;
  }

  @override
  set isDarkMode(bool value) {
    _$isDarkModeAtom.reportWrite(value, super.isDarkMode, () {
      super.isDarkMode = value;
    });
  }

  late final _$initializeStoreAsyncAction =
      AsyncAction('_RecipeStore.initializeStore', context: context);

  @override
  Future<void> initializeStore() {
    return _$initializeStoreAsyncAction.run(() => super.initializeStore());
  }

  late final _$_loadUserDataAsyncAction =
      AsyncAction('_RecipeStore._loadUserData', context: context);

  @override
  Future<void> _loadUserData() {
    return _$_loadUserDataAsyncAction.run(() => super._loadUserData());
  }

  late final _$_loadRecipesAsyncAction =
      AsyncAction('_RecipeStore._loadRecipes', context: context);

  @override
  Future<void> _loadRecipes() {
    return _$_loadRecipesAsyncAction.run(() => super._loadRecipes());
  }

  late final _$_loadFavoritesAsyncAction =
      AsyncAction('_RecipeStore._loadFavorites', context: context);

  @override
  Future<void> _loadFavorites() {
    return _$_loadFavoritesAsyncAction.run(() => super._loadFavorites());
  }

  late final _$_loadSampleRecipesAsyncAction =
      AsyncAction('_RecipeStore._loadSampleRecipes', context: context);

  @override
  Future<void> _loadSampleRecipes() {
    return _$_loadSampleRecipesAsyncAction
        .run(() => super._loadSampleRecipes());
  }

  late final _$_scheduleNotificationsAsyncAction =
      AsyncAction('_RecipeStore._scheduleNotifications', context: context);

  @override
  Future<void> _scheduleNotifications() {
    return _$_scheduleNotificationsAsyncAction
        .run(() => super._scheduleNotifications());
  }

  late final _$toggleFavoriteAsyncAction =
      AsyncAction('_RecipeStore.toggleFavorite', context: context);

  @override
  Future<void> toggleFavorite(String recipeId) {
    return _$toggleFavoriteAsyncAction
        .run(() => super.toggleFavorite(recipeId));
  }

  late final _$addRecipeAsyncAction =
      AsyncAction('_RecipeStore.addRecipe', context: context);

  @override
  Future<void> addRecipe(Recipe recipe) {
    return _$addRecipeAsyncAction.run(() => super.addRecipe(recipe));
  }

  late final _$deleteRecipeAsyncAction =
      AsyncAction('_RecipeStore.deleteRecipe', context: context);

  @override
  Future<void> deleteRecipe(String recipeId) {
    return _$deleteRecipeAsyncAction.run(() => super.deleteRecipe(recipeId));
  }

  late final _$loginAsyncAction =
      AsyncAction('_RecipeStore.login', context: context);

  @override
  Future<void> login(String email, String password) {
    return _$loginAsyncAction.run(() => super.login(email, password));
  }

  late final _$logoutAsyncAction =
      AsyncAction('_RecipeStore.logout', context: context);

  @override
  Future<void> logout() {
    return _$logoutAsyncAction.run(() => super.logout());
  }

  late final _$toggleThemeAsyncAction =
      AsyncAction('_RecipeStore.toggleTheme', context: context);

  @override
  Future<void> toggleTheme() {
    return _$toggleThemeAsyncAction.run(() => super.toggleTheme());
  }

  late final _$clearFavoritesAsyncAction =
      AsyncAction('_RecipeStore.clearFavorites', context: context);

  @override
  Future<void> clearFavorites() {
    return _$clearFavoritesAsyncAction.run(() => super.clearFavorites());
  }

  late final _$_RecipeStoreActionController =
      ActionController(name: '_RecipeStore', context: context);

  @override
  void updateSearchQuery(String query) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.updateSearchQuery');
    try {
      return super.updateSearchQuery(query);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void filterByCuisine(String cuisine) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.filterByCuisine');
    try {
      return super.filterByCuisine(cuisine);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void filterByDifficulty(String difficulty) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.filterByDifficulty');
    try {
      return super.filterByDifficulty(difficulty);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void filterByCookingTime(int maxTime) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.filterByCookingTime');
    try {
      return super.filterByCookingTime(maxTime);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearFilters() {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.clearFilters');
    try {
      return super.clearFilters();
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  bool isFavorite(String recipeId) {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.isFavorite');
    try {
      return super.isFavorite(recipeId);
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearError() {
    final _$actionInfo = _$_RecipeStoreActionController.startAction(
        name: '_RecipeStore.clearError');
    try {
      return super.clearError();
    } finally {
      _$_RecipeStoreActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
recipes: ${recipes},
filteredRecipes: ${filteredRecipes},
favoriteRecipeIds: ${favoriteRecipeIds},
searchQuery: ${searchQuery},
isLoading: ${isLoading},
error: ${error},
currentUser: ${currentUser},
isDarkMode: ${isDarkMode},
favoriteRecipes: ${favoriteRecipes},
favoriteCount: ${favoriteCount},
searchResults: ${searchResults},
recipesByCuisine: ${recipesByCuisine},
quickRecipes: ${quickRecipes},
popularRecipes: ${popularRecipes}
    ''';
  }
}
