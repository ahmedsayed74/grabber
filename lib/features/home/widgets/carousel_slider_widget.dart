import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/features/home/model/sliders_model.dart';


class CarouselSliderWidget extends StatelessWidget {
  CarouselSliderWidget({super.key});
  final List<CarouselSliderModel> carouselModel = [
    CarouselSliderModel(
      buttonColor: AppColors.kPrimaryColor,
      buttonTextColor: Colors.white,
      title: 'Up to 30% offer \n',
      titleColor: Colors.black,
      subTitle: 'Enjoy our big offer',
      subTitleColor: AppColors.kPrimaryColor,
      image: 'images/sliders/slider1.png',
      color: Color(0xffD7FFD4),
    ),
    CarouselSliderModel(
      buttonColor: Colors.white,
      buttonTextColor: Colors.black,
      title: 'Up to 25% offer\n',
      titleColor: Colors.white,
      subTitle: 'On first buyers',
      subTitleColor: Colors.white,
      image: 'images/sliders/slider2.png',
      color: AppColors.kPrimaryColor,
    ),
    CarouselSliderModel(
      buttonColor: Colors.white,
      buttonTextColor: Colors.black,
      title: 'Get Same day\n Deliver \n',
      titleColor: Colors.black,
      subTitle: 'On orders above \$20',
      subTitleColor: Colors.black,
      image: 'images/sliders/slider3.png',
      color: Color(0xffFFDB24),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      options: CarouselOptions(
        clipBehavior: Clip.none,
        height: 180.h,
        initialPage: 0,
        enableInfiniteScroll: true,
        viewportFraction: 0.9,
        autoPlay: true,
        autoPlayInterval: Duration(seconds: 2),
        scrollDirection: Axis.horizontal,
      ),
      itemCount: carouselModel.length,
      itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) =>
          Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.symmetric(horizontal: 8).r,
            decoration: BoxDecoration(
              color: carouselModel[itemIndex].color,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12).r,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text.rich(
                        TextSpan(
                          text: carouselModel[itemIndex].title,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: carouselModel[itemIndex].titleColor,
                          ),
                          children: [
                            TextSpan(
                              text: carouselModel[itemIndex].subTitle,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: carouselModel[itemIndex].subTitleColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Gap(15.h),

                      // Button
                      Container(
                        width: 100.w,
                        height: 36.h,
                        decoration: BoxDecoration(
                          color: carouselModel[itemIndex].buttonColor,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Center(
                          child: Text(
                            'Shop Now',
                            style: TextStyle(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: carouselModel[itemIndex].buttonTextColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(20.w),
                  Image.asset(
                    carouselModel[itemIndex].image,
                    width: 145.w,
                    height: 155.h,
                  ),
                ],
              ),
            ),
          ),
    );
  }
}
