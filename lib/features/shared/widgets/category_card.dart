import 'package:ecom_craftybey/features/category/data/models/category_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../app/app_colors.dart';
import '../../products/presentation/screens/product_list_by_category.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.categoryModel});

  final CategoryModel categoryModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          ProductListByCategoryScreen.name,
          arguments: {
            'categoryId': categoryModel.id,
            'categoryName': categoryModel.title,
          },
        );
      },
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.themeColor.withAlpha(80),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.network(
              categoryModel.icon,
              width: 48,
              height: 48,
              errorBuilder: (_, _, _) {
                return Icon(Icons.error_outline, size: 48, color: Colors.grey);
              },
            ),
          ),
          Text(categoryModel.title),
        ],
      ),
    );
  }
}
