import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal_summary.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  static Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse("$baseUrl/categories.php"));
    final data = json.decode(response.body);

    return (data["categories"] as List)
        .map((e) => Category.fromJson(e))
        .toList();
  }

  static Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final response =
    await http.get(Uri.parse("$baseUrl/filter.php?c=$category"));
    final data = json.decode(response.body);

    return (data["meals"] as List)
        .map((e) => MealSummary.fromJson(e))
        .toList();
  }

  static Future<List<MealSummary>> searchMeals(String query) async {
    final response =
    await http.get(Uri.parse("$baseUrl/search.php?s=$query"));
    final data = json.decode(response.body);

    if (data["meals"] == null) return [];

    return (data["meals"] as List)
        .map((e) => MealSummary.fromJson(e))
        .toList();
  }

  static Future<MealDetail> fetchMealDetail(String id) async {
    final response = await http.get(Uri.parse("$baseUrl/lookup.php?i=$id"));
    final data = json.decode(response.body);

    return MealDetail.fromJson(data["meals"][0]);
  }

  static Future<MealDetail> fetchRandomMeal() async {
    final response = await http.get(Uri.parse("$baseUrl/random.php"));
    final data = json.decode(response.body);

    return MealDetail.fromJson(data["meals"][0]);
  }
}
