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
      debugShowCheckedModeBanner: false,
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
  String input = "";
  String result = "0";

  final List<String> buttons = [
    "C",
    "DEL",
    "log",
    "sin",
    "cos",
    "√",
    "^",
    "/",
    "*",
    "-",
    "7",
    "8",
    "9",
    "+",
    "(",
    "4",
    "5",
    "6",
    ")",
    ".",
    "1",
    "2",
    "3",
    "0",
    "=",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 19, 3, 13),
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    input,
                    style: const TextStyle(fontSize: 32, color: Colors.white70),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    result,
                    style: const TextStyle(
                      fontSize: 48,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: GridView.builder(
              itemCount: buttons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                childAspectRatio: 1.2,
              ),
              itemBuilder: (context, index) {
                return buildButton(buttons[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(String text) {
    Color bg = const Color.fromARGB(255, 183, 156, 184);
    Color txt = Colors.white;

    if (text == "C" || text == "DEL") {
      bg = const Color.fromARGB(255, 226, 93, 250);
    } else if (["=", "/", "*", "-", "+"].contains(text)) {
      bg = const Color.fromARGB(255, 255, 121, 166);
    } else if (["sin", "cos", "log", "√", "^", "(", ")"].contains(text)) {
      bg = Colors.deepPurpleAccent[100]!;
    }

    return GestureDetector(
      onTap: () => onButtonPressed(text),
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: txt,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  void onButtonPressed(String btn) {
    setState(() {
      if (btn == "C") {
        input = "";
        result = "0";
      } else if (btn == "DEL") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else if (btn == "=") {
        try {
          String expr = input;
          if (expr.isEmpty) {
            result = "0";
            return;
          }

          expr = expr.replaceAll("√", "sqrt");

          int open = expr.split('(').length - 1;
          int close = expr.split(')').length - 1;

          for (int i = 0; i < open - close; i++) {
            expr += ")";
          }

          Parser p = Parser();
          Expression exp = p.parse(expr);
          ContextModel cm = ContextModel();
          double val = exp.evaluate(EvaluationType.REAL, cm);

          if (val % 1 == 0) {
            result = val.toInt().toString();
          } else {
            result = val.toString();
          }
        } catch (e) {
          result = "Ошибка";
        }
      } else if (btn == ".") {
        if (input.isEmpty) {
          input = "0.";
        } else {
          input += ".";
        }
      } else {
        input += btn;
      }
    });
  }
}
