import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tripora/core/widgets/primary_button.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../checkout/checkout_screen.dart';
import 'cubit/shop_cubit.dart';
import 'cubit/shop_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int selectedIndex=2;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width >= 600;

    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: BlocBuilder<ShopCubit, ShopState>(
        builder: (context, state) {
          if (state.cartItems.isEmpty) {
            return const Center(child: Text('Your cart is empty'));
          }
          return Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: isTablet ? 850 : size.width,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.all(
                        size.width * (isTablet ? 0.04 : 0.05),
                      ),
                      itemCount: state.cartItems.length,
                      separatorBuilder: (_, __) => const Divider(),
                      itemBuilder: (context, index) {
                        final item = state.cartItems[index];
                        return Row(
                          children: [
                            Container(
                              width: isTablet ? 90 : 68,
                              height: isTablet ? 90 : 68,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5E5E5),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.fastfood,
                                color: Color(0xFFB5262B),
                                size: 32,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.food.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    '₹${item.food.price.toStringAsFixed(0)}',
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () => context
                                            .read<ShopCubit>()
                                            .decreaseQuantity(item.food),
                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                        ),
                                      ),
                                      Text('${item.quantity}'),
                                      IconButton(
                                        onPressed: () => context
                                            .read<ShopCubit>()
                                            .increaseQuantity(item.food),
                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                IconButton(
                                  onPressed: () => context
                                      .read<ShopCubit>()
                                      .removeFromCart(item.food),
                                  icon: const Icon(Icons.close),
                                ),
                                Text(
                                  '₹${item.total.toStringAsFixed(0)}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(
                      size.width * (isTablet ? 0.04 : 0.05),
                    ),
                    child: Column(
                      children: [
                        _summaryRow('Subtotal', state.subtotal),
                        _summaryRow('Delivery fee', state.deliveryFee),
                        const Divider(height: 24),
                        _summaryRow('Total', state.total, bold: true),
                        const SizedBox(height: 16),
                        PrimaryButton(
                          text: 'Checkout',
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CheckoutScreen(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
        bottomNavigationBar: ClipRRect(
            borderRadius: BorderRadius.only(topLeft:Radius.circular(50),topRight:Radius.circular(50)),
            child: BottomNavigationBar(
                backgroundColor: Colors.white,
                onTap:(val){
                  setState(() {
                    selectedIndex=val;
                  });
                },
                selectedItemColor: AppColors.darkRed,
                unselectedItemColor: Colors.grey,
                currentIndex: selectedIndex,
                type: BottomNavigationBarType.fixed,
                elevation: 15,
                items:[
                  BottomNavigationBarItem(icon:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.home,size:30),
                  ),label:"Home",),
                  BottomNavigationBarItem(icon:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton(
                      onPressed: (){
                        context.go(AppRouter.saved);
                      },
                      icon: Icon(Icons.favorite,size:30),
                    ),
                  ),label:"Saved"),
                  BottomNavigationBarItem(icon:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton(
                      onPressed: (){
                        context.go(AppRouter.cart);
                      },
                      icon: Icon(Icons.shopping_cart,size:30),
                    ),
                  ),label:"Cart"),
                  BottomNavigationBarItem(icon:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: IconButton(
                      onPressed: (){
                        context.go(AppRouter.profile);
                      },
                      icon: Icon(Icons.person,size:30),
                    ),
                  ),label:"Profile")
                ]
            )),
        extendBody: true
    );
  }

  Widget _summaryRow(String title, double value, {bool bold = false}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            Text(
              '₹${value.toStringAsFixed(0)}',
              style: TextStyle(
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      );
}