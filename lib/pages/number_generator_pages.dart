import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  static const int _totalRounds = 10;

  final Random _random = Random();
  int _leftNumber = 0;
  int _rightNumber = 0;
  int _correctCount = 0;
  int _incorrectCount = 0;
  int _roundsPlayed = 0;
  String _message = 'Tap the button with the greater number.';

  bool get _gameFinished => _roundsPlayed == _totalRounds;

  @override
  void initState() {
    super.initState();
    _generateNumbers();
  }

  // Generate two different numbers between 1 and 100.
  void _generateNumbers() {
    _leftNumber = _random.nextInt(100) + 1;
    do {
      _rightNumber = _random.nextInt(100) + 1;
    } while (_rightNumber == _leftNumber);
  }

  void _chooseNumber(int chosenNumber) {
    if (_gameFinished) {
      return;
    }

    final int greaterNumber = _leftNumber > _rightNumber
        ? _leftNumber
        : _rightNumber;
    final bool isCorrect = chosenNumber == greaterNumber;

    setState(() {
      _roundsPlayed++;
      if (isCorrect) {
        _correctCount++;
        _message = 'Correct!';
      } else {
        _incorrectCount++;
        _message = 'Incorrect!';
      }

      if (!_gameFinished) {
        _generateNumbers();
      }
    });
  }

  void _restartGame() {
    setState(() {
      _correctCount = 0;
      _incorrectCount = 0;
      _roundsPlayed = 0;
      _message = 'Tap the button with the greater number.';
      _generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool hasResult = _gameFinished;
    final bool didWin = _correctCount >= 7;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Number Generator',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _message,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: _message == 'Correct!'
                          ? Colors.green
                          : _message == 'Incorrect!'
                          ? Colors.red
                          : Colors.black54,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(child: _numberButton(_leftNumber)),
                      const SizedBox(width: 16),
                      Expanded(child: _numberButton(_rightNumber)),
                    ],
                  ),
                  const SizedBox(height: 28),
                  Text(
                    'Correct: $_correctCount',
                    style: const TextStyle(
                      color: Color.fromARGB(255, 219, 143, 30),
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Incorrect: $_incorrectCount',
                    style: const TextStyle(
                      color: Colors.red,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Rounds played: $_roundsPlayed/$_totalRounds',
                    style: const TextStyle(color: Colors.black87, fontSize: 17),
                  ),
                  if (hasResult) ...[
                    const SizedBox(height: 24),
                    Text(
                      didWin ? 'YOU WIN!' : 'YOU LOSE!',
                      style: TextStyle(
                        color: didWin ? const Color.fromARGB(255, 44, 190, 219) : Colors.red,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _restartGame,
                      child: const Text('Restart'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _numberButton(int number) {
    return SizedBox(
      height: 150,
      child: ElevatedButton(
        onPressed: _gameFinished ? null : () => _chooseNumber(number),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          '$number',
          style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
