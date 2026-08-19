import 'package:powerplants/widget/details.dart';
import 'package:powerplants/widget/powerplant_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:powerplants/model/powerplant.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();

}

class _MyAppState extends State<MyApp> {
  List <Powerplant> powerplants = [];

  @override
  void initState () {
    powerplants = powerplantlist;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Renewable Energy Power Plants'),
          titleTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
          backgroundColor: Colors.blueAccent,
        ),

        body: ListView.builder(
          itemCount: powerplants.length,
          itemBuilder: (context,index)=> 
              PowerplantCard(powerplant: powerplants [index], onPressed: () {
                Get.to(DetailsPage(powerplant: powerplants [index]));
              })),

      ),
    );
  }
}