import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';

class TasbehTab extends StatefulWidget {
   TasbehTab({super.key});

  @override
  State<TasbehTab> createState() => _TasbehTabState();
}

class _TasbehTabState extends State<TasbehTab> {
   double angle=0;
   List<String> tasbehat=['سبحان الله', 'الحمد لله', 'الله أكبر'];
   int count=0;
   int currentTasbehIndex=0;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageAssets.tasbeehTabBgImage),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            SizedBox(height: 30),
        Image.asset(ImageAssets.islamiLogo),
        SizedBox(height: 16),
        Image.asset(ImageAssets.tasbeehTabTitle),
        SizedBox(height: 10),
        GestureDetector(
          onTap: (){
            if(count<33){
              count++;
            }
            if(count==33){
              count=0;
              currentTasbehIndex= (currentTasbehIndex+1) % tasbehat.length;
            }
            angle+=0.19;
            setState(() {

            });
          },
          child: Stack(
              alignment: Alignment.center,
              children: [
          Transform.rotate( angle: angle,
          child: Image.asset(ImageAssets.sebhaImage)),
              Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              SizedBox(height: 80,),
              Text(
              tasbehat[currentTasbehIndex],
              style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: ColorsManager.white,
              ),

              ),
              SizedBox(height: 15),
              Text(
              "$count",
              style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.w700,
              color: ColorsManager.white,
              ),
              ),
              ],
              ),
              ],
              ),
        ),
    ],
    ),
    );
  }
}
