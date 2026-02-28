import 'package:flutter/material.dart';
import 'package:space/core/assets/app_image.dart';
import 'package:space/core/style/app_style.dart';

import '../core/color/app_color.dart';

class PlanetTitleWidget extends StatelessWidget implements PreferredSizeWidget{
  final String name, title;

  const PlanetTitleWidget({super.key, required this.name, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          AppImage.headBackground,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Positioned.fill(
          child: Container(
            padding: EdgeInsets.all(14),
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
                    Stack(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(name, textAlign: TextAlign.center,style: AppStyle.font24whiteBold,)

                          ],
                        ),
                        Positioned(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              shape: CircleBorder(),
                            ),
                            onPressed: (){
                              Navigator.pop(context);
                            },
                            child: Icon(Icons.arrow_back),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(child: Text(title, style: AppStyle.font24whiteBold,))
                      ],
                    )
                  ],
                )
            ),
          ),
        ),
      ],
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(double.infinity, 140);
}
