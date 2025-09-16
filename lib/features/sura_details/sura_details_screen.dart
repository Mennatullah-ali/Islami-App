import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/core/resources/assets_manager.dart';
import 'package:islami_app/core/resources/colors_manager.dart';
import 'package:islami_app/features/main_layout/quran/sura_item.dart';
import 'package:islami_app/features/sura_details/verse_item.dart';
import 'package:islami_app/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late SuraDetailsArguments suraArgument;
  String suraContent = '';
  List<String> suraVerses = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    suraArgument = ModalRoute.of(context)?.settings.arguments as SuraDetailsArguments;
    loadSuraContent(suraArgument.sura.suraIndex);
  }

  @override
  void dispose() {
    // TODO: implement dispose
    suraArgument.mostRecentKey?.currentState?.fetchMostRecent();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(suraArgument.sura.suraNameEn)),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(ImageAssets.suraDetailsPatternLeft),
              Text(
                suraArgument.sura.suraNameAr,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: ColorsManager.gold,
                ),
              ),
              Image.asset(ImageAssets.suraDetailsPatternRight),
            ],
          ),
          SizedBox(height: 5),
          Expanded(
            child: suraVerses.isEmpty
                ? Center(
                    child: CircularProgressIndicator(color: ColorsManager.gold),
                  )
                : ListView.builder(
                    itemCount: suraVerses.length,
                    itemBuilder: (context, index) => VerseItem(verse: suraVerses[index]),
                  ),
          ),
          // : SingleChildScrollView(
          //   child: Text(suraContent,
          //               textAlign: TextAlign.center,
          //               textDirection: TextDirection.rtl,
          //               style: TextStyle(
          //     fontSize: 20,
          //     fontWeight: FontWeight.bold,
          //     color: ColorsManager.gold),
          //             ),
          // ),)
        ],
      ),
    );
  }

  void loadSuraContent(String suraIndex) async {
    String filePath = "assets/files/suras/$suraIndex.txt";
    String fileContent = await rootBundle.loadString(filePath);
    List<String> suraLines = fileContent.trim().split("\n");
    for (int i = 0; i < suraLines.length; i++) {
      suraLines[i] += "[${i + 1}]";
    }
    suraVerses = suraLines;
    Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
