import 'package:flutter/material.dart';
import 'package:calculadora/screens/calculator_screen.dart';
import 'package:calculadora/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Calculadoras de la Tierra Media'),
      ),
      body: Column(
        children: [
          Expanded(
            child: 
              Image.asset('assets/images/map_middle_earth.jfif', fit: BoxFit.contain),
          ),
          Expanded(
            child: Center(
              child: SizedBox(
                width: 320,
                child: ListView.separated(
                  itemBuilder: (context, index) => ListTile(
                    leading: Icon( AppRoutes.menuOptions[index].icon),
                    title: Text(AppRoutes.menuOptions[index].name),
                    onTap: () {
                      Navigator.pushNamed(context, AppRoutes.menuOptions[index].route);
                    },
                  ), 
                  separatorBuilder: (context, index) => Divider(), 
                  itemCount: AppRoutes.menuOptions.length
                )
              )
            )
          )
        ] 
      )
    );
  }
}