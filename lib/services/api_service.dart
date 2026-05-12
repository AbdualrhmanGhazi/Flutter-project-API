import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/recipe_model.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com';

  Future<List<RecipeModel>> fetchRecipes({int limit = 50}) async {
    final uri = Uri.parse('$baseUrl/recipes?limit=$limit');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);

      // Handle cases where 'recipes' might be missing or null
      final List data = body['recipes'] ?? [];

      // Convert each JSON object in the list to a RecipeModel instance
      return data.map((json) => RecipeModel.fromJson(json)).toList();
    }

    throw Exception('Failed to fetch recipes: ${response.statusCode}');
  }

// Search for recipes by name
  Future<List<RecipeModel>> searchRecipes(String query) async {
    final uri = Uri.parse('$baseUrl/recipes/search?q=$query');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = jsonDecode(response.body);
      final List data = body['recipes'] ?? [];
      return data.map((json) => RecipeModel.fromJson(json)).toList();
    }

    throw Exception('Failed to search recipes: ${response.statusCode}');
  }

// Get recipe details by ID
  Future<RecipeModel> getRecipeDetails(int id) async {
    final uri = Uri.parse('$baseUrl/recipes/$id');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return RecipeModel.fromJson(jsonDecode(response.body));
    }

    throw Exception('Failed to get recipe details: ${response.statusCode}');
  }
}
