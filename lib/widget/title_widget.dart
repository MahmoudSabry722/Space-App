import 'package:flutter/material.dart';
import 'package:space/core/assets/app_image.dart';
import 'package:space/core/color/app_color.dart';
import 'package:space/core/strings.dart';
import 'package:space/core/style/app_style.dart';

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(AppImage.headBackground),
        Positioned.fill(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [
                      AppColor.black,
                      AppColor.black.withAlpha(145),
                      Colors.transparent,
                    ],
                  begin: AlignmentGeometry.bottomCenter,
                  end: AlignmentGeometry.topCenter,
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(Strings.explore,style: AppStyle.font24whiteBold,),
                    Row(
                      children: [
                        Text(Strings.homeTitleQuestion, style: AppStyle.font24whiteBold,),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ),
      ],
    );
  }
}
