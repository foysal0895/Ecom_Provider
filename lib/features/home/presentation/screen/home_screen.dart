
import 'package:ecom_craftybey/features/home/presentation/provider/home_slider_provider.dart';
import 'package:ecom_craftybey/features/home/presentation/widgets/home_carousel_slider.dart';
import 'package:ecom_craftybey/features/home/presentation/widgets/product_search_bar.dart';
import 'package:ecom_craftybey/features/shared/providers/main_nav_holder_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/widgets/product_card.dart';
import '../widgets/home_app_bar.dart';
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
      appBar: HomeAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            spacing: 16,
            children: [
              ProductSearchBar(),
              Consumer<HomeSlidersProvider>(
                builder: (context,homeSliderProvider,_) {
                  if(homeSliderProvider.getSlidersInProgress){
                    return SizedBox(
                        height: 180,
                        child: Center(child: CircularProgressIndicator()));
                  }
                  return HomeCarouselSlider(sliders: homeSliderProvider.sliders);
                }
              ),
              SectionHeader(
                headerText: 'All Category',
                onTapSeeAll: () {
                  context.read<MainNavHolderProvider>().navigateToCategory();
                },
              ),
              HomeCategorySection(),
              SectionHeader(
                headerText: 'Popular',
                onTapSeeAll: () {
                  context.read<MainNavHolderProvider>().navigateToCategory();
                },
              ),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                 // children: [1, 2, 3, 4, 5].map((e) => ProductCard()).toList(),
                ),
              ),
              SectionHeader(
                headerText: 'Special',
                onTapSeeAll: () {
                  context.read<MainNavHolderProvider>().navigateToCategory();
                },
              ),
              SingleChildScrollView(
                scrollDirection: .horizontal,
                child: Row(
                 // children: [1, 2, 3, 4, 5].map((e) => ProductCard()).toList(),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
