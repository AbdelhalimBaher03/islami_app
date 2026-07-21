import 'package:flutter/material.dart';

import '../../../utils/app_assets.dart';
import '../../../utils/app_text_styles.dart';

class CustomOnboardingWidget extends StatelessWidget{
  final String image;
  final String title;
  final String? description;

  const CustomOnboardingWidget({super.key, required this.image, required this.title, this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(AppAssets.islamiLogo),
        const SizedBox(height:45 ,),
        Image.asset(image),
        SizedBox(height: description ==null ? 90 : 45),
        Text(title , style: AppTextStyles.gold24Bold,textAlign: .center,),
        if(description!=null)...[
          const SizedBox(height:45 ,),
          Text(description! , style: AppTextStyles.gold20Bold,textAlign: .center,),
        ]
      ],
    );
  }


}