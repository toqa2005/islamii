import 'package:flutter/material.dart';
import 'package:islamii/screen/onborading.dart';
import 'package:islamii/screen/sebhascreen.dart';
import 'package:islamii/utils/routes.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  
      initialRoute: Routes.onboarding,
     routes: {Routes.onboarding:(context)=>onboardingScreen(),
     Routes.sebhaScreen:(context)=>SebhaScreen(),
      Routes.radioScreen:(context)=>Radio(value: null,),
     }
    );}
} 