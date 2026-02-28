import 'package:flutter/material.dart';
import 'package:space/core/strings.dart';
import 'package:space/core/style/app_style.dart';
import 'package:space/models/planet.dart';
import 'package:space/widget/planet_info.dart';
import 'package:space/widget/planet_title_widget.dart';

class PlanetDetails extends StatefulWidget {
  const PlanetDetails({super.key});

  @override
  State<PlanetDetails> createState() => _PlanetDetailsState();
}

class _PlanetDetailsState extends State<PlanetDetails> {
  Planet? planet;

  @override
  Widget build(BuildContext context) {
    planet = ModalRoute.of(context)!.settings.arguments as Planet;
    return Scaffold(
      appBar: PlanetTitleWidget(name: planet!.name, title: planet!.title,),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            Image.asset(planet!.image),
            Text(Strings.about, style: AppStyle.font24whiteBold,),
            SizedBox(height: 8,),
            Text(planet!.about,style: AppStyle.font16white,),
            PlanetInfo(title: Strings.distanceFromSun, value: planet!.distanceFromSun),
            PlanetInfo(title: Strings.lengthOfDay, value: planet!.lengthOfDay),
            PlanetInfo(title: Strings.orbitalPeriod, value: planet!.orbitalPeriod),
            PlanetInfo(title: Strings.radius, value: planet!.radius),
            PlanetInfo(title: Strings.mass, value: planet!.mass),
            PlanetInfo(title: Strings.gravity, value: planet!.gravity),
            PlanetInfo(title: Strings.surfaceArea, value: planet!.surfaceArea),

          ],
        ),
      ),
    );
  }
}