import 'package:flutter/material.dart';
import 'package:islami_app/core/extension/context_extension.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/quran/most_recent_widget.dart';
import 'package:islami_app/features/main_layout/quran/sura_item.dart';
import 'package:islami_app/models/sura_model.dart';


import 'most_recent_sura_item.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraModel> filteredList=SuraModel.suras;
  var mostRecentKey= GlobalKey<MostRecentWidgetState>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
              child: Image.asset(ImageAssets.islamiLogo,)),
          SizedBox(height: 21),
          TextField(
            onChanged: (input){
              filterSurasBySearchKey(input);
            },
            cursorColor: ColorsManager.gold,
            style: TextStyle(
              fontSize: 18,
              color: ColorsManager.white,
              fontWeight: FontWeight.w400,
            ),
            decoration: InputDecoration(
              prefixIcon: ImageIcon(
                AssetImage(IconAssets.quran),
                color: ColorsManager.gold,
              ),
              labelText: "Sura Name",
              labelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ColorsManager.white,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: ColorsManager.gold, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: ColorsManager.gold, width: 1),
              ),
            ),
          ),
          SizedBox(height: 20,),
          SizedBox(height: 10,),
          MostRecentWidget(key: mostRecentKey,),
          SizedBox(height: 10,),
          Text(
            'Suras List',
            style:
            TextStyle(fontSize: 16,
                fontWeight: FontWeight.bold,
                color: ColorsManager.offwhite),
          ),
          SizedBox(height: 10,),
          ListView.separated(
            padding: EdgeInsets.zero,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index)=> Divider(
              thickness: 1,
              color: ColorsManager.white,
              indent: 50,
              endIndent: 50,),

            itemBuilder: (context, index)=> SuraItem(sura:filteredList[index], mostRecentKey: mostRecentKey,),
            itemCount: filteredList.length, ),
        ],
      ),
    );
  }

  void filterSurasBySearchKey(String searchKey) {
    filteredList= SuraModel.suras.where((sura)=> sura.suraNameEn.toLowerCase().contains(searchKey.toLowerCase())|| sura.suraNameAr.contains(searchKey)).toList();
    setState(() {

    });
  }
}
