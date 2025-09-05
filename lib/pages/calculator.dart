import 'package:calculator_flutter/themes/colors.dart';
import 'package:calculator_flutter/utils/n_button.dart';
import 'package:calculator_flutter/utils/o_button.dart';
import 'package:calculator_flutter/utils/s_buttono.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  var input = "";
  var result = "";

  void clculateResult() {
    var parser = GrammarParser();
    String finalInput = input.replaceAll("x", "*");
    Expression exp = parser.parse(finalInput);
    ContextModel cm = ContextModel();
    RealEvaluator evaluator = RealEvaluator(cm);
    num eval = evaluator.evaluate(exp);

    setState(() {
      result = "= ${eval.toString()}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MyColors.bgColor,

      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,

          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xffFFFFFF),
                Color.fromARGB(255, 103, 176, 245),
                Color.fromARGB(255, 146, 197, 248),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 5, 10, 25),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        input,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                          fontSize: 30,
                        ),
                      ),

                      SizedBox(height: 50),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            result,
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: Colors.black,
                              fontSize: 25,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          MyOButton(
                            text: "AC",
                            onPressed: () {
                              setState(() {
                                input = "";
                                result = "";
                              });
                            },
                          ),

                          MyOButton(
                            text: "%",
                            onPressed: () {
                              setState(() {
                                input += "%";
                              });
                            },
                          ),

                          MyOButton(
                            text: "DEL",
                            onPressed: () {
                              setState(() {
                                if (input.isNotEmpty) {
                                  input = input.substring(0, input.length - 1);
                                } else {
                                  input = "";
                                  result = "";
                                }
                              });
                            },
                          ),

                          MyOButton(
                            text: "/",
                            onPressed: () {
                              setState(() {
                                input += "/";
                              });
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          MyNButton(
                            text: "7",
                            onPressed: () {
                              setState(() {
                                input += "7";
                              });
                            },
                          ),

                          MyNButton(
                            text: "8",
                            onPressed: () {
                              setState(() {
                                input += "8";
                              });
                            },
                          ),

                          MyNButton(
                            text: "9",
                            onPressed: () {
                              setState(() {
                                input += "9";
                              });
                            },
                          ),

                          MyOButton(
                            text: "x",
                            onPressed: () {
                              setState(() {
                                input += "x";
                              });
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          MyNButton(
                            text: "4",
                            onPressed: () {
                              setState(() {
                                input += "4";
                              });
                            },
                          ),

                          MyNButton(
                            text: "5",
                            onPressed: () {
                              setState(() {
                                input += "5";
                              });
                            },
                          ),

                          MyNButton(
                            text: "6",
                            onPressed: () {
                              setState(() {
                                input += "6";
                              });
                            },
                          ),

                          MyOButton(
                            text: "-",
                            onPressed: () {
                              setState(() {
                                input += "-";
                              });
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          MyNButton(
                            text: "1",
                            onPressed: () {
                              setState(() {
                                input += "1";
                              });
                            },
                          ),

                          MyNButton(
                            text: "2",
                            onPressed: () {
                              setState(() {
                                input += "2";
                              });
                            },
                          ),

                          MyNButton(
                            text: "3",
                            onPressed: () {
                              setState(() {
                                input += "3";
                              });
                            },
                          ),

                          MyOButton(
                            text: "+",
                            onPressed: () {
                              setState(() {
                                input += "+";
                              });
                            },
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                        children: [
                          MyNButton(
                            text: "00",
                            onPressed: () {
                              setState(() {
                                input += "00";
                              });
                            },
                          ),

                          MyNButton(
                            text: "0",
                            onPressed: () {
                              setState(() {
                                input += "0";
                              });
                            },
                          ),

                          MyNButton(
                            text: ".",
                            onPressed: () {
                              setState(() {
                                input += ".";
                              });
                            },
                          ),

                          MySButton(
                            text: "=",
                            height: 70,
                            width: 70,
                            onPressed: clculateResult,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
