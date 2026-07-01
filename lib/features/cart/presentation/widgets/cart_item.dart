import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../app/asset_path.dart';
import '../../../../app/constants.dart';
import '../../../shared/widgets/inc_dec_button.dart';

class CardItem extends StatelessWidget {
  const CardItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(

      child: Row(
        children: [
          Image.asset(AssetPaths.dummyPng,width: 100,),
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("New year Special Shoe",style: TextStyle(
                              fontSize:16,fontWeight: .w500
                          ),),
                          Text('color:red,size x')
                        ],
                      ),
                    ),
                    IconButton(onPressed: (){}, icon:Icon(Icons.delete_outline),)
                  ],
                ),
                const SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${Constants.takaSign}1000,000,00",),
                    IncrementDecrementButton(),

                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}