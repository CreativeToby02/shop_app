import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:store_app/features/chat_screen.dart';
import 'package:store_app/features/store_screen.dart';
import 'package:store_app/res/assets.dart';
import 'package:store_app/res/colors.dart';
import 'package:store_app/res/textstyle.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // --- Data Lists ---

  // Quick Menu Items
  final List<Map<String, dynamic>> quickMenu = [
    {"name": "Stores", "icon": shopIcon, "type": "svg"},
    {"name": "Deals", "icon": giftIcon, "type": "svg"},
    {"name": "Pay Later", "icon": cardTickIcon, "type": "svg"},
    {"name": "Send", "icon": truckTickIcon, "type": "svg"},
    {"name": "More", "icon": Icons.grid_view_rounded, "type": "icon"},
  ];

  // All Actions for Bottom Sheet
  final List<Map<String, dynamic>> allActions = [
    {"name": "Stores", "icon": shopIcon, "type": "svg"},
    {"name": "Deals", "icon": giftIcon, "type": "svg"},
    {"name": "Pay Later", "icon": cardTickIcon, "type": "svg"},
    {"name": "Track", "icon": routingIcon, "type": "svg"},
    {"name": "Chat", "icon": messagesIcon, "type": "svg"},
    {"name": "Join\nCircle", "icon": chartIcon, "type": "svg"},
    {"name": "Send", "icon": truckTickIcon, "type": "svg"},
    {"name": "Post\nRequest", "icon": directboxIcon, "type": "svg"},
    {"name": "Pay Bill\nin 9ja", "icon": cardTick2Icon, "type": "svg"},
    {"name": "Send\nGift", "icon": giftIcon, "type": "svg"},
  ];

  final List<Map<String, dynamic>> storesList = [
    {"name": "Amazon", "dist": "3.2 km", "image": brand1Image},
    {"name": "Sainsbury", "dist": "1.5 km", "image": brand2Image},
    {"name": "Co-op", "dist": "2.0 km", "image": brand3Image},
    {"name": "Iceland", "dist": "4.1 km", "image": brand4Image},
    {"name": "Lululemon", "dist": "5.2 km", "image": brand5Image},
    {"name": "Waitrose", "dist": "1.1 km", "image": brand6Image},
    {"name": "Aldi", "dist": "6.5 km", "image": brand7Image},
    {"name": "Tesco", "dist": "2.8 km", "image": brand8Image},
  ];

  final List<Map<String, dynamic>> giftCards = [
    {"name": "Lululemon", "price": "£20-£150", "image": giftCard1Image},
    {"name": "Apple", "price": "£10-£500", "image": giftCard2Image},
    {"name": "Nike", "price": "£50-£200", "image": giftCard3Image},
  ];

  final List<Map<String, dynamic>> popularProducts = [
    {"name": "Table Decor Light", "price": "£150", "image": product1Image},
    {"name": "Wireless Mouse", "price": "£45", "image": product2Image},
    {"name": "Healthy Salad", "price": "£12", "image": foodImage},
  ];

  final List<Map<String, dynamic>> electronicsList = [
    {"name": "Headphones", "image": product2Image},
    {"name": "Smart Watch", "image": product1Image},
    {"name": "Speaker", "image": product2Image},
    {"name": "Tablet", "image": product1Image},
  ];

  final List<Map<String, dynamic>> followStoresList = [
    {"name": "Amazon", "image": brand1Image, "isFollowing": true},
    {"name": "Sainsbury", "image": brand2Image, "isFollowing": false},
    {"name": "Co-op", "image": brand3Image, "isFollowing": false},
    {"name": "Iceland", "image": brand4Image, "isFollowing": true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            _buildAppBar(context),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  20.verticalSpace,
                  _buildSearchBar(),
                  24.verticalSpace,
                  // --- REPLACED SECTION START ---
                  _buildSectionHeader("Quick Menu"),
                  16.verticalSpace,
                  _buildQuickMenu(context),
                  // --- REPLACED SECTION END ---
                  24.verticalSpace,
                  _buildSectionHeader("Stores near you"),
                  16.verticalSpace,
                  _buildStoresGrid(),
                  24.verticalSpace,
                  _buildPromoBanner(),
                  24.verticalSpace,
                  _buildSectionHeader("Gift Cards"),
                  16.verticalSpace,
                  _buildGiftCardsList(),
                  24.verticalSpace,
                  _buildSectionHeader("Popular Products"),
                  16.verticalSpace,
                  _buildProductGrid(),
                  24.verticalSpace,
                  _buildSectionHeader("Popular Electronic Products"),
                  16.verticalSpace,
                  _buildElectronicsGrid(),
                  24.verticalSpace,
                  _buildFollowStores(context),
                  40.verticalSpace,
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- UI Components ---

  Widget _buildAppBar(context) {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: Padding(
        padding: EdgeInsets.only(left: 10.w),
        child: IconButton(
          icon: SvgPicture.asset(arrowLeftIcon),
          onPressed: () {},
        ),
      ),
      centerTitle: true,
      title: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderColor),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(locationIcon, height: 16.h),
            4.horizontalSpace,
            Text(
              "London, UK",
              style: AppTextStyle.medium.copyWith(fontSize: 13.sp),
            ),
            4.horizontalSpace,
            SvgPicture.asset(arrowDownIcon, height: 12.h),
          ],
        ),
      ),
      actions: [
        IconButton(icon: SvgPicture.asset(shoppingBagIcon), onPressed: () {}),
        IconButton(
          icon: SvgPicture.asset(messagesIcon),
          onPressed: () {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (context) => const ChatScreen()));
          },
        ),
        10.horizontalSpace,
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: 50.h,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        children: [
          SvgPicture.asset(searchIcon, color: Colors.grey),
          12.horizontalSpace,
          Text(
            "Search",
            style: AppTextStyle.regular.copyWith(
              color: Colors.grey,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyle.semiBold.copyWith(fontSize: 18.sp)),
        // Only show arrow if it's not the Quick Menu
        if (title != "Quick Menu") SvgPicture.asset(arrowNarrowRightIcon),
      ],
    );
  }

  // --- NEW QUICK MENU & BOTTOM SHEET LOGIC ---

  Widget _buildQuickMenu(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: quickMenu.map((item) {
        return GestureDetector(
          onTap: () {
            if (item['name'] == "More") {
              _showAllActionsSheet(context);
            }
          },
          child: Column(
            children: [
              Container(
                height: 50.w,
                width: 50.w,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.borderColor.withOpacity(0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: item['type'] == 'svg'
                    ? SvgPicture.asset(item['icon'])
                    : Icon(item['icon'], color: Colors.grey[400], size: 24.sp),
              ),
              8.verticalSpace,
              Text(
                item['name'],
                style: AppTextStyle.medium.copyWith(
                  fontSize: 12.sp,
                  color: AppColors.primaryGreen,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  void _showAllActionsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: 500.h,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
          ),
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "All Actions",
                      style: AppTextStyle.semiBold.copyWith(fontSize: 18.sp),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.borderColor),
              // Grid
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: GridView.builder(
                    itemCount: allActions.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:
                          5, // Matches the 5 items per row in design
                      mainAxisSpacing: 20.h,
                      crossAxisSpacing: 10.w,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) {
                      final item = allActions[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            height: 48.w,
                            width: 48.w,
                            padding: EdgeInsets.all(10.w),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: AppColors.borderColor.withOpacity(0.5),
                              ),
                            ),
                            child: SvgPicture.asset(item['icon']),
                          ),
                          8.verticalSpace,
                          Text(
                            item['name'],
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            style: AppTextStyle.medium.copyWith(
                              fontSize: 10.sp,
                              color: AppColors.primaryGreen,
                              height: 1.2,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- EXISTING COMPONENTS (unchanged) ---

  Widget _buildStoresGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.8,
      ),
      itemCount: storesList.length,
      itemBuilder: (context, index) {
        final store = storesList[index];
        return Column(
          children: [
            CircleAvatar(
              radius: 28.r,
              backgroundColor: AppColors.borderColor,
              backgroundImage: AssetImage(store['image']),
            ),
            8.verticalSpace,
            Text(
              store['name'],
              style: AppTextStyle.medium.copyWith(fontSize: 12.sp),
            ),
            Text(
              store['dist'],
              style: AppTextStyle.regular.copyWith(
                fontSize: 10.sp,
                color: Colors.grey,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColors.primaryMint,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "30% Today’s Special!",
            style: AppTextStyle.bold.copyWith(
              fontSize: 18.sp,
              color: AppColors.primaryGreen,
            ),
          ),
          8.verticalSpace,
          Text(
            "Get discount for every\norder, only valid for today",
            style: AppTextStyle.regular.copyWith(
              fontSize: 13.sp,
              color: AppColors.primaryGreen.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGiftCardsList() {
    return SizedBox(
      height: 160.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: giftCards.length,
        separatorBuilder: (_, __) => 12.horizontalSpace,
        itemBuilder: (context, index) {
          final card = giftCards[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 140.w,
                height: 90.h,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Image.asset(card['image'], fit: BoxFit.cover),
                ),
              ),
              8.verticalSpace,
              Text(
                card['name'],
                style: AppTextStyle.medium.copyWith(fontSize: 13.sp),
              ),
              Text(
                card['price'],
                style: AppTextStyle.bold.copyWith(
                  fontSize: 13.sp,
                  color: AppColors.greenAlt,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildProductGrid() {
    return SizedBox(
      height: 200.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: popularProducts.length,
        separatorBuilder: (_, __) => 12.horizontalSpace,
        itemBuilder: (context, index) {
          final product = popularProducts[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 180.w,
                height: 150.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.asset(product['image'], fit: BoxFit.cover),
                ),
              ),
              8.verticalSpace,
              SizedBox(
                width: 180.w,
                child: Text(
                  product['name'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyle.medium.copyWith(fontSize: 13.sp),
                ),
              ),
              4.verticalSpace,
              Text(
                product['price'],
                style: AppTextStyle.bold.copyWith(
                  fontSize: 13.sp,
                  color: AppColors.greenAlt,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildElectronicsGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.85,
      ),
      itemCount: electronicsList.length,
      itemBuilder: (context, index) {
        final item = electronicsList[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: Image.asset(item['image'], fit: BoxFit.cover),
                ),
              ),
            ),
            8.verticalSpace,
            Text(
              item['name'],
              style: AppTextStyle.medium.copyWith(fontSize: 14.sp),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFollowStores(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader("Follow Stores"),
        16.verticalSpace,
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: followStoresList.map((store) {
              return Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const StoreScreen(),
                      ),
                    );
                  },
                  child: _buildStoreFollowItem(
                    store['name'],
                    store['isFollowing'],
                    store['image'],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildStoreFollowItem(String name, bool isFollowing, String imgPath) {
    return Column(
      children: [
        CircleAvatar(
          radius: 35.r,
          backgroundColor: AppColors.borderColor,
          backgroundImage: AssetImage(imgPath),
        ),
        12.verticalSpace,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: isFollowing ? const Color(0xFFE8F6F6) : AppColors.white,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: isFollowing ? Colors.transparent : AppColors.greenAlt,
            ),
          ),
          child: Text(
            isFollowing ? "Following" : "Follow",
            style: AppTextStyle.medium.copyWith(
              fontSize: 12.sp,
              color: AppColors.greenAlt,
            ),
          ),
        ),
      ],
    );
  }
}
