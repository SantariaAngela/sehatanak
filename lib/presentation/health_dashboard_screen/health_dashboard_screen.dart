import 'package:flutter/material.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_image_view.dart';

// Modified: Import CustomBottomBarItem from widget file

class HealthDashboardScreen extends StatelessWidget {
  HealthDashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.whiteCustom,
      appBar: CustomAppBar(
        title: 'SehatAnak',
        leadingImage: ImageConstant.imgVector,
        padding: EdgeInsets.symmetric(horizontal: 12.h),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageConstant.imgRectangle65),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Container(
            width: double.infinity,
            height: 620.h,
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 322.h,
                    height: 112.h,
                    margin: EdgeInsets.only(top: 18.h),
                    decoration: BoxDecoration(
                      color: appTheme.whiteCustom,
                      borderRadius: BorderRadius.circular(8.h),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Column(
                    spacing: 46.h,
                    children: [
                      Container(
                        margin:
                            EdgeInsets.only(top: 36.h, left: 36.h, right: 36.h),
                        child: Row(
                          spacing: 14.h,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomImageView(
                              imagePath: ImageConstant.imgEllipse78,
                              height: 76.h,
                              width: 76.h,
                              fit: BoxFit.cover,
                            ),
                            Expanded(
                              child: Container(
                                margin: EdgeInsets.only(top: 6.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Santaria Angela',
                                      style: TextStyleHelper
                                          .instance.title16MediumPoppins
                                          .copyWith(height: 1.5),
                                    ),
                                    Text(
                                      'santaria@gmail.com',
                                      style: TextStyleHelper
                                          .instance.body12LightPoppins
                                          .copyWith(height: 1.5),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: appTheme.whiteCustom,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.h),
                            topRight: Radius.circular(20.h),
                          ),
                        ),
                        padding: EdgeInsets.fromLTRB(8.h, 14.h, 8.h, 134.h),
                        child: Column(
                          spacing: 66.h,
                          children: [
                            Container(
                              margin: EdgeInsets.only(left: 18.h),
                              child: Container(
                                width: 324.h,
                                height: 138.h,
                                child: Stack(
                                  alignment: Alignment.centerRight,
                                  children: [
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Container(
                                        width: 302.h,
                                        decoration: BoxDecoration(
                                          color: appTheme.pink_100,
                                          borderRadius:
                                              BorderRadius.circular(24.h),
                                        ),
                                        padding: EdgeInsets.fromLTRB(
                                            6.h, 8.h, 22.h, 8.h),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Apa itu Stunting?',
                                              style: TextStyleHelper
                                                  .instance.body15BoldPoppins
                                                  .copyWith(height: 1.33),
                                            ),
                                            SizedBox(height: 2.h),
                                            Container(
                                              width: 230.h,
                                              child: Text(
                                                'Stunting adalah gangguan pertumbuhan dan perkembangan anak akibat kekurangan gizi dalam jangka panjang.',
                                                style: TextStyleHelper.instance
                                                    .body12RegularPoppins
                                                    .copyWith(height: 1.67),
                                                textAlign: TextAlign.justify,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    CustomImageView(
                                      imagePath: ImageConstant.imgHeightVectors,
                                      height: 138.h,
                                      width: 132.h,
                                      fit: BoxFit.cover,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            CustomButton(
                              text: 'Diagnosa Cepat',
                              width: double.infinity,
                              leftImage: ImageConstant.imgGroup626533,
                              backgroundColor: appTheme.pink_A400,
                              fontSize: 24.fSize,
                              fontWeight: FontWeight.w600,
                              margin: EdgeInsets.symmetric(horizontal: 26.h),
                              onPressed: () => _onTapDiagnosaCepat(context),
                            ),
                            CustomButton(
                              text: 'Edukasi Gizi',
                              width: double.infinity,
                              leftImage: ImageConstant.imgIconsaxLinearBook1,
                              rightImage: ImageConstant.imgGroup626537,
                              backgroundColor: appTheme.pink_A400_01,
                              fontSize: 30.fSize,
                              fontWeight: FontWeight.w600,
                              margin: EdgeInsets.fromLTRB(20.h, 0, 22.h, 0),
                              onPressed: () => _onTapEdukasiGizi(context),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        bottomBarItemList: [
          CustomBottomBarItem(
            icon: ImageConstant.imgIconlyBulkHome,
            title: 'Beranda',
            routeName: AppRoutes.healthDashboardScreen,
          ),
          CustomBottomBarItem(
            icon: ImageConstant.imgNavNotifikasi,
            title: 'Notifikasi',
            routeName: '/notification',
          ),
          CustomBottomBarItem(
            icon: ImageConstant.imgIconlyLightProfile,
            title: 'Profile',
            routeName: '/profile',
          ),
        ],
        selectedIndex: 0,
        onChanged: (index) => _onBottomNavTap(context, index),
      ),
    );
  }

  void _onTapDiagnosaCepat(BuildContext context) {
    Navigator.of(context).pushNamed(AppRoutes.childDataEntryScreen);
  }

  void _onTapEdukasiGizi(BuildContext context) {
    // Navigate to education screen when available
    print('Edukasi Gizi tapped');
  }

  void _onBottomNavTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        // Already on home screen
        break;
      case 1:
        // Navigate to notification screen when available
        print('Notification tapped');
        break;
      case 2:
        // Navigate to profile screen when available
        print('Profile tapped');
        break;
    }
  }
}

// Modified: Removed local CustomBottomBarItem class to avoid type conflict
