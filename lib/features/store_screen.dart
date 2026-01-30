// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app/features/checkout_screen.dart';
import 'package:store_app/res/assets.dart';
import 'package:store_app/res/colors.dart';
import 'package:store_app/res/textstyle.dart';

// Define a specific color for the new UI theme (Dark Teal)
// Adjust this to match your exact AppColors definition if needed.
const Color kDarkTeal = Color(0xFF005050);

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: CustomScrollView(
        slivers: [
          // 1. Header Section (Image, Logo, Store Info, Socials, Stats)
          SliverToBoxAdapter(child: _buildHeaderSection(context)),

          // 2. Category Filter Tabs (Best Seller, Burgers, etc.)
          SliverToBoxAdapter(child: _buildCategoryFilters()),

          // 3. Product Grid
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16.h,
                crossAxisSpacing: 16.w,
                childAspectRatio: 0.75, // Adjusts height of the card
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _buildProductGridItem(index);
                },
                childCount: 4, // Mock count
              ),
            ),
          ),

          SliverToBoxAdapter(child: 40.verticalSpace),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    final double headerImageHeight = 220.h;
    final double overlapValue = 40.h;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // --- Background Image ---
        SizedBox(
          height: headerImageHeight,
          width: double.infinity,
          child: Image.asset(
            "assets/images/roast_bg.png", // Ensure this asset exists
            fit: BoxFit.cover,
            errorBuilder: (c, e, s) => Container(color: Colors.brown),
          ),
        ),

        // --- Top Bar (Back, Search, Cart) ---
        Positioned(
          top: 50.h,
          left: 20.w,
          right: 20.w,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Back Button
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2), // Glass effect
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18.sp,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              // Right Actions
              Row(
                children: [
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(Icons.search, color: Colors.white, size: 20.sp),
                  ),
                  12.horizontalSpace,
                  Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const CheckoutScreen(),
                            ),
                          );
                        },
                        child: Container(
                          width: 40.w,
                          height: 40.w,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.white,
                            size: 20.sp,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 8,
                        top: 8,
                        child: CircleAvatar(
                          radius: 4.r,
                          backgroundColor: AppColors.greenAlt,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),

        // --- White Container ---
        Container(
          margin: EdgeInsets.only(top: headerImageHeight - overlapValue),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 50.h, 20.w, 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center, // Centered Layout
              children: [
                // Title
                Text(
                  "Sainsbury's, Stanway",
                  style: AppTextStyle.bold.copyWith(fontSize: 20.sp),
                  textAlign: TextAlign.center,
                ),
                8.verticalSpace,
                // Address
                Text(
                  "Buckingham Palace, UK - (5.9 km)",
                  style: AppTextStyle.regular.copyWith(
                    color: Colors.grey,
                    fontSize: 12.sp,
                  ),
                  textAlign: TextAlign.center,
                ),
                8.verticalSpace,
                // Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: Colors.orange, size: 16.sp),
                    4.horizontalSpace,
                    Text(
                      "4.5 (33+ Reviews)",
                      style: AppTextStyle.semiBold.copyWith(
                        color: kDarkTeal,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),

                16.verticalSpace,

                // Social Media Icons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildSocialIcon(Icons.facebook),
                    12.horizontalSpace,
                    _buildSocialIcon(Icons.tiktok), // Using placeholder icon
                    12.horizontalSpace,
                    _buildSocialIcon(Icons.camera_alt), // Instagram placeholder
                    12.horizontalSpace,
                    _buildSocialIcon(Icons.close), // X placeholder
                    12.horizontalSpace,
                    _buildSocialIcon(Icons.work), // LinkedIn placeholder
                  ],
                ),

                24.verticalSpace,

                // Stats & Follow Button
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildStatItem("Followers", "47.6k+"),
                          _verticalDivider(),
                          _buildStatItem("Sold", "300+"),
                          _verticalDivider(),
                          _buildStatItem("Products", "1000+"),
                        ],
                      ),
                    ),
                    20.horizontalSpace,
                    // Follow Button
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        height: 38.h,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: kDarkTeal),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                          ),
                          child: Text(
                            "Follow",
                            style: AppTextStyle.medium.copyWith(
                              color: kDarkTeal,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                10.verticalSpace,
                const Divider(color: AppColors.borderColor),
              ],
            ),
          ),
        ),

        // --- Logo Overlay ---
        Positioned(
          top: headerImageHeight - overlapValue - 35.h,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: EdgeInsets.all(4.w),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 35.r,
                backgroundColor: const Color(0xFFFF7A00),
                child: Center(
                  child: Text(
                    "Sainsbury's",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bold.copyWith(
                      color: Colors.white,
                      fontSize: 10.sp,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return CircleAvatar(
      radius: 16.r,
      backgroundColor: kDarkTeal,
      child: Icon(icon, color: Colors.white, size: 16.sp),
    );
  }

  Widget _buildCategoryFilters() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(bottom: 10.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Row(
          children: [
            _buildCategoryPill("Best Seller", isActive: true, hasIcon: true),
            10.horizontalSpace,
            _buildCategoryPill("Burgers", isActive: false),
            10.horizontalSpace,
            _buildCategoryPill("Pizza", isActive: false),
            10.horizontalSpace,
            _buildCategoryPill("Chicken Pie", isActive: false),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryPill(
    String text, {
    required bool isActive,
    bool hasIcon = false,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isActive ? kDarkTeal : Colors.white,
        border: Border.all(color: isActive ? kDarkTeal : AppColors.borderColor),
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        children: [
          Text(
            text,
            style: AppTextStyle.medium.copyWith(
              color: isActive ? Colors.white : Colors.grey,
              fontSize: 12.sp,
            ),
          ),
          if (hasIcon) ...[
            6.horizontalSpace,
            Text("🔥", style: TextStyle(fontSize: 12.sp)),
          ],
        ],
      ),
    );
  }

  Widget _buildProductGridItem(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            spreadRadius: 2,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Area
          Expanded(
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16.r),
                    ),
                    image: DecorationImage(
                      image: AssetImage(
                        foodImage,
                      ), // Use index to vary if needed
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Rating Pill
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.star, color: Colors.orange, size: 12.sp),
                        2.horizontalSpace,
                        Text(
                          "4.5",
                          style: AppTextStyle.bold.copyWith(fontSize: 10.sp),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Details Area
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  index % 2 == 0 ? "Cheesburgers" : "Chicken Classic",
                  style: AppTextStyle.bold.copyWith(fontSize: 14.sp),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                8.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "£19.67",
                          style: AppTextStyle.bold.copyWith(
                            color: const Color(
                              0xFF009CA6,
                            ), // Tealish blue from UI
                            fontSize: 14.sp,
                          ),
                        ),
                        Text(
                          "£19.67",
                          style: AppTextStyle.regular.copyWith(
                            color: Colors.grey.shade400,
                            fontSize: 10.sp,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                    // Add Button
                    Container(
                      width: 28.w,
                      height: 28.w,
                      decoration: const BoxDecoration(
                        color: Color(0xFF009CA6), // Tealish blue
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.add, color: Colors.white, size: 18.sp),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: AppTextStyle.regular.copyWith(
            color: Colors.grey,
            fontSize: 10.sp,
          ),
        ),
        2.verticalSpace,
        Text(value, style: AppTextStyle.bold.copyWith(fontSize: 14.sp)),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 20.h,
      width: 1,
      color: Colors.grey.withOpacity(0.3),
    );
  }
}
