import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:powerplants/model/powerplant.dart';
import 'package:powerplants/widget/information.dart';

class DetailsPage extends StatelessWidget {
  DetailsPage({required this.powerplant});

  final Powerplant powerplant;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            powerplant.name, 
            style: const TextStyle(
              fontFamily: 'Bungee-Regular', fontSize: 20.0, color: Colors.white),
          ),
          backgroundColor: Colors.blueAccent,
          elevation: 0.0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Get.back();
            },
          )
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(10.0),
              height: 400.0,
              decoration: const BoxDecoration(
                  color: Colors.greenAccent,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30.0),
                    bottomRight: Radius.circular(30.0))),
              child: GestureDetector(
                child: Hero(
                  tag: powerplant.powerplantImage,
                  child: Image(
                    image: AssetImage(powerplant.powerplantImage),
                  ),
                ),
                onTap: () {
                  Get.back();
                }, // Handle tap event
              ),
            ),
            Container(
              height: 300.0,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Header(text: 'Description'),
                    const SizedBox(
                      height: 10.0
                    ),
                    SubHeader(text: powerplant.description),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}