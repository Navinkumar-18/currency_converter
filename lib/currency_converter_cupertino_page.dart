import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() => _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState extends State <CurrencyConverterCupertinoPage>{
  double result=0;
  final TextEditingController txt=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return  CupertinoPageScaffold(
      navigationBar:const CupertinoNavigationBar(
        backgroundColor:  CupertinoColors.systemGrey,
        middle:Text("Currency Converter"),
        
      ),
      backgroundColor: CupertinoColors.systemGrey,
      child: Center(
        child:Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '₹ ${result !=0? result.toStringAsFixed(2):result.toStringAsFixed(0)}',
                style:const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,color: Colors.white
                ),
              ),
             CupertinoTextField(
                controller:txt,
                style:const TextStyle(
                  color:CupertinoColors.black,
                ),
                decoration: BoxDecoration(
                  border: Border.all(),
                  borderRadius: BorderRadius.circular(5),
                  color:CupertinoColors.white,

                ),
                placeholder: "Enter the amount in USD ",
                prefix: Icon(CupertinoIcons.money_dollar),
                  
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),

              ),
              const SizedBox(height: 20),
              //button
              CupertinoButton(
                  onPressed: (){
                    setState(() {
                      result=double.parse(txt.text)*95.37;
                    });
                  


                  },
                  color: CupertinoColors.black,
                  
                  
                  
                  

                  child: const Text("Convert")
              ),

            ],
          ),
        ),
      ),

    );
  }
}
