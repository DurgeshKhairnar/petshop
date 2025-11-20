// import 'package:avatar_glow/avatar_glow.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:petshop/view/home.dart';

// class PaymentLast extends StatefulWidget {
//   const PaymentLast({super.key});

//   @override
//   State<PaymentLast> createState() => _PaymentLastState();
// }

// class _PaymentLastState extends State<PaymentLast> {
//   @override
//   Widget build(BuildContext context) {
//     final now = DateTime.now();
//     String time = DateFormat('d EEEE, M / y').format(now);
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Stack(
//         children: [
          
//           Container(
//             width: MediaQuery.of(context).size.width,
//             height:MediaQuery.of(context).size.height ,
//             decoration: const BoxDecoration(
//               color: Colors.green
//             ),
//           ),
//          Positioned(
//           top: 80,
//           left: 150,
//           child: AvatarGlow(
//           glowCount: 1,
//             child: SizedBox(
//             width: 100,
//             height: 100,
//             child: Image.asset("assets/check_250x250.png",fit: BoxFit.cover,),
//           ),
        
//           )),
//           const Positioned(
//             top: 200,
//             left: 110,
//             child:Text("Payment Successful",style: TextStyle(
//               fontSize: 17,
//               color: Colors.white,
//               fontWeight: FontWeight.bold
//             ),) ),
//              Positioned(
//             top: 220,
//             left: 115,
//             child:Text(time,style: TextStyle(
//               fontSize: 17,
//               color: Colors.yellow,
//               fontWeight: FontWeight.bold
//             ),) ),
//           Positioned(
//             top: 400,
//             child:Container(
//             width: MediaQuery.of(context).size.width,
//             height: MediaQuery.of(context).size.height,
//             decoration: const BoxDecoration(
//               color: Color.fromARGB(255, 39, 96, 41)
//             ),
//           )
//           ),
//           Center(
//             child: 
//             Container(
//               width: 350,
//               height: 200,
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(10)
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 20,top: 10),
//                         child: Container(
//                         width: 70,
//                         height: 70,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30)
//                         ),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(30),
//                           child: Image.asset("assets/flipkart.png",fit:BoxFit.cover,),
//                         ),
//                       ),),
//                       const SizedBox(width: 10,),
//                       const Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text("Flipkart",style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold
//                           ),),
//                            Text("\u20B91.00",style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold
//                           ),)
//                         ],
//                       )
//                     ],
//                   ),
//                   const SizedBox(height: 20,),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                      Padding(padding: const EdgeInsets.only(left: 20),
//                      child:  Container(
//                         width: 50,
//                         height: 50,
//                         decoration: BoxDecoration(
//                           color: Colors.purple,
//                           borderRadius: BorderRadius.circular(10)
//                         ),
//                         child: const Icon(Icons.article_outlined,color: Colors.white,),
//                       ),
//                      ),
//                      const SizedBox(width: 10,),
//                      const Text("View Details",style: TextStyle(
//                       color: Colors.purple
//                      ),),
//                     //  SizedBox(width: 18,),
//                        Padding(padding: const EdgeInsets.only(left: 20),
//                      child:  Container(
//                         width: 50,
//                         height: 50,
//                         decoration: BoxDecoration(
//                           color: Colors.purple,
//                           borderRadius: BorderRadius.circular(10)
//                         ),
//                         child: const Icon(Icons.share,color: Colors.white,),
//                       ),
//                      ),
//                      const SizedBox(width: 10,),
//                      const Text("Share Details",style: TextStyle(
//                       color: Colors.purple
//                      ),)
//                     ],
//                   )
//                 ],
//               ),
//             ),
//           ),
//           Positioned(
//             top: 740,
//             width: MediaQuery.of(context).size.width,
//             height: 70,
//             child: GestureDetector(
//               onTap:(){
//                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => Home(),));
//               },  
//               child: Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.black
//                 ),
//                 alignment: Alignment.center,
//               child: const Text("Done",style: TextStyle(
//                 color: Colors.purple,
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold
//               ),),
//                         ),
//             )),
         
//         ],
//       )
//     );
//   }
// }