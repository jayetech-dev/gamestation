import 'package:flutter/material.dart';
import 'package:shake/shake.dart';
import 'dart:async';
import 'dart:collection';
import 'dart:math';




class square {
  bool isMine;
  bool isReveal;
  bool isFlag;
  int adjacentm;


  square({
    this.isMine = false,
    this.isReveal = false,
    this.isFlag = false,
    this.adjacentm = 0,
  });
}


class Minesweeperpage extends StatefulWidget {
  const Minesweeperpage ({super.key});


  @override
  State<Minesweeperpage> createState() => _minesweeperpagestate();
}



class _minesweeperpagestate extends State<Minesweeperpage> {
  static const int cols = 8;
  static const int rows = 8;
  //static const int minecount = 10;
  int minecount = 10;
  int flagsplaced = 0;
  int revealcount = 0;


  //states
  late List<List<square>> board;
  bool flagmode = false;
  bool gameover = false;
  bool winner = false;

  //final Stopwatch _timer = Stopwatch();
  //Timer? _uiTimer;

  //shake
  ShakeDetector? _shakeDetector;

  @override
  void initState() {
    super.initState();
    _startdetector();
    _newgame();
    //_timer.start();
    //_uiTimer = Timer.periodic(const Duration(seconds: 1), (_) {
     // if (mounted) setState(() {});

    //});
  }



  @override
  void dispose() {
    _shakeDetector?.stopListening();
    //_uiTimer?.cancel();
    super.dispose();
  }





  void _startdetector() {
    _shakeDetector = ShakeDetector.autoStart(
      onPhoneShake: (_) {
        if (gameover || winner) return;

        setState(() {
          flagmode =!flagmode;
        
        });
      },
    shakeThresholdGravity: 1.2,
    );

  }


  void _newgame() {
    final ran = Random();
    minecount = ran.nextInt(16) +1;

    //so mines arent everywhere
    final max = rows * cols - 1;
    if(minecount > max) minecount = max;

    board = _creatboard(rows: rows, cols: cols, mines: minecount);

    flagmode = false;
    gameover = false;
    winner = false;
    flagsplaced = 0;
    revealcount = 0;
    //_timer.reset();
    //_timer.start();
    setState(() {});
  }

  List<List<square>> _creatboard({
    required int rows,
    required int cols,
    required int mines,
    //int rows,
    //int cols,
    //int mines,

  }){
    final ran = Random();
    final b = List.generate(rows, (_) => List.generate(cols, (_) => square()));

    final positions = List<int>.generate(rows * cols, (i) => i).. shuffle(ran);

    for (int i = 0; i < mines; i++) {
      final p = positions[i];
      //final r = p / cols;
      final r = p ~/cols;
      final c = p % cols;
      b[r][c].isMine = true;
    }

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        if(b[r][c].isMine) continue;
        int count = 0;
        for(final (nr, nc) in _neightbors(r, c, rows, cols)) {
          if (b[nr][nc].isMine) count++;
        }
        b[r][c].adjacentm = count;
      }
    }
    return b;

  }

Iterable<(int, int)> _neightbors(int r, int c, int rows, int cols) sync* 
{
  for(int dr =-1; dr <= 1; dr++) {
    for(int dc = -1; dc <= 1; dc++) {
      if(dr ==0 && dc == 0) continue;
      final nr = r + dr;
      final nc = c + dc;
      if (nr >= 0 && nr < rows && nc >= 0 && nc < cols) {
        yield (nr, nc);
      }
    }
  }
}

void _ontap(int r, int c) {
  if(gameover || winner) return;
  final t = board[r][c];
  if(t.isReveal) return;

  setState(() {
  if(flagmode) {
    t.isFlag = !t.isFlag;
  flagsplaced += t.isFlag ? 1 : -1;
  return;
}

if(t.isFlag) return;

if(t.isMine) {
  t.isReveal = true;
  gameover = true;
  _revealallmines();
  return;
}

final newtile = _revealBFS(r, c);
revealcount += newtile;
final safetiles = rows * cols - minecount;
if(revealcount >= safetiles) {
  winner = true;
}
});


}

