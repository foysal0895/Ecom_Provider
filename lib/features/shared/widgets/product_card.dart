import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../app/app_colors.dart';
import '../../../app/asset_path.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 140,
              height: 120,
              color: AppColors.themeColor.withAlpha(50),
              child: Image.asset(
                AssetPaths.dummyPng,
                fit: BoxFit.cover,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: 8.0, vertical: 4.0),
              child: Text(
                "Title of Product",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8.0, vertical: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("\$100"),
                  Row(
                    children: const [
                      Icon(Icons.star, size: 16, color: Colors.amber),
                      SizedBox(width: 2),
                      Text("4.8", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Container(
                    padding: .all(2),
                    decoration: BoxDecoration(
                      borderRadius: .circular(4),
                      color: AppColors.themeColor,
                    ),
                    child: Icon(Icons.favorite, color:Colors.white,
                        size:18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}