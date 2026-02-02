import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:grabber/core/constants/app_colors.dart';
import 'package:grabber/cubit/quantitycubit/quantitycubit.dart';
import 'package:grabber/cubit/quantitycubit/quantitystate.dart';

class CounterQuantityWidget extends StatelessWidget {
  const CounterQuantityWidget({super.key, this.product});

  final dynamic product;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuantityCubit, QuantityState>(
      builder: (context, state) {
        return Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.kPrimaryColor,
              child: GestureDetector(
                onTap: () {
                  context.read<QuantityCubit>().decrease(product);
                },
                child: Icon(Icons.remove, color: Colors.white, size: 30.w),
              ),
            ),
            Gap(15),
            Text(
              context.watch<QuantityCubit>().getQty(product).toString(),
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            Gap(15),
            GestureDetector(
              onTap: () {
                context.read<QuantityCubit>().increase(product);
              },
              child: CircleAvatar(
                backgroundColor: AppColors.kPrimaryColor,
                child: Icon(Icons.add, color: Colors.white, size: 30.w),
              ),
            ),
          ],
        );
      },
    );
  }
}
