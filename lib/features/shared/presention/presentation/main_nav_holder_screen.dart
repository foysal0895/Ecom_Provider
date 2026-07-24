import 'package:ecom_craftybey/app/app_colors.dart';
import 'package:ecom_craftybey/features/cart/presentation/screens/cart_screens.dart';
import 'package:ecom_craftybey/features/category/presentation/provider/category_provider.dart';
import 'package:ecom_craftybey/features/shared/providers/main_nav_holder_provider.dart';
import 'package:ecom_craftybey/features/category/presentation/screens/category_screen.dart';
import 'package:ecom_craftybey/features/home/presentation/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../home/presentation/provider/home_slider_provider.dart';
import '../../../wishlist/presentation/screens/wish_list.dart';

class MainNavHolderScreen extends StatefulWidget {
  const MainNavHolderScreen({super.key});

  static const String name = '/main_nav_holder_screen';

  @override
  State<MainNavHolderScreen> createState() => _MainNavHolderScreenState();
}

class _MainNavHolderScreenState extends State<MainNavHolderScreen> {

  final List<Widget> _screen=[
    HomeScreen(),
    CategoryScreen(),
    CartScreen(),
    WishlistScreen(),
  ];


  final HomeSlidersProvider _homeSliderProvider=HomeSlidersProvider();
  final CategoryListProvider _categoryListProvider = CategoryListProvider();

  @override
  void initState() {
    _homeSliderProvider.getSliders();
    _categoryListProvider.getCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _homeSliderProvider),
        ChangeNotifierProvider.value(value: _categoryListProvider),
      ],
      child: Consumer<MainNavHolderProvider>(
        builder: (context,mainNavHolderProvider,_) {
          return Scaffold(
            body:_screen[mainNavHolderProvider.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: mainNavHolderProvider.currentIndex,
              unselectedItemColor: Colors.grey,
              selectedItemColor: AppColors.themeColor,
             showUnselectedLabels: true,
              onTap: (int index){
                mainNavHolderProvider.changeIndex(index);
              },
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.dashboard), label: 'Category'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.shopping_cart), label: 'Carts'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.favorite), label: 'Wishlist'),
              ],
            ),
          );
        }
      ),
    );
  }
}
