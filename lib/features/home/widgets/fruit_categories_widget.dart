import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/cubit/favcubit/favorite_cubit.dart';
import 'package:grabber/cubit/favcubit/favorite_state.dart';
import 'package:grabber/features/home/model/sliders_model.dart';

class FruitCategoriesWidget extends StatelessWidget {
  FruitCategoriesWidget({super.key});

  final List<FruitCategoriesModel> fruitCategories = [
    FruitCategoriesModel(
      image: 'images/items/banana.png',
      title: 'Banana',
      rate: 4.6,
      price: 2.40,
    ),
    FruitCategoriesModel(
      image: 'images/items/lemon.png',
      title: 'Lemon',
      rate: 4.0,
      price: 1.75,
    ),
    FruitCategoriesModel(
      image: 'images/items/pepper.png',
      title: 'Pepper',
      rate: 3.5,
      price: 3.25,
    ),
    FruitCategoriesModel(
      image: 'images/items/strawberry.png',
      title: 'Strawberry',
      rate: 3.7,
      price: 4.50,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: fruitCategories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 15).r,
            child: Card(
              elevation: 0.9,
              shadowColor: const Color.fromARGB(
                255,
                126,
                123,
                123,
              ).withValues(alpha: 0.7),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(12.0).r,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          width: 160.w,
                          height: 134.h,
                          decoration: BoxDecoration(
                            color: Color(0xffF6F6F6),
                            borderRadius: BorderRadius.circular(10).r,
                          ),
                          child: Center(
                            child: Image.asset(
                              fruitCategories[index].image,
                              width: 117.w,
                              height: 96.h,
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 5,
                          right: 5,
                          child: BlocBuilder<FavoriteCubit, FavoriteState>(
                            builder: (context, state) {
                              final cubit = context.read<FavoriteCubit>();
                              final product = fruitCategories[index];
                              final isFav = cubit.isFavorite(product);
                              return GestureDetector(
                                onTap: () {
                                  cubit.toggleFavorite(product);
                                },
                                child: CircleAvatar(
                                  radius: 20.r,
                                  backgroundColor: Colors.grey.shade200,
                                  child: Icon(
                                    isFav
                                        ? CupertinoIcons.heart_fill
                                        : CupertinoIcons.heart,
                                    color: isFav
                                        ? Colors.red
                                        : Colors.grey.shade700,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    Gap(10.h),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fruitCategories[index].title,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Gap(10.h),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              color: Color(0xffFBB400),
                              size: 25.w,
                            ),
                            Gap(5),
                            Text(
                              fruitCategories[index].rate.toString(),
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Gap(10.h),
                        Text(
                          '\$${fruitCategories[index].price}',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
