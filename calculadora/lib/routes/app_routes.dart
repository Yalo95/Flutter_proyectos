import 'package:calculadora/models/menu_options.dart';
import 'package:calculadora/screens/calculator_screen.dart';
import 'package:calculadora/screens/home_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {

  static const initialRoute = 'home';

  static final menuOptions = <MenuOptions>[
    MenuOptions(route: 'Gondor', icon: Icons.castle, name:'Gondor'),
    MenuOptions(route: 'Elves', icon: Icons.forest, name:'Elves'),
    MenuOptions(route: 'Mordor', icon: Icons.local_fire_department, name:'Mordor'),
    MenuOptions(route: 'Dwarves', icon: Icons.hardware, name:'Dwarves')
  ];

  static Map<String, Widget Function(BuildContext)> getAppRoutes() {
    
    Map<String, Widget Function(BuildContext)> appRoutes = {};
    
    appRoutes.addAll({'home': (BuildContext context) => HomeScreen(),
      'Gondor': (BuildContext context) => CalculatorScreen(),
      'Elves': (BuildContext context) => CalculatorScreen(),
      'Mordor': (BuildContext context) => CalculatorScreen(),
      'Dwarves': (BuildContext context) => CalculatorScreen()
    });
    return appRoutes;
  }
}