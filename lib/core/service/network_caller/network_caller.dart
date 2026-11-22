import 'dart:ui';
import 'package:logger/logger.dart';

import 'demo_data.dart';
import 'network_response.dart';

class NetworkCaller {
  final Logger _logger = Logger();

  final Map<String, String> Function() headers;
  final VoidCallback onUnauthorized;

  NetworkCaller({required this.headers, required this.onUnauthorized});

  // Get
  Future<NetworkResponse> getRequest(String url) async {
    await Future.delayed(const Duration(milliseconds: 300));
    Map<String, dynamic> demoBody;

    if (url.contains('slides')) {
      demoBody = DemoData.getSlidersResponse();
    } else if (url.contains('categories')) {
      demoBody = DemoData.getCategoriesResponse();
    } else if (url.contains('products/id/')) {
      String productId = url.split('products/id/').last;
      demoBody = DemoData.getProductDetailsResponse(productId);
    } else if (url.contains('products')) {
      demoBody = DemoData.getProductsResponse();
    } else if (url.contains('cart')) {
      demoBody = DemoData.getCartResponse();
    } else if (url.contains('wishlist')) {
      demoBody = DemoData.getWishlistResponse();
    } else {
      demoBody = {'msg': 'success', 'data': {}};
    }

    return NetworkResponse(
      isSuccess: true,
      statusCode: 200,
      body: demoBody,
    );
  }

  // Post
  Future<NetworkResponse> postRequest(
    String url, {
    Map<String, dynamic>? body,
    bool isFromLogin = false,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    Map<String, dynamic> demoBody;

    if (url.contains('cart')) {
      demoBody = DemoData.addToCart(body);
    } else if (url.contains('auth')) {
      demoBody = DemoData.getAuthSuccessResponse();
    } else {
      demoBody = {'msg': 'success', 'data': {}};
    }

    return NetworkResponse(
      isSuccess: true,
      statusCode: 200,
      body: demoBody,
    );
  }

  void _logRequest(
    String url, {
    Map<String, dynamic>? requestBody,
    Map<String, String>? headers,
  }) {
    _logger.d('''URL => $url
    Headers => $headers
    RequestBody => $requestBody
    ''');
  }
}
