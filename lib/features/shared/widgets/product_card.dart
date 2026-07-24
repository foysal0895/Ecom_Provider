import 'package:ecom_craftybey/features/shared/data/model/product_models.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../app/app_colors.dart';
import '../../../app/asset_path.dart';
import '../../products/presentation/screens/product_details_screens.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key, required this.productModel,
  });
final ProductModel productModel;
  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: (){
        Navigator.pushNamed(context, ProductDetailsScreen.name,
            arguments:productModel.id);
      },
      child: Card(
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
                child: Image.network(
                  getProductPhoto(productModel.photos),
                  errorBuilder: (context, error, stackTrace) =>
                      Image.asset(AssetPaths.dummyPng),

                  fit: BoxFit.cover,
                ),
              ),
               Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 8.0, vertical: 4.0),
                child: Text(
                  productModel.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 8.0, vertical: 4.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Text('\$${productModel.price}'),
                    Row(
                      children:[
                        Icon(Icons.star, size: 16, color: Colors.amber),
                        SizedBox(width: 2),
                        Text("${productModel.rating}", style: TextStyle(fontSize: 12)),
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
      ),
    );
  }
  // backend thake list of photo astese but ami akta photo show korabo
  String getProductPhoto(List<String>photos){
    if(photos.isEmpty){
      return '';
    }else{
      return photos.first;
    }
  }
}