import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/core/constants/app_strings.dart';
import 'package:grabber/features/home/widgets/carousel_slider_widget.dart';
import 'package:grabber/features/home/widgets/category_item_widget.dart';
import 'package:grabber/features/home/widgets/fruit_categories_widget.dart';
import 'package:grabber/features/home/widgets/search_bar_widget.dart';


class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kSecondaryColor,
        elevation: 0,
        scrolledUnderElevation: 0,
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
      body: Column(
        children: [
          // Gap(10.h),
          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20).r,
            child: SearchBarWidget(),
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0).r,
                child: Column(
                  children: [
                    Gap(30.h),

                    // Carousel Slider Section
                    CarouselSliderWidget(),

                    Gap(25.h),

                    // Category item
                    CategoryItemWidget(),

                    Gap(10.h),

                    //  Fruits Categories
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Fruits',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          'See all',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.kPrimaryColor,
                          ),
                        ),
                      ],
                    ),

                    Gap(10.h),
                    FruitCategoriesWidget(),

                    Gap(40.h),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
