import 'package:calculadora/models/menu_options.dart';
import 'package:calculadora/screens/calculator_screen.dart';
import 'package:calculadora/screens/home_screen.dart';
import 'package:calculadora/theme/theme.dart';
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
      'Gondor': (BuildContext context) => Theme(
        data: AppTheme.gondorTheme, 
        child: CalculatorScreen(
          title: 'Calculadora de Gondor',
          operatorStyle: AppTheme.gondorOperatorStyle, 
          equalStyle: AppTheme.gondorEqualStyle, 
          displayColor: AppTheme.gondorDisplayColor, 
          resultStyle: AppTheme.gondorResultStyle, 
          previousStyle: AppTheme.gondorPreviousStyle, 
          )),
      'Elves': (BuildContext context) => Theme(
        data: AppTheme.elvesTheme, 
        child: CalculatorScreen(
          title: 'Calculadora Élfica',
          operatorStyle: AppTheme.elvesOperatorStyle, 
          equalStyle: AppTheme.elvesEqualStyle, 
          displayColor: AppTheme.elvesDisplayColor, 
          resultStyle: AppTheme.elvesResultStyle, 
          previousStyle: AppTheme.elvesPreviousStyle, 
          )),
      'Mordor': (BuildContext context) => Theme(
        data: AppTheme.mordorTheme, 
        child: CalculatorScreen(
          title: 'Calculadora de Mordor',
          operatorStyle: AppTheme.mordorOperatorStyle, 
          equalStyle: AppTheme.mordorEqualStyle, 
          displayColor: AppTheme.mordorDisplayColor, 
          resultStyle: AppTheme.mordorResultStyle, 
          previousStyle: AppTheme.mordorPreviousStyle, 
          )),
      'Dwarves': (BuildContext context) => Theme(
        data: AppTheme.dwarvesTheme, 
        child: CalculatorScreen(
          title: 'Calculadora Enana',
          operatorStyle: AppTheme.dwarvesOperatorStyle, 
          equalStyle: AppTheme.dwarvesEqualStyle, 
          displayColor: AppTheme.dwarvesDisplayColor, 
          resultStyle: AppTheme.dwarvesResultStyle, 
          previousStyle: AppTheme.dwarvesPreviousStyle, 
          )),
    });
    return appRoutes;
  }
}