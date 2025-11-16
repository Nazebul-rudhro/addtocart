import 'package:add_cart/product_list_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartListScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return CartListScreenState();
  }
}

class CartListScreenState extends State<CartListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add To Cart List")),
      body: Consumer<ProductListProvider>(
        builder: (BuildContext context, ProductListProvider, Widget? child) {
          return ListView.builder(
              itemCount: ProductListProvider.CartProductList.length,
              itemBuilder: (context, index) {

                return ListTile(
                  title: Text(ProductListProvider.CartProductList[index].name),
                  trailing: IconButton(onPressed: (){
                   ProductListProvider.removeFromCart(ProductListProvider.CartProductList[index].id);
                  }, icon: Icon(Icons.delete)),
                );
          });
        },
      ),
    );
  }
}
