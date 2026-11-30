import 'package:componentes_flutter/theme/app_theme.dart';
import 'package:componentes_flutter/widgets/custom_card_tipo1.dart';
import 'package:componentes_flutter/widgets/custom_card_tipo2.dart';
import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
   
  const CardScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tarjetas (cards)')  
      ,),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),//Para ejercer separación entre los botones.
         children: [
          CustomCardTipo1(),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Balon de futbol primario', imageUrl: 'https://t4.ftcdn.net/jpg/18/27/86/75/240_F_1827867559_0ea22v3Ykr9twrPa2ufP3WtLScGPdmNI.jpg'),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Partido fútbol americano', imageUrl: 'https://i.blogs.es/4e59fb/maxpixel.freegreatpicture.com-american-nfl-professional-football-pro-bowl-622880/1366_2000.jpg'),
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Jugada de partido', imageUrl: 'https://www.google.com/imgres?q=futbol%20americano%20.jpg'), //No pilla esta imagen
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Campo fútbol americano', imageUrl: 'https://www.google.com/imgres?q=futbol%20americano%20.jpg'), //No pilla esta imagen
          SizedBox(height: 10,),
          CustomCardTipo2(nombre: 'Balones de fútbol americano', imageUrl: 'https://www.google.com/imgres?q=futbol%20americano%20.jpg') //No pilla esta imagen
         ],
      ),
    );
  }
}