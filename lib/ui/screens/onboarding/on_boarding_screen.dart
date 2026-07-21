import 'package:flutter/material.dart';
import 'package:islami_app/ui/screens/onboarding/widgets/custom_onboarding_widget.dart';
import 'package:islami_app/ui/utils/app_assets.dart';
import 'package:islami_app/ui/utils/app_colors.dart';
import 'package:islami_app/ui/utils/app_routes.dart';
import 'package:islami_app/ui/utils/app_text_styles.dart';

import 'model/onboarding_data.dart';


class OnBoardingScreen extends StatefulWidget{

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen>{

  int index=0;
  PageController controller = PageController();
  List <OnboardingData> onboardingPages =[
    OnboardingData(
      image: AppAssets.imgWelcomeOnBoarding,
      title: "Welcome To Islami App",),
    OnboardingData(
        image: AppAssets.imgMasjidOnBoarding,
        title:"Welcome To Islami",
        description: "We Are Very Excited To Have You In Our Community"),
    OnboardingData(
        image: AppAssets.imgQuranOnBoarding,
        title:"Reading the Quran",
        description: "Read, and your Lord is the Most Generous"),
    OnboardingData(
        image: AppAssets.imgSebhaOnBoarding,
        title:"Bearish",
        description: "Praise the name of your Lord, the Most High"),
    OnboardingData(
        image: AppAssets.imgQuranRadioOnBoarding,
        title:"Holy Quran Radio",
        description: "You can listen to the Holy Quran Radio through the application for free and easily"),
  ];
  @override
  Widget build(BuildContext context) {
   return Scaffold(
backgroundColor:AppColors.black ,
     body: Padding(
       padding: const EdgeInsets.all(16),
       child: Column(
         crossAxisAlignment: CrossAxisAlignment.stretch,
         children: [
           Expanded(child: PageView.builder(
             controller:controller ,
           onPageChanged: (value) {setState(() {index =value;});},
             itemCount: onboardingPages.length,
             itemBuilder: (context, index) {
             return CustomOnboardingWidget(
               image: onboardingPages[index].image,
               title: onboardingPages[index].title,
               description: onboardingPages[index].description,
             );
           },)),
           Row(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             children: [
             InkWell(
                 onTap: () {
                   controller.previousPage(
                       duration: const Duration(milliseconds: 200),
                       curve:Curves.easeInOut);
                 },
                 child: Text(index ==0  ? "" : "Back" , style: AppTextStyles.gold16Bold,)),
                 Row(
                 children: List.generate(
                     onboardingPages.length,
                     (i) => Container(
                       margin: const EdgeInsetsGeometry.only(right: 11),
                       child:index==i?
                       SelectedPage() :
                       CircleAvatar(
                         backgroundColor: AppColors.gray,
                         radius: 5,) ,
                     ),)
               ),
                 InkWell(
                   onTap: () {

                     if(index == onboardingPages.length-1){
                       Navigator.push(context, AppRoutes.homeRoute());
                     }else{
                       controller.nextPage(
                           duration: const Duration(milliseconds: 200),
                           curve:Curves.easeInOut);
                     }
                   },

                     child: Text(index == onboardingPages.length-1 ?"Finish" : "Next" , style: AppTextStyles.gold16Bold,))
           ],),

         ],
       ),
     )
   );
  }

}

class SelectedPage extends StatelessWidget{
  const SelectedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(27),
      child: Container(
        color: AppColors.gold,
        width: 18,
        height: 8,
      ),);
  }


}

