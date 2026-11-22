class DemoData {
  static final List<Map<String, dynamic>> _sliders = [
    {
      '_id': 'slide_1',
      'photo_url':
          'https://images.unsplash.com/photo-1607082348824-0a96f2a4b9da?w=800&q=80',
      'description': 'Special Electronics Offer - Up to 50% Off',
      'product': 'prod_1',
      'brand': 'Apple',
      'category': 'Electronics',
    },
    {
      '_id': 'slide_2',
      'photo_url':
          'https://images.unsplash.com/photo-1483985988355-763728e1935b?w=800&q=80',
      'description': 'Exclusive Summer Fashion Collection 2025',
      'product': 'prod_2',
      'brand': 'Nike',
      'category': 'Fashion',
    },
    {
      '_id': 'slide_3',
      'photo_url':
          'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=800&q=80',
      'description': 'Smart Watches & Accessories Best Deals',
      'product': 'prod_3',
      'brand': 'Samsung',
      'category': 'Gadgets',
    },
  ];

  static final List<Map<String, dynamic>> _categories = [
    {
      '_id': 'cat_1',
      'title': 'Electronics',
      'icon': 'https://img.icons8.com/fluency/96/laptop.png',
    },
    {
      '_id': 'cat_2',
      'title': 'Fashion',
      'icon': 'https://img.icons8.com/fluency/96/t-shirt.png',
    },
    {
      '_id': 'cat_3',
      'title': 'Shoes',
      'icon': 'https://img.icons8.com/fluency/96/running-shoes.png',
    },
    {
      '_id': 'cat_4',
      'title': 'Gadgets',
      'icon': 'https://img.icons8.com/fluency/96/smart-watch.png',
    },
    {
      '_id': 'cat_5',
      'title': 'Home',
      'icon': 'https://img.icons8.com/fluency/96/home.png',
    },
    {
      '_id': 'cat_6',
      'title': 'Fitness',
      'icon': 'https://img.icons8.com/fluency/96/dumbbells.png',
    },
    {
      '_id': 'cat_7',
      'title': 'Beauty',
      'icon': 'https://img.icons8.com/fluency/96/lipstick.png',
    },
    {
      '_id': 'cat_8',
      'title': 'Books',
      'icon': 'https://img.icons8.com/fluency/96/book.png',
    },
  ];

  static final List<Map<String, dynamic>> _products = [
    {
      '_id': 'prod_1',
      'title': 'iPhone 15 Pro Max 256GB',
      'photos': [
        'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&q=80',
        'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=600&q=80',
        'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=600&q=80',
      ],
      'current_price': 1299,
      'quantity': 10,
      'category_id': 'cat_1',
    },
    {
      '_id': 'prod_2',
      'title': 'Nike Air Max 270 Sneakers',
      'photos': [
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
        'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=600&q=80',
      ],
      'current_price': 160,
      'quantity': 25,
      'category_id': 'cat_3',
    },
    {
      '_id': 'prod_3',
      'title': 'Samsung Galaxy Watch 6 Pro',
      'photos': [
        'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=600&q=80',
      ],
      'current_price': 349,
      'quantity': 15,
      'category_id': 'cat_4',
    },
    {
      '_id': 'prod_4',
      'title': 'Sony WH-1000XM5 Headphone',
      'photos': [
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80',
      ],
      'current_price': 399,
      'quantity': 20,
      'category_id': 'cat_1',
    },
    {
      '_id': 'prod_5',
      'title': 'MacBook Pro M3 14-inch',
      'photos': [
        'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&q=80',
      ],
      'current_price': 1999,
      'quantity': 8,
      'category_id': 'cat_1',
    },
    {
      '_id': 'prod_6',
      'title': 'Adidas Ultraboost Light Shoes',
      'photos': [
        'https://images.unsplash.com/photo-1584735935682-2f2b69dff9d2?w=600&q=80',
      ],
      'current_price': 180,
      'quantity': 30,
      'category_id': 'cat_3',
    },
    {
      '_id': 'prod_7',
      'title': 'Leather Travel Backpack',
      'photos': [
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
      ],
      'current_price': 95,
      'quantity': 18,
      'category_id': 'cat_2',
    },
    {
      '_id': 'prod_8',
      'title': 'Classic Chronograph Watch',
      'photos': [
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
      ],
      'current_price': 220,
      'quantity': 12,
      'category_id': 'cat_4',
    },
  ];

  static final List<Map<String, dynamic>> _cartItems = [
    {
      '_id': 'cart_item_1',
      'product': {
        '_id': 'prod_2',
        'title': 'Nike Air Max 270 Sneakers',
        'photos': [
          'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
        ],
        'current_price': 160,
        'quantity': 25,
      },
      'quantity': 1,
      'color': 'Red',
      'size': 'XL',
    },
    {
      '_id': 'cart_item_2',
      'product': {
        '_id': 'prod_4',
        'title': 'Sony WH-1000XM5 Headphone',
        'photos': [
          'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80',
        ],
        'current_price': 399,
        'quantity': 20,
      },
      'quantity': 1,
      'color': 'Black',
      'size': 'M',
    },
  ];

  static final List<Map<String, dynamic>> _wishlistItems = [
    {
      '_id': 'wish_1',
      'product': {
        '_id': 'prod_1',
        'title': 'iPhone 15 Pro Max 256GB',
        'photos': [
          'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600&q=80',
        ],
        'current_price': 1299,
        'quantity': 10,
      },
    },
    {
      '_id': 'wish_2',
      'product': {
        '_id': 'prod_3',
        'title': 'Samsung Galaxy Watch 6 Pro',
        'photos': [
          'https://images.unsplash.com/photo-1546868871-7041f2a55e12?w=600&q=80',
        ],
        'current_price': 349,
        'quantity': 15,
      },
    },
    {
      '_id': 'wish_3',
      'product': {
        '_id': 'prod_5',
        'title': 'MacBook Pro M3 14-inch',
        'photos': [
          'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600&q=80',
        ],
        'current_price': 1999,
        'quantity': 8,
      },
    },
  ];

  static Map<String, dynamic> getSlidersResponse() {
    return {
      'msg': 'success',
      'data': {
        'results': _sliders,
      },
    };
  }

  static Map<String, dynamic> getCategoriesResponse() {
    return {
      'msg': 'success',
      'data': {
        'last_page': 1,
        'results': _categories,
      },
    };
  }

  static Map<String, dynamic> getProductsResponse() {
    return {
      'msg': 'success',
      'data': {
        'last_page': 1,
        'results': _products,
      },
    };
  }

  static Map<String, dynamic> getProductDetailsResponse(String productId) {
    final product = _products.firstWhere(
      (p) => p['_id'] == productId,
      orElse: () => _products.first,
    );

    return {
      'msg': 'success',
      'data': {
        '_id': product['_id'],
        'title': product['title'],
        'slug': product['title'].toString().toLowerCase().replaceAll(' ', '-'),
        'description':
            'Experience unmatched quality with ${product['title']}. Features premium design, long battery life, high durability, and 1-year official warranty with fast free delivery.',
        'photos': product['photos'],
        'colors': ['Red', 'Blue', 'Black', 'Silver'],
        'sizes': ['S', 'M', 'L', 'XL'],
        'current_price': product['current_price'],
        'quantity': product['quantity'],
        'rating': 4.9,
      },
    };
  }

  static Map<String, dynamic> getCartResponse() {
    return {
      'msg': 'success',
      'data': {
        'results': _cartItems,
      },
    };
  }

  static Map<String, dynamic> getWishlistResponse() {
    return {
      'msg': 'success',
      'data': {
        'last_page': 1,
        'results': _wishlistItems,
      },
    };
  }

  static Map<String, dynamic> addToCart(Map<String, dynamic>? body) {
    if (body != null) {
      final productId = body['product_id'] ?? body['productId'] ?? 'prod_1';
      final product = _products.firstWhere(
        (p) => p['_id'] == productId,
        orElse: () => _products.first,
      );

      _cartItems.add({
        '_id': 'cart_item_${DateTime.now().millisecondsSinceEpoch}',
        'product': {
          '_id': product['_id'],
          'title': product['title'],
          'photos': product['photos'],
          'current_price': product['current_price'],
          'quantity': product['quantity'],
        },
        'quantity': body['quantity'] ?? 1,
        'color': body['color'] ?? 'Black',
        'size': body['size'] ?? 'M',
      });
    }

    return {
      'msg': 'success',
      'data': {
        'message': 'Product added to cart successfully',
      },
    };
  }

  static Map<String, dynamic> getAuthSuccessResponse() {
    return {
      'msg': 'success',
      'data': {
        'token': 'demo_jwt_token_sample_12345',
        'user': {
          '_id': 'user_demo_101',
          'first_name': 'Demo',
          'last_name': 'Client',
          'email': 'demo@craftybay.com',
          'city': 'Dhaka',
        },
      },
    };
  }
}
