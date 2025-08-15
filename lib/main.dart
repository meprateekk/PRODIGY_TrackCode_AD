import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF222222),
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 72.0, fontWeight: FontWeight.bold),
          headlineSmall: TextStyle(fontSize: 24.0, color: Colors.grey),
          bodyMedium: TextStyle(fontSize: 16.0),
        ),
        useMaterial3: true,
      ),
      home: const CalculatorHomePage(),
    );
  }
}

class CalculatorHomePage extends StatefulWidget {
  const CalculatorHomePage({super.key});

  @override
  State<CalculatorHomePage> createState() => _CalculatorHomePageState();
}

class _CalculatorHomePageState extends State<CalculatorHomePage> {
  String _expression = '';
  String _result = '0';

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'AC') {
        _expression = '';
        _result = '0';
      } else if (buttonText == 'DEL') {
        if (_expression.isNotEmpty) {
          _expression = _expression.substring(0, _expression.length - 1);
        }
      } else if (buttonText == '=') {
        try {
          Parser p = Parser();
          Expression exp = p.parse(_expression);
          ContextModel cm = ContextModel();
          _result = exp.evaluate(EvaluationType.REAL, cm).toString();
          if (_result.endsWith('.0')) {
            _result = _result.substring(0, _result.length - 2);
          }
          _expression = _result; // Keep the result for further calculations
        } catch (e) {
          _result = 'Error';
        }
      } else {
        if (_expression == '0' && buttonText != '.') {
          _expression = buttonText;
        } else {
          _expression += buttonText;
        }
      }
    });
  }

  Widget buildButton(String buttonText, Color buttonColor, {bool isLarge = false}) {
    return Expanded(
      flex: isLarge ? 2 : 1,
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(buttonText),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30.0),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20.0),
            elevation: 5,
          ),
          child: Text(
            buttonText,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.all(24.0),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      _expression,
                      style: const TextStyle(fontSize: 36, color: Colors.white70),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _result,
                      style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold, color: Colors.white),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1, color: Colors.white12),
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        buildButton('AC', const Color(0xFF505050)),
                        buildButton('DEL', const Color(0xFF505050)),
                        buildButton('%', const Color(0xFFFF9800)),
                        buildButton('/', const Color(0xFFFF9800)),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('7', const Color(0xFF333333)),
                        buildButton('8', const Color(0xFF333333)),
                        buildButton('9', const Color(0xFF333333)),
                        buildButton('*', const Color(0xFFFF9800)),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('4', const Color(0xFF333333)),
                        buildButton('5', const Color(0xFF333333)),
                        buildButton('6', const Color(0xFF333333)),
                        buildButton('-', const Color(0xFFFF9800)),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('1', const Color(0xFF333333)),
                        buildButton('2', const Color(0xFF333333)),
                        buildButton('3', const Color(0xFF333333)),
                        buildButton('+', const Color(0xFFFF9800)),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('0', const Color(0xFF333333), isLarge: true),
                        buildButton('.', const Color(0xFF333333)),
                        buildButton('=', const Color(0xFF00C853)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
