import 'package:flutter/material.dart';


class CMaterialPage extends StatefulWidget{
  const CMaterialPage({super.key});

  @override
   State createState(){
    return _MaterialPageState();
  }
}
class _MaterialPageState extends State{
   double result=0;
   final TextEditingController txt=TextEditingController();
 @override
  void dispose() {
    txt.dispose();
    super.dispose();
  }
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
     appBar: AppBar(
       foregroundColor: Colors.white,
       backgroundColor: Colors.blueGrey,
       elevation: 0,
       title:Text("Currency Converter"),
       centerTitle: true,
     ),
     backgroundColor: Colors.blueGrey,
     body: Center(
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
             TextField(
               controller:txt,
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
               keyboardType: const TextInputType.numberWithOptions(
                 decimal: true,
               ),

             ),
             const SizedBox(height: 20),
             //button
             ElevatedButton(
                 onPressed: (){
                   setState(() {
                     result=double.parse(txt.text)*95.37;
                   });


                 },
                 // style:ButtonStyle(
                 //   elevation:const  WidgetStatePropertyAll(20),
                 //   backgroundColor:const WidgetStatePropertyAll(Colors.black),
                 //   foregroundColor: const WidgetStatePropertyAll(Colors.white),
                 //   minimumSize:const  WidgetStatePropertyAll(Size(double.infinity,50)),
                 //   shape: WidgetStatePropertyAll(
                 //     RoundedRectangleBorder(
                 //       borderRadius: BorderRadius.circular(5),
                 //       // side:const BorderSide(
                 //       //   color: Colors.black,
                 //       //   width: 2.0,
                 //       // )
                 //     )
                 //   ),
                 // ),
                 style:ElevatedButton.styleFrom(
                   backgroundColor: Colors.black,
                   foregroundColor: Colors.white,
                   minimumSize: const Size(double.infinity, 50),
                   shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                 ),

                 child: const Text("Convert")
             ),

           ],
         ),
       ),
     ),
     
   );

 }
}