int _revealBFS(int startR, int startC) {
  int reveal = 0;

  //fifo
  final q = Queue<(int, int)>();
  q.add((startR, startC));

  while (q.isNotEmpty) {
    final (r,c) = q.removeFirst();
    final t = board[r][c];
    
    if(t.isReveal || t.isFlag) continue;
    if(t.isMine) continue;

    t.isReveal = true;
    reveal++;

    if(t.adjacentm != 0) continue;
    //if(t.adjacentm = 0) continue;

    for(final (nr, nc) in _neightbors(r, c, rows, cols)) {
      final nt = board[nr][nc];
      if(!nt.isReveal && !nt.isFlag && !nt.isMine) {
        q.add((nr,nc));
      }
    }
  }
  return reveal;
}

  void _revealallmines() {
    for(final row in board) {
      for (final t in row) {
        if(t.isMine) t.isReveal = true;
      }
    }
  }

@override
Widget build(BuildContext context) {
  //final seconds = _timer.elapsed.inSeconds;

  return Scaffold(
    appBar: AppBar(
      toolbarHeight: 80,
      title: const Text('minesweeper', style: const TextStyle(fontFamily: 'CherryBombOne', fontSize: 40, color: Color.fromARGB(255, 0, 0, 0))),
      actions: [
        
        const SizedBox(width: 12),
      ],
    ),
    body: Column(
      children: [
        Padding(padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('mines: $minecount', style:  TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 0, 0, 0)),),
            Text('mode: ${flagmode ? "red flag" : "reveal"}', style: TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1)),),
            //Text('time: ${seconds}s'),
            
          ],
          ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 10, 6),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('flags: $flagsplaced', style: TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1) ),),
              Text('revealed: $revealcount', style: TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1)),),
             // Text(winner ? 'you win!' 
             // : (gameover ? 'game over :(' : ''), style: TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1) )),
              
            ],
            ),
            ),
          Padding(
            //child:Row(
              //Text()
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //Text(winner ? 'you win!' 
             // : (gameover ? 'game over :(' : ''), style: TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1) )),
              ElevatedButton(
                        onPressed: _newgame,
                      child: const Text('new game', style: TextStyle(fontFamily:'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1)),),
                      ),

                  ],
                  ),
                  ),
               
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
              child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(winner ? 'you win!' 
              : (gameover ? 'game over :(' : ''), style: TextStyle(fontFamily: 'CherryBombOne', fontSize: 22, color: Color.fromARGB(255, 1, 1, 1) )),
            ],
              ),
            ),

            //board
            Expanded(
              child: 
              Padding(
                padding: const EdgeInsets.all(10),
                child: GridView.builder(

                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols, 
                  ),


                  itemCount: rows * cols,
                  itemBuilder: (context, index) 
                  {
                    final r = index ~/cols;
                    final c = index % cols;
                    final t = board[r][c];

                    return Padding(
                      padding: const EdgeInsets.all(2),
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: InkWell(
                          onTap: () => _ontap(r, c),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Color.fromRGBO(0, 0, 0, 1),),
                              borderRadius: BorderRadius.circular(6),
                              color: t.isReveal
                                ? Color.fromARGB(255, 158, 12, 15) 
                                : Color.fromARGB(255, 21, 21, 210),

                            ),
                            alignment: Alignment.center,
                            child: _tileContent(t),
                          ),
                          ),
                          ),
                          );
                          
                  },
                  ),
                  ),
            ),
                Container(width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(top: BorderSide(color: const Color.fromARGB(255, 0, 0, 0))),
                  ),
                  child: Row(
                    //mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('shake phone to switch between flag modes', textAlign: TextAlign.center, style: TextStyle(fontFamily:'CherryBombOne', fontSize: 18, color: Color.fromARGB(255, 1, 1, 1)),),
                      
                      
                    ],
                    
                    ),  
  ),
      ],
    ),
    
  );
  
}

Widget _tileContent(square t) {
  if (!t.isReveal) {
    if (t.isFlag) {
      return const Text('⛳️', style: TextStyle(fontSize: 26));
    }
    return const SizedBox.shrink();
  }

  if(t.isMine) {
    return const Text('💣', style: TextStyle(fontSize: 26));
  }
  if (t.adjacentm == 0) {
    return const SizedBox.shrink();
  }

  return Text(
    '${t.adjacentm}',
    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
  );
}




}


