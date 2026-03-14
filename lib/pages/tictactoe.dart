import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:game_station/pages/ttt_board.dart';
//import 'package:google_fonts/google_fonts.dart';
//import 'package:game_app/components/buttons.dart';


class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});

  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
  }

  class _TicTacToePageState extends State<TicTacToePage> {
    @override
    void initState() {
      super.initState();
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);
    }

    @override
    void dispose() {
      SystemChrome.setPreferredOrientations(DeviceOrientation.values);
      super.dispose();
    }
    
    

  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //background
      //backgroundColor: Color.fromARGB(255, 163, 13, 190),
      appBar: AppBar(
        //padding: const EdgeInsets.all(100),
        toolbarHeight: 80,
        iconTheme: IconThemeData(
          color: Color.fromARGB(255, 255, 255, 255)
        ),
        //shape: RoundedRectangleBorder(
                  //borderRadius: BorderRadius.vertical(
                   // bottom: Radius.circular(30))
                 // ),
                  //bottomLeft: Radius.circular(30),
                  //bottomRight: Radius.circular(30),
                  
        //backgroundColor: Color.fromARGB(255, 130, 126, 95),
       backgroundColor: Color.fromARGB(255, 73, 52, 35),
        title: Text("TIC TAC TOE", 
        style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 40, letterSpacing: 4, color: Color.fromARGB(255, 196, 160, 146), fontWeight: FontWeight.bold), )

        



        ),

       



        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset('lib/images/2.png',
              fit: BoxFit.cover,
              ),

          
          ),
          //Spacer(),
        SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
                padding: const  EdgeInsetsGeometry.only(top: 100),
                child: Board(),
                ),
              ),
            ),
          ],    
                  //color: Colors.black.withOpacity(0.2)
        ),
    );

  }

  }