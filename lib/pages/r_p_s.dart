import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';
//import 'package:game_app/components/buttons.dart';
import 'package:game_station/pages/light.dart';









class Minesweeperpage extends StatelessWidget {
  const Minesweeperpage({super.key});


   @override
  Widget build(BuildContext context) {
    return Scaffold(
      //background
      
      backgroundColor: Color(0xFFCB3CE4),
      
      body: Column(
          children: [
            Container(
              
              height: 150,
              width: 450,
              child: Text("  still under construction  - 404", style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 26)),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 120, 26, 202),
                borderRadius: BorderRadius.only(
                  //bottomLeft: Radius.circular(30),
                  //bottomRight: Radius.circular(30),
                ),
              ),
            ),
            //FlashLight(),
          ],
        ),
      
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 197, 112, 220),
        title: Text("minesweeper", style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 36, color: Color.fromARGB(255, 76, 16, 155)),),
      ),
    );
  }
  }
