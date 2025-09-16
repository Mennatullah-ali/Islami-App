import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:islami_app/core/resources/assets_manager.dart';

import 'hadith_item.dart';

class HadithTab extends StatelessWidget {
  const HadithTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(ImageAssets.hadithTabBgImage), fit: BoxFit.fill),
      ),
      child: Column(
        children: [
          SizedBox(height: 30,),
          Image.asset(ImageAssets.islamiLogo),
          Expanded(
            child: CarouselSlider(
              options: CarouselOptions(height: 618),
              items: List.generate(50, (index) => index +1).map((item) {
                return HadithItem(index: item,);
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
