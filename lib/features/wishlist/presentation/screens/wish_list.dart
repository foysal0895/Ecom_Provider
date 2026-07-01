import 'package:ecom_craftybey/features/shared/providers/main_nav_holder_provider.dart';
import 'package:ecom_craftybey/features/shared/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});
static const String name ="/wish_list_screen";
  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_,_)=>_backToHome(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Wish List"),
          leading: IconButton(onPressed: (){
            _backToHome();
          }, icon: Icon(Icons.arrow_back_ios)),
        ),
        body: GridView.builder(
          itemCount: 9,
            gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount:3,
              mainAxisSpacing: 8
            ),
            itemBuilder: (context,index){
              return FittedBox(child: ProductCard());
            }
        ),
      ),
    );
  }
  void _backToHome(){
    context.read<MainNavHolderProvider>().backToHome();
  }
}
