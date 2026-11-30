import 'package:flutter/material.dart';

class AlertScreen extends StatelessWidget {
   
  const AlertScreen({Key? key}) : super(key: key);
  
  void displayDialog(BuildContext context){ //Para crear un mensaje de alerta que salga al presionar el boton de abajo de 'Mostrar Alerta'
    showDialog(
      barrierDismissible: true, //Al estar a true hace que se pueda quitar el mensaje de alerta, Si esta a false no se puede quitar el mensaje de alerta.
      context: context, 
      builder: (context){
        return AlertDialog(
          title: Text('Alerta'),
          content: Text('Este es el contenido del mensaje de alerta'),
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
         child: ElevatedButton(
          onPressed: () => displayDialog(context), 
          child: Text('Mostrar Alerta', style: TextStyle(color: Colors.white)),
          )
      ),
      floatingActionButton: FloatingActionButton( //Boton para ir atras
        child: Icon(Icons.close),
        onPressed: () => Navigator.pop(context) //Para que se abra la alerta
      ),
    );
  }
}