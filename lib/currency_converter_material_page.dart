import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatelessWidget{
  const CurrencyConverterMaterialPage({super.key});
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
      child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("0",
          style:TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
          ),
          TextField(
          style: TextStyle(
            color:Colors.black,
          ),
            decoration: InputDecoration(
              hintText: "Enter the amount in USD",
              hintStyle: TextStyle(
                color:Colors.black45,
              )

            ),
          )
        ],
      ),
      ),
      backgroundColor: Colors.white,
    );

  }
}