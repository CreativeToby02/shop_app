// ignore_for_file: deprecated_member_use

import 'package:store_app/res/colors.dart';
import 'package:store_app/res/textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.backgroundColor,
    this.textStyle,
    this.svgPath,
    this.svgColor,
    this.isDisabled = false,
  });

  final void Function()? onPressed;
  final String text;
  final String? svgPath;
  final Color? backgroundColor, svgColor;
  final TextStyle? textStyle;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    final effectiveBgColor = isDisabled
        ? AppColors.primaryGreen.withOpacity(0.5)
        : (backgroundColor ?? AppColors.primaryGreen);
    final effectiveTextColor = AppColors.white;
    final effectiveSvgColor = AppColors.white;

    return IgnorePointer(
      ignoring: isDisabled,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: effectiveBgColor,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style:
                  textStyle ??
                  AppTextStyle.semiBold.copyWith(
                    color: effectiveTextColor,
                    fontSize: 15.sp,
                  ),
            ),
            if (svgPath != null) ...[
              8.horizontalSpace,
              SvgPicture.asset(svgPath!, color: effectiveSvgColor),
            ],
          ],
        ),
      ),
    );
  }
}
