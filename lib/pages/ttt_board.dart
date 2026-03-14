import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
//import 'package:google_fonts/google_fonts.dart';



class Board extends StatefulWidget {
  const Board({super.key});

  @override
  State<Board> createState() => _boardState();
  }



class _boardState extends State<Board> {
  final List<String> _box = List.filled(9, '');
  bool _xturn = true;

  int _xwin = 0;
  int _owin = 0;

  bool _roundover = false;
  String _playerstat = "PLAYER 1 (X) TURN";

  static const _wincombos = <List<int>>[
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  String? _checkwinner() {
    for (final combo in _wincombos) {
      final a = _box[combo[0]];
      final b = _box[combo[1]];
      final c = _box[combo[2]];
      if (a.isNotEmpty && a == b && b == c) return a;
      }
      return null;
    }




  void _tap(int index) {
    if (_roundover) return;
    if (_box[index].isNotEmpty) return;

    HapticFeedback.selectionClick();

    setState(() {
      _box[index] = _xturn ? 'x' : 'o';
    });




    final winner = _checkwinner();
    if (winner != null) {
      setState(() {
        _roundover = true;
        if(winner == 'x') {
          _xwin++;
          _playerstat = "PLAYER 1 WINS";
        }
        else {
          _owin++;
          _playerstat = "PLAYER 2 WINS";
        }
      });
      return;
    }

    
  

  //no one wins 
  if(_box.every((c) => c.isNotEmpty))
   {
    setState(() {
      _roundover = true;
      _playerstat = "draw";
    });
    return;
  
  }


  //next turn
  setState((){
    _xturn = !_xturn;
    _playerstat = _xturn ? "player 1's turn" : "player 2's turn";
  });

  }


  void _resetround() {
    setState(() {
      for (int i = 0; i < _box.length; i++) 
      {
        _box[i] = '';
      }
      _roundover = false;
      _xturn = true;
      _playerstat = "player 1's turn";
    });
  }

  void _resetall() {
    setState(() {
      _xwin = 0;
      _owin = 0;
      
      for(int i = 0; i < _box.length; i++) 
      {
        _box[i] = '';
      }
      _roundover = false;
      _xturn = true;
      _playerstat = "Player 1's turn";
    });
  }

  Widget _boxwidget(String value) {
    if (value == 'x')
     {
      return Image.asset('lib/images/letter-x.png', width: 80, height: 80);
    }
    if (value == 'o'){
      return Image.asset('lib/images/letter-o.png', width: 80, height: 80);
    }
    return const SizedBox.shrink();
  }





  

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.center,
          child: SizedBox(
            width: 300,
            height: 300,
            child: GridView.builder(
              itemCount: 9,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, 
                mainAxisSpacing: 46, 
                crossAxisSpacing: 46, 
                
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () => _tap(index),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(child: _boxwidget(_box[index])),
                    ),
                    );
              }
          ),
          ),
        ),
        Spacer(),
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(padding: const EdgeInsetsGeometry.only(left:10, right: 5),
          child: Container(
            width: double.infinity, 
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color.fromARGB(219, 73, 52, 35),
              borderRadius: BorderRadius.circular(16),

            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _playerstat,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 38, color: Color.fromARGB(255, 201, 195, 244)),
                  //style: GoogleFonts.cherryBombOne(fontSize: 38, color: Color.fromARGB(255, 201, 195, 244)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "x: $_xwin      o: $_owin",
                    style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 32, color: Color.fromARGB(224, 188, 232, 194)),
                    //style: GoogleFonts.cherryBombOne(fontSize:32, color: Color.fromARGB(224, 188, 232, 194)),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: _resetround,
                          child: Text("new round", style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 20)),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: _resetall, 
                            child: Text(
                              "reset all",
                              style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 20)),
                              ),
                      ],
                    ),
              ],
            ),
          ),
          ),
        ),
      ],
    );
  }
}
                     