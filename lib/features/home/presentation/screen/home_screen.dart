import 'package:ecom_craftybey/features/home/presentation/provider/home_slider_provider.dart';
import 'package:ecom_craftybey/features/home/presentation/widgets/home_carousel_slider.dart';
import 'package:ecom_craftybey/features/home/presentation/widgets/product_search_bar.dart';
import 'package:ecom_craftybey/features/products/presentation/providers/product_providers.dart';
import 'package:ecom_craftybey/features/shared/providers/main_nav_holder_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/widgets/product_card.dart';
import '../widgets/home_category_section.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              spacing: 16,
              children: [
                const ProductSearchBar(),
                Consumer<HomeSlidersProvider>(
                  builder: (context, homeSliderProvider, _) {
                    if (homeSliderProvider.getSlidersInProgress) {
                      return const SizedBox(
                        height: 180,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return HomeCarouselSlider(sliders: homeSliderProvider.sliders);
                  },
                ),
                SectionHeader(
                  headerText: 'All Category',
                  onTapSeeAll: () {
                    context.read<MainNavHolderProvider>().navigateToCategory();
                  },
                ),
                const HomeCategorySection(),
                SectionHeader(
                  headerText: 'Popular',
                  onTapSeeAll: () {
                    context.read<MainNavHolderProvider>().navigateToCategory();
                  },
                ),
                Consumer<ProductListProvider>(
                  builder: (context, productListProvider, _) {
                    if (productListProvider.isInitialLoading) {
                      return const SizedBox(
                        height: 160,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: productListProvider.productList
                            .map(
                              (product) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: ProductCard(productModel: product),
                              ),
                            )
                            .toList(),
                      ),
                    );
                  },
                ),
                SectionHeader(
                  headerText: 'Special',
                  onTapSeeAll: () {
                    context.read<MainNavHolderProvider>().navigateToCategory();
                  },
                ),
                Consumer<ProductListProvider>(
                  builder: (context, productListProvider, _) {
                    if (productListProvider.isInitialLoading) {
                      return const SizedBox(
                        height: 160,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: productListProvider.productList.reversed
                            .map(
                              (product) => Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: ProductCard(productModel: product),
                              ),
                            )
                            .toList(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
