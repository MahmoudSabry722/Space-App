import 'package:flutter/material.dart';
import 'package:space/core/style/app_style.dart';
import 'package:space/models/planet.dart';
import 'package:space/widget/title_widget.dart';
import '../core/app_route.dart';
import '../core/strings.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController controller = PageController(initialPage: 0);
  int index = 0;

  @override
  void initState() {
    controller.addListener(_listenOnPageChanged );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TitleWidget(),
          Expanded(
            child: PageView.builder(
              controller: controller,
              itemBuilder: (context, index){
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Image.asset(Planet.planets[index % 9].image),
              );
            },),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                    ),
                    onPressed: (){
                      controller.animateToPage(
                          controller.page!.toInt()-1,
                          duration: Duration(milliseconds: 250),
                          curve:Curves.easeInOut,
                      );
                    },
                    child: Icon(Icons.arrow_back)
                ),
                Text(
                  Planet.planets[index].name,
                  style: AppStyle.font24whiteBold,
                ),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                    ),
                    onPressed: (){

                      controller.animateToPage(
                        controller.page!.toInt()+1,
                        duration: Duration(milliseconds: 250),
                        curve:Curves.easeInOut,
                      );
                    },
                    child: Icon(Icons.arrow_forward),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
                onPressed: (){
                  Navigator.pushNamed(context, AppRoute.details, arguments: Planet.planets[index]);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("${Strings.explore} ${Planet.planets[index].name}"),
                    Icon(Icons.arrow_forward),
                  ],
                )
            ),
          ),//ElevatedButtonExplore+Planet
        ],
      ),
    );
  }
  void _listenOnPageChanged(){
      setState(() {
        index = controller.page!.toInt();
      });
      index = index % 9;
  }
}
