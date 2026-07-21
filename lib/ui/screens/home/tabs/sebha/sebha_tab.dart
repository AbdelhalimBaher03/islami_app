import 'package:flutter/material.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/utils/app_text_styles.dart';


class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});


  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter=0;

  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage(AppAssets.backgroundSebha),
        fit: BoxFit.cover
        )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(AppAssets.islamiLogo),
          const SizedBox(height: 16,),
          Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى ",
            style: AppTextStyles.white36Bold,textAlign:TextAlign.center,),
          Expanded(
          child: InkWell(

            onTap: () {
              setState(() {
                counter++;
                if(counter>33) {counter=0;}});},
            child: Container(
                decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppAssets.imgSebhaLogo) ,
                    fit: BoxFit.cover)
                ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("سبحان الله",
                  style: AppTextStyles.white36Bold ,),
                const SizedBox(height: 20,),
                Text( "$counter" ,
                    style: AppTextStyles.white36Bold )
              ],
            ),

            ),
          ),
        ),
          const SizedBox(height: 20,),
        ],
      ),
    );
  }
}
