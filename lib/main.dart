import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dice Roll',
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static const int maxTurns = 5;

  final Random random = Random();

  int score = 0;
  int turnsLeft = maxTurns;
  int dice1 = 1;
  int dice2 = 2;
  String message = "Tap Roll to start";

  void rollDice() {
    if (turnsLeft == 0) return;

    setState(() {
      dice1 = random.nextInt(6) + 1;
      dice2 = random.nextInt(6) + 1;
      turnsLeft--;

      // Points only for double 1 or double 6
      final bool isWin = dice1 == dice2 && (dice1 == 1 || dice1 == 6);

      if (isWin) {
        score += 10;
        message = "Jackpot! +10";
      } else {
        message = "No points, try again";
      }

      if (turnsLeft == 0) {
        message = "Game over! Final score: $score";
      }
    });
  }

  void resetGame() {
    setState(() {
      score = 0;
      turnsLeft = maxTurns;
      dice1 = 1;
      dice2 = 2;
      message = "Tap Roll to start";
    });
  }

  Widget buildInfoCard(String label, int value, double scale) {
    return Expanded(
      child: Card(
        color: Colors.white,
        elevation: 3,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12 * scale, horizontal: 8),
          // FittedBox shrinks the text if the card gets too narrow
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 16 * scale, color: Colors.black54),
                ),
                Text(
                  "$value",
                  style: TextStyle(
                    fontSize: 32 * scale,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildScoreRow(double scale) {
    return Row(
      children: [
        buildInfoCard("Score", score, scale),
        const SizedBox(width: 12),
        buildInfoCard("Turns Left", turnsLeft, scale),
      ],
    );
  }

  Widget buildDice(int value, double size) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.1),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.16),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Image.asset("assets/images/dice$value.png", fit: BoxFit.contain),
    );
  }

  // Dice size depends on the space actually available, not the whole screen
  Widget buildDiceArea(double scale) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double gap = 20 * scale;
        final double size = min(
          (constraints.maxWidth - gap) / 2,
          constraints.maxHeight * 0.65,
        ).clamp(0.0, 320.0).toDouble();

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildDice(dice1, size),
                SizedBox(width: gap),
                buildDice(dice2, size),
              ],
            ),
            SizedBox(height: constraints.maxHeight * 0.05),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  message,
                  style: TextStyle(
                    fontSize: 20 * scale,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget buildButtons(double scale) {
    final EdgeInsets padding = EdgeInsets.symmetric(vertical: 14 * scale);
    final RoundedRectangleBorder shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ElevatedButton.icon(
          // null disables the button when no turns are left
          onPressed: turnsLeft > 0 ? rollDice : null,
          icon: Icon(Icons.casino, size: 26 * scale),
          label: Text("Roll", style: TextStyle(fontSize: 22 * scale)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            elevation: 4,
            padding: padding,
            shape: shape,
          ),
        ),
        SizedBox(height: 12 * scale),
        OutlinedButton.icon(
          onPressed: resetGame,
          icon: Icon(Icons.refresh, size: 26 * scale),
          label: Text("Reset", style: TextStyle(fontSize: 22 * scale)),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.redAccent,
            side: const BorderSide(color: Colors.redAccent, width: 2),
            padding: padding,
            shape: shape,
          ),
        ),
      ],
    );
  }

  Widget buildPortrait(double scale) {
    return Column(
      children: [
        buildScoreRow(scale),
        Expanded(child: buildDiceArea(scale)),
        buildButtons(scale),
      ],
    );
  }

  // Dice on the left, score and buttons on the right
  Widget buildLandscape(double scale) {
    return Row(
      children: [
        Expanded(flex: 3, child: buildDiceArea(scale)),
        const SizedBox(width: 20),
        Expanded(
          flex: 2,
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  buildScoreRow(scale),
                  SizedBox(height: 16 * scale),
                  buildButtons(scale),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Dice Roll",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double width = constraints.maxWidth;
            final double height = constraints.maxHeight;
            final bool isLandscape = width > height;

            // 400 is a typical phone width; bigger screens scale up
            final double scale = (min(width, height) / 400)
                .clamp(0.75, 1.4)
                .toDouble();

            return Center(
              child: ConstrainedBox(
                // stops the UI stretching too wide on tablets and desktop
                constraints: const BoxConstraints(maxWidth: 900),
                child: Padding(
                  padding: EdgeInsets.all(16 * scale),
                  child: isLandscape
                      ? buildLandscape(scale)
                      : buildPortrait(scale),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
