import 'package:flutter/material.dart';
import 'package:justlearning/cart_button.dart';
import 'package:justlearning/cart_list_item.dart';
import 'package:justlearning/cart_page.dart';
import 'package:justlearning/products_page.dart';
import 'package:justlearning/product_list_item.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final Map<String, CartListItem> cartItemMap = {};

  @override
  Widget build(BuildContext context) {
    final totalCount = cartItemMap.values.fold<int>(
      0,
      (previousValue, element) => previousValue + element.quantity,
    );

    return Stack(
      children: [
        ProductsPage(onAddToCart: addToCart),
        Positioned(
          bottom: 16,
          right: 16,
          child: GestureDetector(
            onTap: openCart,
            child: CartButton(count: totalCount),
          ),
        ),
      ],
    );
  }

  void addToCart(ProductListItem item) {
    CartListItem? existingItem = cartItemMap[item.id];
    if (existingItem != null) {
      existingItem = CartListItem(
        product: existingItem.product,
        quantity: existingItem.quantity + 1,
      );
      cartItemMap[item.id] = existingItem;
      setState(() {});
    } else {
      setState(() {
        final cartItem = CartListItem(product: item, quantity: 1);
        cartItemMap[item.id] = cartItem;
      });
    }
  }

  void removeFromCart(CartListItem item) {
    CartListItem? existingItem = cartItemMap[item.product.id];
    if (existingItem != null) {
      existingItem = CartListItem(
        product: existingItem.product,
        quantity: existingItem.quantity - 1,
      );
      cartItemMap[item.product.id] = existingItem;
      setState(() {});
    } else {
      cartItemMap.remove(item.product.id);
      setState(() {});
    }
  }

  void openCart() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CartPage(
          items: cartItemMap.values.toList(),
          onAddToCart: (item) {
            addToCart(item.product);
          },
          onRemoveFromCart: removeFromCart,
        ),
      ),
    );
  }
}
