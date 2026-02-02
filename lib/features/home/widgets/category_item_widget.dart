import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/features/home/model/sliders_model.dart';

class CategoryItemWidget extends StatelessWidget {
  CategoryItemWidget({super.key});

  final List<CategoriesItemModel> categoriesItemModel = [
    CategoriesItemModel(image: 'images/categories/friuts.png', title: 'Fruits'),
    CategoriesItemModel(
      image: 'images/categories/milkegg.png',
      title: 'Milk & egg',
    ),
    CategoriesItemModel(
      image: 'images/categories/beverages.png',
      title: 'Beverages',
    ),
    CategoriesItemModel(
      image: 'images/categories/laundry.png',
      title: 'Laundry',
    ),
    CategoriesItemModel(
      image: 'images/categories/vegetabels.png',
      title: 'Vegetables',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150.h,
      child: ListView.builder(
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        itemCount: categoriesItemModel.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12).r,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40.h,
                  backgroundColor: Color(0xffF6F6F6),
                  child: Image.asset(
                    categoriesItemModel[index].image,
                    width: 50.w,
                    height: 50.h,
                  ),
                ),
                Gap(15.h),
                Text(
                  categoriesItemModel[index].title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
