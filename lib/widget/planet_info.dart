import 'package:flutter/material.dart';
import 'package:space/core/style/app_style.dart';

class PlanetInfo extends StatelessWidget {
  final String title, value;
  const PlanetInfo({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text("$title : $value", style: AppStyle.font16whiteBold,),
    );
  }
}
