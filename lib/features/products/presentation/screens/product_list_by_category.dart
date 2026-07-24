import 'package:ecom_craftybey/features/products/presentation/providers/product_providers.dart';
import 'package:ecom_craftybey/features/shared/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductListByCategoryScreen extends StatefulWidget {
  const ProductListByCategoryScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
  });

  static const String name = '/product_list_by_category';

  final String categoryId;
  final String categoryName;

  @override
  State<ProductListByCategoryScreen> createState() =>
      _ProductListByCategoryScreenState();
}

class _ProductListByCategoryScreenState
    extends State<ProductListByCategoryScreen> {
  final ScrollController _scrollController = ScrollController();
  final ProductListProvider _productListProvider = ProductListProvider();

  @override
  void initState() {
    super.initState();
    _productListProvider.getProductData();
    _scrollController.addListener(_loadMore);
  }

  void _loadMore() {
    if ((_productListProvider.isLoading == false) &&
        _scrollController.position.extentBefore < 300) {
      _productListProvider.getProductData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _productListProvider,
      child: Scaffold(
        appBar: AppBar(title: Text(widget.categoryName)),
        body: Consumer<ProductListProvider>(
          builder: (context, productListProvider, _) {
            if (productListProvider.isInitialLoading) {
              return Center(child: CircularProgressIndicator());
            }
            return Column(
              children: [
                Expanded(
                  child: GridView.builder(
                    controller: _scrollController,
                    itemCount: productListProvider.productList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) {
                      return FittedBox(
                        child: ProductCard(
                          productModel: productListProvider.productList[index],
                        ),
                      );
                    },
                  ),
                ),
                if (productListProvider.isLoadingMore)
                  LinearProgressIndicator(),
              ],
            );
          },
        ),
      ),
    );
  }
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
