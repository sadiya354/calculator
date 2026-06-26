import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Calculator extends StatefulWidget {
  Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String input = "";

  String output = "0";

  Widget button(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () {
            buttonpressed(text);
          },
          child: Text(text),

          style: ElevatedButton.styleFrom(
            backgroundColor: text == "=" ? Colors.orange : Colors.black54,
            foregroundColor: Colors.white,
            fixedSize: Size(50, 50),
            shape: CircleBorder(),
          ),
        ),
      ),
    );
  }

  String evaluateexp(String expression) {
    expression = expression.replaceAll("x", "*").replaceAll("÷", "/");
    Parser p = Parser();
    Expression exp = p.parse(expression);
    ContextModel cm = ContextModel();
    double result = exp.evaluate(EvaluationType.REAL, cm);
    return result.toString();
  }

  void buttonpressed(String value) {
    setState(() {
      if (value == "AC") {
        input = "";
        output = "0";
      } else if (value == "⌫") {
        input = input.isNotEmpty ? input.substring(0, input.length - 1) : "";
      } else if (value == "=") {
        try {
          output = evaluateexp(input);
        } catch (e) {
          output = "Error";
        }
      } else {
        input = input + value;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [Text(input), Text(output)],
              ),
            ),
          ),
          Row(children: [button("AC"), button("%"), button("⌫"), button("÷")]),
          Row(children: [button("7"), button("8"), button("9"), button("x")]),
          Row(children: [button("4"), button("5"), button("6"), button("-")]),
          Row(children: [button("1"), button("2"), button("3"), button("+")]),
          Row(children: [button("00"), button("0"), button("."), button("=")]),
        ],
      ),
    );
  }
}
