import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/core/routes_manager/routes_manager.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    super.initState();
    navigateToHome();
  }

  void navigateToHome(){
    Future.delayed(Duration(seconds: 2),(){
      Navigator.pushReplacementNamed(context, RouteManager.mainLayout);
    });
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Spacer(flex: 4,),
              Image.asset(ImageAssets.splashLogo),
              Spacer( flex: 6,),
              Image.asset(ImageAssets.brandingImage),
            ],
          ),
        ),
      ),
    );
  }
}
