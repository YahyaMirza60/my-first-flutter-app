
import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Calculator',
      theme: ThemeData.dark(),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = 'welcome';
  double firstNumber = 0;
  String operator = '';
  bool newNumber = true;

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        display = '0';
        firstNumber = 0;
        operator = '';
        newNumber = true;
      } else if (value == '+' ||
          value == '-' ||
          value == '×' ||
          value == '÷') {
        firstNumber = double.tryParse(display) ?? 0;
        operator = value;
        newNumber = true;
      } else if (value == '=') {
        double secondNumber = double.tryParse(display) ?? 0;
        double result = 0;

        if (operator == '+') {
          result = firstNumber + secondNumber;
        } else if (operator == '-') {
          result = firstNumber - secondNumber;
        } else if (operator == '×') {
          result = firstNumber * secondNumber;
        } else if (operator == '÷') {
          if (secondNumber == 0) {
            display = 'Cannot divide by zero';
            operator = '';
            newNumber = true;
            return;
          }
          result = firstNumber / secondNumber;
        }

        display = result == result.roundToDouble()
            ? result.toInt().toString()
            : result.toString();

        operator = '';
        newNumber = true;
      } else {
        if (newNumber) {
          display = value;
          newNumber = false;
        } else {
          display += value;
        }
      }
    });
  }

  Widget buildButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          onPressed: () => buttonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor:
                ['+', '-', '×', '÷', '='].contains(text)
                    ? Colors.orange
                    : Colors.grey.shade800,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(22),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Calculator'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(25),
              child: Text(
                display,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          Row(children: [
            buildButton('7'),
            buildButton('8'),
            buildButton('9'),
            buildButton('÷'),
          ]),
          Row(children: [
            buildButton('4'),
            buildButton('5'),
            buildButton('6'),
            buildButton('×'),
          ]),
          Row(children: [
            buildButton('1'),
            buildButton('2'),
            buildButton('3'),
            buildButton('-'),
          ]),
          Row(children: [
            buildButton('C'),
            buildButton('0'),
            buildButton('='),
            buildButton('+'),
          ]),
        ],
      ),
    );
  }
}
