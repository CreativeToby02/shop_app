import 'package:store_app/res/colors.dart';
import 'package:store_app/res/textstyle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// Make sure to import your AppColors and AppTextStyle

// --- Custom Text Field Widget (Updated to handle error/filled states) ---
class CustomTextField extends StatelessWidget {
  final String label;
  final String? initialValue;
  final bool isError;
  final Widget? prefixIcon;
  final bool isDropdown;
  final String? errorText;

  const CustomTextField({
    super.key,
    required this.label,
    this.initialValue,
    this.isError = false,
    this.prefixIcon,
    this.isDropdown = false,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    // Determine border color based on state (Error > Active/Focused > Default)
    Color effectiveBorderColor = isError
        ? AppColors.warning
        : AppColors.borderColor;
    Color effectiveLabelColor = isError
        ? AppColors.warning
        : Colors.grey.shade400;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 56.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: effectiveBorderColor,
              width: isError ? 1.5 : 1.0,
            ),
            color: AppColors.primaryColor, // Use white for the background
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                if (prefixIcon != null) prefixIcon!,
                if (prefixIcon != null) 10.horizontalSpace,
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Label/Floating Label
                      Text(
                        label,
                        style: AppTextStyle.regular.copyWith(
                          fontSize: 10.sp,
                          color: effectiveLabelColor,
                        ),
                      ),
                      // Value/Initial Content
                      Text(
                        initialValue ?? "",
                        style: AppTextStyle.medium.copyWith(
                          fontSize: 14.sp,
                          color: AppColors.textColor,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (isDropdown)
                  const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              ],
            ),
          ),
        ),
        if (isError && errorText != null)
          Padding(
            padding: EdgeInsets.only(top: 4.h, left: 16.w),
            child: Text(
              errorText!,
              style: AppTextStyle.regular.copyWith(
                fontSize: 12.sp,
                color: AppColors.warning,
              ),
            ),
          ),
      ],
    );
  }
}
