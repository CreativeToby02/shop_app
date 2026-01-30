import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app/res/assets.dart';
import 'package:store_app/res/colors.dart'; // Using your AppColors
import 'package:store_app/res/textstyle.dart';
import 'package:store_app/shared/buttons.dart'; // Using your AppTextStyle

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: AppColors.primaryGreen,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Checkout",
          style: AppTextStyle.bold.copyWith(
            fontSize: 18.sp,
            color: AppColors.textColor,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // 1. Map Illustration Placeholder
                SliverToBoxAdapter(
                  child: Container(
                    height: 120.h,
                    margin: EdgeInsets.all(20.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.r),
                      image: DecorationImage(
                        image: AssetImage(
                          backgroundImage,
                        ), // Placeholder for map
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),

                // 2. Delivery Address & Instructions
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderColor),
                        borderRadius: BorderRadius.circular(15.r),
                      ),
                      child: Column(
                        children: [
                          _buildAddressTile(
                            icon: Icons.home_outlined,
                            title: "Home",
                            subtitle: "Buckingham Palace, UK",
                          ),
                          const Divider(
                            height: 1,
                            color: AppColors.borderColor,
                          ),
                          _buildAddressTile(
                            icon: Icons.notifications_none,
                            title: "Leave at reception",
                            subtitle: "Please leave it at reception",
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 3. Categories Selection
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 12.h),
                    child: Text(
                      "Categories",
                      style: AppTextStyle.bold.copyWith(fontSize: 16.sp),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Column(
                    children: [
                      _buildDeliveryCategory(
                        title: "Priority",
                        desc: "10-15 min(s) - Delivered directly to you",
                        icon: Icons.flash_on_outlined,
                        isSelected: true,
                      ),
                      _buildDeliveryCategory(
                        title: "Standard",
                        desc: "10-20 min(s)",
                        icon: Icons.inventory_2_outlined,
                        isSelected: false,
                      ),
                      _buildDeliveryCategory(
                        title: "Schedule",
                        desc: "Select a Time",
                        icon: Icons.calendar_today_outlined,
                        isSelected: false,
                      ),
                    ],
                  ),
                ),

                // 4. Order Summary
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 12.h),
                    child: Text(
                      "Order Summary",
                      style: AppTextStyle.bold.copyWith(fontSize: 16.sp),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                        _buildOrderItem(
                          "Cheeseburgers",
                          "1x",
                          "£19.67",
                          "assets/images/food.png",
                        ),
                        _buildOrderItem(
                          "Chicken Classic",
                          "1x",
                          "£19.67",
                          "assets/images/food.png",
                        ),
                        10.verticalSpace,
                        _buildSummaryRow("Subtotal:", "£19.67"),
                        _buildSummaryRow("Delivery fee:", "£0"),
                        const Divider(color: AppColors.borderColor),
                        _buildSummaryRow("Total:", "39.34", isTotal: true),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: 30.verticalSpace),
              ],
            ),
          ),

          // 5. Confirm Button
          Padding(
            padding: EdgeInsets.all(20.w),
            child: AppPrimaryButton(onPressed: () {}, text: "Confirm"),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.borderColor,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.greenAlt, size: 20.sp),
      ),
      title: Text(title, style: AppTextStyle.bold.copyWith(fontSize: 14.sp)),
      subtitle: Text(
        subtitle,
        style: AppTextStyle.regular.copyWith(
          fontSize: 12.sp,
          color: Colors.grey,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 14,
        color: Colors.grey,
      ),
    );
  }

  Widget _buildDeliveryCategory({
    required String title,
    required String desc,
    required IconData icon,
    required bool isSelected,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: isSelected ? AppColors.greenAlt : AppColors.borderColor,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.greenAlt),
          15.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyle.bold.copyWith(fontSize: 14.sp)),
                Text(
                  desc,
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            isSelected ? Icons.check_circle : Icons.circle_outlined,
            color: isSelected ? AppColors.greenAlt : AppColors.borderColor,
          ),
        ],
      ),
    );
  }

  Widget _buildOrderItem(String name, String qty, String price, String img) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.asset(
              img,
              width: 45.w,
              height: 45.w,
              fit: BoxFit.cover,
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTextStyle.bold.copyWith(fontSize: 14.sp)),
                Text(
                  "Quantity - $qty",
                  style: AppTextStyle.regular.copyWith(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            price,
            style: AppTextStyle.bold.copyWith(
              fontSize: 14.sp,
              color: AppColors.greenAlt,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? AppTextStyle.bold.copyWith(fontSize: 15.sp)
                : AppTextStyle.regular.copyWith(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  ),
          ),
          Text(
            value,
            style: AppTextStyle.bold.copyWith(
              fontSize: isTotal ? 18.sp : 14.sp,
              color: isTotal ? AppColors.greenAlt : AppColors.textColor,
            ),
          ),
        ],
      ),
    );
  }
}
