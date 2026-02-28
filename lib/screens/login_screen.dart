import 'package:flutter/material.dart';
import 'package:space/core/app_route.dart';
import 'package:space/core/assets/app_image.dart';
import 'package:space/core/strings.dart';
import 'package:space/core/style/app_style.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
              AppImage.homeBackground,
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.cover
          ),
          Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.35,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  Strings.exploreTheUniverse,
                  style: AppStyle.font48whiteBold,
                ),
              )
          ),
          Positioned(
              bottom: 0,
              right: 0,
              left: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: ElevatedButton(
                  onPressed: (){
                    Navigator.pushReplacementNamed(context, AppRoute.home);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(Strings.explore,),
                      Icon(Icons.arrow_forward),
                    ],
                  ),
                ),
              )
          )
        ],
      ),
    );
  }
}