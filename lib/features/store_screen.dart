import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:store_app/res/assets.dart';
import 'package:store_app/res/colors.dart';
import 'package:store_app/res/textstyle.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF9F9F9,
      ), // Light grey background for list
      body: CustomScrollView(
        slivers: [
          // We use a SliverToBoxAdapter for the header to easily manage the
          // Stack overlapping (Logo over Image) without complex Sliver delegates.
          SliverToBoxAdapter(child: _buildHeaderSection(context)),

          // Tabs (Pinned or just scrolling, visually scrolling in design)
          SliverToBoxAdapter(child: _buildTabsAndFilters()),

          // Product List
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _buildProductItem();
                },
                childCount: 4, // Mock count
              ),
            ),
          ),

          // Bottom padding
          SliverToBoxAdapter(child: 40.verticalSpace),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(BuildContext context) {
    // Total height of the header image area + overlap
    final double headerImageHeight = 220.h;
    final double overlapValue = 40.h; // How much the white card goes up

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 1. Background Image
        SizedBox(
          height: headerImageHeight,
          width: double.infinity,
          child: Image.asset(
            "assets/images/roast_bg.png", // Replace with your image
            fit: BoxFit.cover,
            // Fallback color if image missing
            errorBuilder: (c, e, s) => Container(color: Colors.brown),
          ),
        ),

        // 2. Custom App Bar Overlay (Back Button & Actions)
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
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    size: 18.sp,
                    color: AppColors.textColor,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
              // Actions
              Row(
                children: [
                  SvgPicture.asset(
                    searchIcon,
                    color: AppColors.white,
                    height: 24.h,
                  ),
                  16.horizontalSpace,
                  Badge(
                    label: const Text("2"),
                    backgroundColor: AppColors.greenAlt,
                    child: SvgPicture.asset(
                      shoppingBagIcon,
                      color: AppColors.white,
                      height: 24.h,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // 3. The White Curved Container
        // We use marginTop to push it down, effectively overlapping the image visually
        // by controlling the top margin relative to the image height.
        Container(
          margin: EdgeInsets.only(top: headerImageHeight - overlapValue),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(30.r)),
          ),
          child: Padding(
            padding: EdgeInsets.only(
              top: 50.h,
              left: 20.w,
              right: 20.w,
              bottom: 20.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Meta
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Sainsbury's, Stanway",
                            style: AppTextStyle.bold.copyWith(fontSize: 18.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          6.verticalSpace,
                          Row(
                            children: [
                              Text(
                                "3.2 km",
                                style: AppTextStyle.regular.copyWith(
                                  color: Colors.grey,
                                  fontSize: 12.sp,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 6.w),
                                child: Text(
                                  "•",
                                  style: TextStyle(color: Colors.grey),
                                ),
                              ),
                              Icon(
                                Icons.star,
                                color: AppColors.greenAlt,
                                size: 14.sp,
                              ),
                              Text(
                                " 4.5★ ",
                                style: AppTextStyle.bold.copyWith(
                                  fontSize: 12.sp,
                                ),
                              ),
                              Text(
                                "(33 reviews)",
                                style: AppTextStyle.regular.copyWith(
                                  color: Colors.grey,
                                  fontSize: 12.sp,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                20.verticalSpace,

                // Stats Row & Follow Button
                Row(
                  children: [
                    _buildStatItem("Followers", "47.6k+"),
                    _verticalDivider(),
                    _buildStatItem("Sold", "300+"),
                    _verticalDivider(),
                    _buildStatItem("Products", "1000+"),
                    const Spacer(),

                    // Follow Button
                    SizedBox(
                      height: 36.h,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.greenAlt),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        ),
                        child: Text(
                          "Follow",
                          style: AppTextStyle.medium.copyWith(
                            color: AppColors.greenAlt,
                            fontSize: 12.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // 4. The Logo (Floating on top of the intersection)
        Positioned(
          top:
              headerImageHeight -
              overlapValue -
              35.h, // Calculation to center overlap
          left: 20.w,
          child: Container(
            padding: EdgeInsets.all(4.w), // White border effect
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
            child: CircleAvatar(
              radius: 35.r,
              backgroundColor: const Color(0xFFFF7A00), // Sainsbury Orange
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
      ],
    );
  }

  Widget _buildTabsAndFilters() {
    return Container(
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tabs (Products / Reviews)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                Column(
                  children: [
                    Text(
                      "Products",
                      style: AppTextStyle.bold.copyWith(
                        color: AppColors.greenAlt,
                        fontSize: 16.sp,
                      ),
                    ),
                    4.verticalSpace,
                    Container(
                      height: 3.h,
                      width: 40.w,
                      color: AppColors.greenAlt,
                    ),
                  ],
                ),
                20.horizontalSpace,
                Text(
                  "Reviews",
                  style: AppTextStyle.medium.copyWith(
                    color: Colors.grey,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.borderColor),

          16.verticalSpace,

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              children: [
                _buildFilterIconBtn(),
                10.horizontalSpace,
                _buildChip("Best Seller", isActive: true),
                10.horizontalSpace,
                _buildChip("New Release", isActive: false),
                10.horizontalSpace,
                _buildDropdownChip("Price"),
              ],
            ),
          ),
          16.verticalSpace,
        ],
      ),
    );
  }

  Widget _buildProductItem() {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        // Optional shadow if needed
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product Image
          Stack(
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Image.asset(foodImage, fit: BoxFit.cover), // Placeholder
              ),
              Positioned(
                bottom: 4,
                right: 4,
                child: Container(
                  width: 18.w,
                  height: 18.w,
                  decoration: const BoxDecoration(
                    color: AppColors.greenAlt,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.add, color: Colors.white, size: 14.sp),
                ), // That little green badge
              ),
            ],
          ),
          12.horizontalSpace,
          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Sainsburry's Mixed Grapes 900g",
                  style: AppTextStyle.semiBold.copyWith(fontSize: 14.sp),
                  maxLines: 2,
                ),
                4.verticalSpace,
                Text(
                  "4.5★ • 100 (Sold)",
                  style: AppTextStyle.regular.copyWith(
                    color: Colors.grey,
                    fontSize: 11.sp,
                  ),
                ),
                8.verticalSpace,
                Row(
                  children: [
                    Text(
                      "£90",
                      style: AppTextStyle.bold.copyWith(
                        color: AppColors.greenAlt,
                        fontSize: 16.sp,
                      ),
                    ),
                    8.horizontalSpace,
                    Text(
                      "£100",
                      style: AppTextStyle.regular.copyWith(
                        color: Colors.grey.shade400,
                        fontSize: 14.sp,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Add Button & Free Shipping
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // We use a SizedBox to push the free shipping down or alignment
              SizedBox(height: 30.h),
              Text(
                "Free Shipping",
                style: AppTextStyle.regular.copyWith(
                  fontSize: 10.sp,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey,
                ),
              ),
              8.verticalSpace,
            ],
          ),
        ],
      ),
    );
  }

  // --- Helpers ---

  Widget _buildStatItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.regular.copyWith(
            color: Colors.grey,
            fontSize: 10.sp,
          ),
        ),
        Text(value, style: AppTextStyle.bold.copyWith(fontSize: 14.sp)),
      ],
    );
  }

  Widget _verticalDivider() {
    return Container(
      height: 24.h,
      width: 1,
      color: AppColors.borderColor,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
    );
  }

  Widget _buildFilterIconBtn() {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Icon(Icons.tune, size: 18.sp, color: AppColors.textColor),
    );
  }

  Widget _buildChip(String text, {required bool isActive}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isActive ? Colors.white : Colors.transparent,
        border: Border.all(
          color: isActive ? AppColors.greenAlt : AppColors.borderColor,
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        text,
        style: AppTextStyle.medium.copyWith(
          color: isActive ? AppColors.greenAlt : Colors.grey,
          fontSize: 12.sp,
        ),
      ),
    );
  }

  Widget _buildDropdownChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Text(
            text,
            style: AppTextStyle.medium.copyWith(
              color: AppColors.textColor,
              fontSize: 12.sp,
            ),
          ),
          4.horizontalSpace,
          Icon(Icons.keyboard_arrow_down, size: 16.sp, color: Colors.grey),
        ],
      ),
    );
  }
}
