import 'package:flutter/material.dart';
//import 'package:google_fonts/google_fonts.dart';

class ButtonMenu extends StatelessWidget {
  final String text;
  final void Function()? onTap;


  const ButtonMenu({
    super.key, 
    required this.text, 
    required this.onTap, 
    //required TextStyle style, 
    });
    
     


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 70,
        decoration: BoxDecoration(color: Color.fromARGB(255, 197, 112, 220), borderRadius: BorderRadius.circular(40)),
        padding: EdgeInsets.all(5),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Text(text, style: GoogleFonts.handjet(fontSize: 36, color: Color.fromARGB(255, 76, 16, 155)),),
            Text(text, style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 32, color: Color.fromARGB(255, 82, 16, 168)),),
            //Spacer(),
            const SizedBox(width: 12),
            //alignment: Alignment.centerRight,
            Icon(Icons.arrow_forward_ios, color: const Color.fromARGB(255, 76, 16, 155)),
          ]
        )
      ),
    );
  }
}