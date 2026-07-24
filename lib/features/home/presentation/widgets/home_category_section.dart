import 'package:ecom_craftybey/features/category/presentation/provider/category_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_colors.dart';
import '../../../shared/widgets/category_card.dart';

class HomeCategorySection extends StatelessWidget {
  const HomeCategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CategoryListProvider>(
      builder: (context, categoryListProvider, _) {
        if (categoryListProvider.isInitialLoading) {
          return SizedBox(
            height: 110,
            child: Center(child: CircularProgressIndicator()),
          );
        }
        return SizedBox(
          height: 110,
          child: ListView.separated(
            itemCount: categoryListProvider.categoriesList.length > 10
                ? 10
                : categoryListProvider.categoriesList.length,

            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return CategoryCard(
                categoryModel: categoryListProvider.categoriesList[index],
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(width: 8);
            },
          ),
        );
      },
    );
  }
}
