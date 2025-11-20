import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: ScorePage(),
));

class ScorePage extends StatelessWidget {
  const ScorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: Padding(
      //   padding: const EdgeInsets.all(16.0),
        body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 400,
              child: ScoreCard(title: "My score in Flutter", progressColor: Colors.green[300]!),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 400,
              child: ScoreCard(title: "My score in Dart", progressColor: Colors.green[100]!),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 400,
              child: ScoreCard(title: "My score in React", progressColor: Colors.green[900]!),
            ),
          ],
        ),)
      // ),
    );
  }
}

class ScoreCard extends StatefulWidget {
  final String title;
  final Color progressColor;

  const ScoreCard({super.key, required this.title, required this.progressColor,});

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> {
  int score = 5; //1–10

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            style: const TextStyle(color: Colors.grey, fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // Minus&Plus row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(size: 18, Icons.remove),
                onPressed: () {
                  setState(() {
                    if (score > 1) score--;
                  });
                },
              ),
              SizedBox(width: 50),
              IconButton(
                icon: const Icon(size: 18, Icons.add),
                onPressed: () {
                  setState(() {
                    if (score < 10) score++;
                  });
                },
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Progress bar
          SizedBox(
            height: 40,
            child: Stack(
              children: [

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                ),

                //Progress
                FractionallySizedBox(
                  widthFactor: score / 10,
                  child: Container(
                    decoration: BoxDecoration(
                      color: widget.progressColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
