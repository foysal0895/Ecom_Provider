import 'package:ecom_craftybey/app/asset_path.dart';
import 'package:ecom_craftybey/app/constants.dart';
import 'package:ecom_craftybey/features/shared/widgets/inc_dec_button.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/providers/main_nav_holder_provider.dart';
import '../widgets/cart_item.dart';
import '../widgets/total_price_and_checkout_section.dart';

class CartScreens extends StatefulWidget {
  const CartScreens({super.key});

  @override
  State<CartScreens> createState() => _CartScreensState();
}

class _CartScreensState extends State<CartScreens> {
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_,_)=>_backToHome,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Cart"),
          leading: IconButton(onPressed:_backToHome, icon: Icon(Icons.arrow_back_ios)),
        ),
        body: Column(
          children: [
            Expanded(child:ListView.separated(
              itemCount:4,
                itemBuilder:(context,index){
                return CardItem();
                },
                separatorBuilder:(context,index){
                return SizedBox(height: 4,);
                },

            )),
            TotalPriceAndCheckOutSection(),
          ],
        ),
      ),
    );
  }
  void _backToHome(){
    context.read<MainNavHolderProvider>().backToHome();
  }
}




