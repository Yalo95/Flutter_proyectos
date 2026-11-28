import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:calculadora/theme/theme.dart';
import 'package:calculadora/models/app_logic.dart';

class CalculatorScreen extends StatefulWidget{
  
  final ButtonStyle operatorStyle;
  final ButtonStyle equalStyle;
  final Color displayColor;
  final TextStyle resultStyle;
  final TextStyle previousStyle;
  final String title;

  const CalculatorScreen({Key? key,
    required this.operatorStyle,
    required this.equalStyle,
    required this.displayColor,
    required this.resultStyle,
    required this.previousStyle,
    required this.title
  }) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {

  AppLogic logic = AppLogic();
  

  @override
    Widget build(BuildContext context){
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title)
        ),
        body:
            Column(
              children: [
                Expanded( //Display. El expanded es para que ocupe toda la pantalla posible, sin que sobre nada.
                  child: Container(
                    alignment: Alignment.bottomRight,
                    padding: EdgeInsets.all(20),
                    color: Color(widget.displayColor),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(logic.previous, style: widget.previousStyle),
                        Text(logic.result, style: widget.resultStyle)
                      ]
                    )
                  )
                ),
                Row(
                  children: [
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("%"), 
                          onPressed: (){
                            setState(() {
                              logic.percent();
                            });
                          },
                        ),
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("CE"),
                          onPressed: (){
                            setState(() {
                              logic.clearEntry();
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("C"),
                          onPressed: (){
                            setState(() {
                              logic.clear();
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Icon(Icons.backspace_outlined), //Icono de borrado con flecha
                          onPressed: (){
                            setState(() {
                              logic.deleteLast();
                            });
                          }
                        )
                      )
                    ),
                  ]
                ),
                Row(
                  children: [
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("1/x"),
                          onPressed: (){
                            setState(() {
                              logic.inverse();
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("x²"),
                          onPressed: (){
                            setState(() {
                              logic.square();
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("√x"),
                          onPressed: (){
                            setState(() {
                              logic.squareRoot();
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Icon(CupertinoIcons.divide),
                          style: widget.operatorStyle,
                          onPressed: (){
                            setState(() {
                              logic.addOperator('/');
                            });
                          }
                        )
                      )
                    ),
                  ]
                ),
                Row(
                  children: [
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("1"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("1");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("2"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("2");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("3"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("3");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Icon(Icons.add),
                          style: widget.operatorStyle,
                          onPressed: (){
                            setState(() {
                              logic.addOperator("+");
                            });
                          }
                        )
                      )
                    )
                  ]
                ),
                Row (
                  children: [
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("4"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("4");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("5"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("5");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("6"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("6");
                            });
                          }
                        )
                      )
                    ),
                     Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Icon(Icons.remove),
                          style: widget.operatorStyle,
                          onPressed: (){
                            setState(() {
                              logic.addOperator("-");
                            });
                          }
                        )
                      )
                    )
                  ]
                ),
                Row (
                  children: [
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("7"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("7");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("8"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("8");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("9"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("9");
                            });
                          }
                        )
                      )
                    ), 
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Icon(Icons.close),
                          style: widget.operatorStyle, 
                          onPressed: (){
                            setState(() {
                              logic.addOperator("*");
                            });
                          }
                        )
                      )
                    ),
                  ]
                ),
                Row (
                  children: [
                   Expanded( 
                    child: Padding(
                      padding: EdgeInsets.all(4),
                      child: ElevatedButton(
                        child: Text("+/-"),
                        onPressed: (){
                          setState(() {
                            logic.toggleSign();
                          });
                        }
                      )
                    )
                   ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text("0"),
                          onPressed: (){
                            setState(() {
                              logic.addDigit("0");
                            });
                          }
                        )
                      )
                    ),
                    Expanded( 
                      child: Padding(
                        padding: EdgeInsets.all(4),
                        child: ElevatedButton(
                          child: Text(","), 
                          onPressed: (){
                            setState(() {
                              logic.addDecimal();
                            });
                          }
                        )
                      )
                    ),
                   Expanded( 
                    child: Padding(
                      padding: EdgeInsets.all(4),
                      child: ElevatedButton(
                          child: Icon(Icons.drag_handle),
                          style: widget.equalStyle,
                          onPressed: (){
                            setState(() {
                              logic.calculate();
                            });
                          } 
                        )
                      )
                    )
                  ]
                )
              ],
          ),
      );
    }
}