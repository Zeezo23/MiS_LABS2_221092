import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CategoryCard extends StatelessWidget {
  final String name;
  final String imageUrl;
  final String description;
  final VoidCallback onTap;

  CategoryCard({
    required this.name,
    required this.imageUrl,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(10),
      child: ListTile(
        onTap: onTap,
        leading: CachedNetworkImage(
          imageUrl: imageUrl,
          width: 60,
          height: 60,
        ),
        title: Text(name),
        subtitle: Text(
          description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
