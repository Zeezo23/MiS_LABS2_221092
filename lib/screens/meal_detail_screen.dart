import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  MealDetailScreen({required this.mealId});

  @override
  _MealDetailScreenState createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  MealDetail? meal;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  void loadMeal() async {
    meal = await ApiService.fetchMealDetail(widget.mealId);
    setState(() {});
  }

  void openYoutube() async {
    if (await canLaunchUrl(Uri.parse(meal!.youtube))) {
      await launchUrl(Uri.parse(meal!.youtube));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (meal == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(meal!.name)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal!.imageUrl),
            SizedBox(height: 10),
            Text(
              "Instructions",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(meal!.instructions),
            SizedBox(height: 20),
            Text(
              "Ingredients",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ...meal!.ingredients.map((i) => Text("- $i")),
            SizedBox(height: 20),
            if (meal!.youtube.isNotEmpty)
              ElevatedButton(
                onPressed: openYoutube,
                child: Text("Watch on YouTube"),
              ),
          ],
        ),
      ),
    );
  }
}
