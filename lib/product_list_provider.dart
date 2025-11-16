import 'package:add_cart/product.dart';
import 'package:flutter/widgets.dart';

class ProductListProvider extends ChangeNotifier {

  final List<Product> _productList = [
    Product(
      id: 1,
      name: "Iphone 11",
      price: 100000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 2,
      name: "Iphone 12",
      price: 103000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 3,
      name: "Iphone 13",
      price: 105000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 4,
      name: "Iphone 14",
      price: 106000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 5,
      name: "Iphone 15",
      price: 100000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 6,
      name: "Iphone 16",
      price: 103000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 7,
      name: "Iphone 17",
      price: 105000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
    Product(
      id: 8,
      name: "Iphone 18",
      price: 106000,
      imageUrl: "https://fdn2.gsmarena.com/vv/bigpic/apple-iphone-16.jpg",
    ),
  ];

  final List<Product> _cartProductList = [];

  List<Product> get productList => _productList;
  List<Product> get CartProductList => _cartProductList;

  int get itemcount => _cartProductList.length;

  void addToCart(Product p) {
    for (Product product in _cartProductList) {
      if (product.id == p.id) {
        return;
      }
    }
    _cartProductList.add(p);
    notifyListeners();
  }

  bool isAlreadyAdded(int id) {
    return _cartProductList.any((e) => e.id == id);
  }

  void removeFromCart(int id) {
    _cartProductList.removeWhere((e) => e.id == id);
    notifyListeners();
  }
}
