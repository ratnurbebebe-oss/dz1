import 'package:flutter/material.dart';

class SuccesPage extends StatelessWidget {
  final String ProduckTitle;

  const SuccesPage ({required this.ProduckTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: const Text('Готово'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
Icons.check_circle,
color: Colors.green,
size: 100,
            ),
            SizedBox(height: 20,),
             Text('Заказ успешно офрмлен',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          SizedBox(height: 19,),
          Text(ProduckTitle),
          SizedBox(height: 30,),
          ElevatedButton(onPressed: (){
            Navigator.popUntil(context, (Route)=> Route.isFirst);
          }, child: const Text('Вернуться в каталог'),)
          ],
        ),
      ),
    );
  } 
} 