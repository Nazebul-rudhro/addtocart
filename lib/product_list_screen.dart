import 'package:add_cart/product_list_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_list_screen.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return ProductListScreenState();
  }
}

class ProductListScreenState extends State<ProductListScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Product"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Consumer<ProductListProvider>(
              builder: (BuildContext context, ProductListProvider value, Widget? child) {
                return InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> CartListScreen()));
                  },
                  child: Badge(
                    label: Text(value.itemcount.toString()),
                    child: const Icon(Icons.add_shopping_cart),
                    
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<ProductListProvider>(
          builder: (BuildContext context, ProductListProvider value, _) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: value.productList.length,
              itemBuilder: (context, index) {

                final product = value.productList[index];
                final alReadyCart = context.read<ProductListProvider>().isAlreadyAdded(product.id);

                return Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Image.network(product.imageUrl, height: 75),
                        Text(product.name),
                        Text('\$${product.price}'),

                        TextButton(
                          onPressed: () {
                            if (alReadyCart) {
                              context.read<ProductListProvider>().removeFromCart(product.id);
                            } else {
                              context.read<ProductListProvider>().addToCart(product);
                            }
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.white,
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                          ),
                          child: Text(alReadyCart ? "Remove" : "Add to Cart"),
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
