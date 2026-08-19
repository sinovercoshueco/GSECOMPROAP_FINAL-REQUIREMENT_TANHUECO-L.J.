import 'package:powerplants/model/powerplant.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class PowerplantCard extends StatelessWidget {
  PowerplantCard({required this.powerplant, required this.onPressed});

Powerplant powerplant;

final VoidCallback onPressed;

@override
Widget build(BuildContext context) {
  return GestureDetector(
    onTap: onPressed,
    child: Container(
      color: const Color.fromARGB(111, 76, 175, 79),
      padding: const EdgeInsets.all(5.0),
      width: double.infinity,
      height: 420.0,
      child: Stack(
        children: [
          Positioned(
              left: 10.0,
              top: 50.0,
              child:Container(
                //color: const Color.fromARGB(255, 231, 221, 130),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 237, 223, 97),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                constraints: 
                  const BoxConstraints(maxWidth: 380.0,maxHeight: 260.0,),
              ),
          ),

          Positioned(
              left: 40.0,
              top: 300.0,
              child:Container(
                //color: const Color.fromARGB(255, 231, 221, 130),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(252, 11, 178, 219),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                constraints: 
                  const BoxConstraints(maxWidth: 320.0,maxHeight: 40.0,),
              ),
          ),

          Positioned (
              left: 50.0,
              top: 10.0,
              child: Hero(
                tag: powerplant.id,
                transitionOnUserGestures: true,
                child: Image.asset(
                  powerplant.powerplantImage,
                  width: 300.0,
                  height: 350.0,
                ),
              )
          ),
    
          Positioned (
            top: 305.0,
            left: 80.0,
            child: Center(
                child: Text(
                  powerplant.name,
                  style: const TextStyle(
                    fontSize:20.0, 
                    fontFamily: 'Bungee-Regular'),
                ),
            )
          )
        ],
      )
    ),
  );
}


}