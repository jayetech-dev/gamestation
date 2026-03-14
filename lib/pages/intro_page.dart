import 'package:flutter/material.dart';
import 'package:game_station/components/buttons.dart';
//import 'package:google_fonts/google_fonts.dart';


 
class IntroPage extends StatelessWidget {
  const IntroPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromRGBO(203, 60, 228, 1),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                
                const SizedBox(height: 25),

                //title
                Text(
                  "the game", 
                  style: const TextStyle(fontFamily: 'Nabla', fontSize: 72),
                  //style: GoogleFonts.nabla(fontSize: 72, color: const Color.fromARGB(255, 39, 135, 135)),
                  ),

                Text(
                  "station", 
                  style: const TextStyle(fontFamily: 'Nabla', fontSize: 72),
                  //style: GoogleFonts.nabla(fontSize: 72, color: const Color.fromARGB(255, 105, 11, 11)),
                  ),
                  const SizedBox(height: 50),

                //arcade icon
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child:Image.asset("lib/images/arcade-machine.png", height: 270, width: 270),
                ),

                const SizedBox(height: 50),

              //menu page buttons
              ButtonMenu(
                text: "tic-tac-toe",
                onTap: () {
                  Navigator.pushNamed(context, '/tic-tac-toe');
                },
              ),

                const SizedBox(height: 30),

              ButtonMenu(
                text: "minesweeper",
                onTap:() {
                  Navigator.pushNamed(context, '/minesweeper');
                }),

            //const SizedBox(height: 25),
          
          //ButtonMenu(text: "rock-paper-scissors")


         // menuButton(text: "tic-tac-toe"),

         // const SizedBox(height: 15),
         // menuButton(text: "rock-paper-scissors"),


          ]
        )
      ),
      ),
    ),
    );
  }
}
