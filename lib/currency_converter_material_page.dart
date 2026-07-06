import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatelessWidget{
  const CurrencyConverterMaterialPage({super.key});
  @override
  Widget build(BuildContext context) {
    final border=OutlineInputBorder(
      borderSide:BorderSide(
        width:2.0,
        style: BorderStyle.solid,
        strokeAlign:BorderSide.strokeAlignOutside,
      ),
      borderRadius:BorderRadius.all(Radius.circular(5)),

    );
    return  Scaffold(
      body: Center(
      child:Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
         const Text("0",
          style:TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,color: Colors.white
          ),
          ),
         Padding(
             padding: const EdgeInsets.all(8.0),
             child: TextField(
              style: TextStyle(
                color:Colors.black,
              ),
                decoration: InputDecoration(
                  hintText: "Enter the amount in USD",
                  hintStyle: const TextStyle(
                    color:Colors.black,
                  ),
                  prefixIcon: const Icon(Icons.monetization_on_outlined),
                  prefixIconColor: Colors.black,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder:border,
                  enabledBorder:border,
              ),
               keyboardType: TextInputType.numberWithOptions(
                 decimal: true,
               ),

             ),
           ),
          //button

        ],
      ),
      ),
      backgroundColor: Colors.blueGrey,
    );

  }
}