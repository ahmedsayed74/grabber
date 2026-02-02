import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';
import 'package:grabber/cubit/cartcubit/cart_cubit.dart';
import 'package:grabber/cubit/cartcubit/cart_state.dart';
import 'package:grabber/cubit/quantitycubit/quantitycubit.dart';
import 'package:grabber/cubit/quantitycubit/quantitystate.dart';
import 'package:grabber/features/cart/widgets/counter_quantity_widget.dart';
import 'package:grabber/features/cart/widgets/total_quantity_widget.dart';

class CartView extends StatelessWidget {
  const CartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.kSecondaryColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Grabber',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.kPrimaryColor,
                fontFamily: AppStrings.kfontFamily,
              ),
            ),
            Icon(
              Icons.shopping_bag,
              color: AppColors.kPrimaryColor,
              size: 30.sp,
            ),
          ],
        ),
      ),
      body: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state is CartUpdate && state.cartItem.isNotEmpty) {
            return ListView.builder(
              itemCount: state.cartItem.length,
              itemBuilder: (context, index) {
                final product = state.cartItem[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ).r,
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 200.h,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15).r,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withValues(alpha: 0.3),
                              blurRadius: 14.r,
                              offset: Offset(0, 5.h),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16).r,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                product.image,
                                width: 90.w,
                                height: 90.h,
                              ),
                              Gap(20.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    product.title,
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Gap(20.w),
                                  Text(
                                    '\$${product.price}',
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              Spacer(),

                              // Count Product
                              CounterQuantityWidget(product: product),
                            ],
                          ),
                        ),
                      ),

                      // Remove From Cart
                      Positioned(
                        top: 10.h,
                        right: 20.w,
                        child: BlocBuilder<CartCubit, CartState>(
                          builder: (context, state) {
                            final cubit = context.read<CartCubit>();
                            return GestureDetector(
                              onTap: () {
                                cubit.removeFromCart(product);
                              },
                              child: Icon(
                                Icons.delete_forever,
                                color: Colors.red,
                                size: 30.w,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return Center(
            child: Text(
              'No Products in Cart',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.kPrimaryColor,
              ),
            ),
          );
        },
      ),

      bottomNavigationBar: BlocBuilder<QuantityCubit, QuantityState>(
        builder: (context, state) {
          final cartItems = context.watch<CartCubit>().items;
          final total = context.read<QuantityCubit>().total(cartItems);
          return TotalQuantityWidget(totalPrice: total.toString());
        },
      ),
    );
  }
}
