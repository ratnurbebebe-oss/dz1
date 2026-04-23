import 'package:flutter/material.dart';
import 'package:flutter_application_7/SuccesPage.dart';

class OrderPage extends StatelessWidget{
  final String ProduckTitle;
  OrderPage ({required this.ProduckTitle});
  @override
  Widget build(BuildContext context) {
   return Scaffold(
    appBar: AppBar(title: Text("Заказ и оплта "),),
    body: Padding(padding: EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Ваш заказ: ', 
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10,),


        Text(ProduckTitle),
        SizedBox(height: 20,),
        Text('Способ оплаты:',
        style:TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 16,),
        ListTile(
          leading: Icon(Icons.credit_card,
          ),
          title: Text('Банковская карта '),
        ),ListTile(
          leading: Icon(Icons.account_balance_wallet,
          ),
          title: Text('электроный кашелек '),
          ),
          SizedBox(width: double.infinity,
          child: ElevatedButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder:  (_)=> SuccesPage(ProduckTitle: ProduckTitle),),);
          
        },
           child: Text('оплтатить')
          ),
          ),


      ],
    ),),
   );
  }
}