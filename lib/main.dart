import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

// Root app widget
class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Calculator",
      home: const CalculatorScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Main screen with calculator
class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0"; // Shows what’s on screen
  String num1 = "";     // First number
  String num2 = "";     // Second number
  String op = "";       // Operator (+ - * /)

  // Handles button presses
  void press(String val) {
    setState(() {
      // If number or dot pressed
      if ("0123456789.".contains(val)) {
        if (op.isEmpty) {
          num1 += val;
          display = num1 + op + num2;
        } else {
          num2 += val;
          display = num1 + op + num2;
        }
      }
      // If operator pressed
      else if ("+-*/".contains(val)) {
        if (num1.isNotEmpty) {
          op = val;
          display = num1 + op;
        }
      }
      // Clear everything
      else if (val == "C") {
        num1 = "";
        num2 = "";
        op = "";
        display = "0";
      }
      // Equals pressed do calculation
      else if (val == "=") {
        if (num1.isNotEmpty && num2.isNotEmpty) {
          double n1 = double.parse(num1);
          double n2 = double.parse(num2);
          double res = 0;

          if (op == "+") res = n1 + n2;
          if (op == "-") res = n1 - n2;
          if (op == "*") res = n1 * n2;
          if (op == "/") {
            // Handle divide by zero
            if (n2 == 0) {
              display = "Undefined";
              num1 = "";
              num2 = "";
              op = "";
              return;
            } else {
              res = n1 / n2;
            }
          }

          // Show clean result (no .0 if whole number)
          if (res % 1 == 0) {
            display = res.toInt().toString();
          } else {
            display = res.toString();
          }

          num1 = display;
          num2 = "";
          op = "";
        }
      }
    });
  }

  // Builds calculator button
  Widget button(String text, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.all(24),
          ),
          onPressed: () => press(text),
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // UI Layout
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Calculator App by Melkamu Gebre",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // Display area
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(
                display,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          // Calculator rows
          Row(children: [button("7", Colors.grey.shade800), button("8", Colors.grey.shade800), button("9", Colors.grey.shade800), button("/", Colors.orange)]),
          Row(children: [button("4", Colors.grey.shade800), button("5", Colors.grey.shade800), button("6", Colors.grey.shade800), button("*", Colors.orange)]),
          Row(children: [button("1", Colors.grey.shade800), button("2", Colors.grey.shade800), button("3", Colors.grey.shade800), button("-", Colors.orange)]),
          Row(children: [button("0", Colors.grey.shade800), button(".", Colors.grey.shade800), button("=", Colors.green), button("+", Colors.orange)]),
          Row(children: [button("C", Colors.red)]),
        ],
      ),
    );
  }
}