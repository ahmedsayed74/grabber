import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';
import 'package:grabber/cubit/cartcubit/cart_cubit.dart';
import 'package:grabber/cubit/cartcubit/cart_state.dart';
import 'package:grabber/cubit/favcubit/favorite_cubit.dart';
import 'package:grabber/cubit/favcubit/favorite_state.dart';
import 'package:grabber/cubit/quantitycubit/quantitycubit.dart';

class FavView extends StatelessWidget {
  const FavView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.kSecondaryColor,
        title: Center(
          child: Text(
            'Favorite Product',
            style: TextStyle(
              fontSize: 38.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.kPrimaryColor,
              fontFamily: AppStrings.kfontFamily,
            ),
          ),
        ),
      ),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        builder: (context, state) {
          if (state is FavoriteChanged && state.favorites.isNotEmpty) {
            return ListView.builder(
              itemCount: state.favorites.length,
              itemBuilder: (context, index) {
                final product = state.favorites[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 20,
                  ).r,
                  child: Container(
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
                          Image.asset(product.image, width: 90.w, height: 90.h),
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
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  context.read<FavoriteCubit>().toggleFavorite(
                                    product,
                                  );
                                },
                                child: Icon(
                                  CupertinoIcons.delete_solid,
                                  color: Colors.red,
                                  size: 30,
                                ),
                              ),
                              Gap(20.w),

                              BlocBuilder<CartCubit, CartState>(
                                builder: (context, cartState) {
                                  final inCart = context
                                      .read<CartCubit>()
                                      .items
                                      .any((p) => p.title == product.title);

                                  return GestureDetector(
                                    onTap: () {
                                      if (!inCart) {
                                        context.read<CartCubit>().addToCart(
                                          product,
                                        );
                                        context
                                            .read<QuantityCubit>()
                                            .initProduct(product);
                                      }
                                    },
                                    child: Container(
                                      width: inCart ? 80 : 130.w,
                                      height: 50.h,
                                      decoration: BoxDecoration(
                                        color: inCart
                                            ? Colors.green
                                            : AppColors.kPrimaryColor,
                                        borderRadius: BorderRadius.circular(
                                          10,
                                        ).r,
                                      ),
                                      child: Center(
                                        child: inCart
                                            ? Icon(
                                                Icons.check,
                                                color: Colors.white,
                                                size: 28.sp,
                                              )
                                            : Text(
                                                'Add To Cart',
                                                style: TextStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: Colors.white,
                                                ),
                                              ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return Center(
            child: Text(
              'No favorite products',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                fontFamily: AppStrings.kfontFamily,
              ),
            ),
          );
        },
      ),
    );
  }
}
