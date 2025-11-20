
import 'package:flutter/material.dart';
import 'package:petshop/model/product.dart';
import 'package:provider/provider.dart';

class Viewproduct extends StatefulWidget{
  const Viewproduct({super.key});
  @override
  State<Viewproduct>createState()=>_Viewproduct();
}

class _Viewproduct extends State<Viewproduct>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor:Colors.white,
      body:SafeArea(
        child: SizedBox.expand(
          child:Padding(
            padding: const EdgeInsets.symmetric(horizontal:10),
            child: Consumer<Prodetails>(
              builder:(context, product, child) {
                final data = product.data!;
              return  Column(
                  mainAxisAlignment:MainAxisAlignment.center,
                  crossAxisAlignment:CrossAxisAlignment.start,
                children:[
                     Image.network(data[product.getindex].img),
                     SizedBox(height:10,),
                     Container(
                              width:80,
                              height:40,
                              decoration:BoxDecoration(
                                border:Border.all(
                                  color:Colors.black
                                ),
                                borderRadius:BorderRadius.circular(10)
                              ),
                              alignment:Alignment.center,
                              child:Text(" ${data[product.getindex].size}")
                            ),
                            SizedBox(height:10,),
                     Text(data[product.getindex].name,style:TextStyle(
                        fontWeight:FontWeight.bold,
                        fontSize:15
                     )),
                      SizedBox(height:10,),
                      Row(children: [
                          Text(" \u20b9${data[product.getindex].price}",style:TextStyle(
                        fontWeight:FontWeight.bold,
                        fontSize:30
                     )),
                     Spacer(),
                     Icon(Icons.star,size:15,color:Colors.deepOrange),
                     Text(data[product.getindex].rating,style:TextStyle(
                        fontWeight:FontWeight.bold,
                        fontSize:15
                     )),
                     SizedBox(width:10,),
                      ],),
                      Text("Packed Size",style:TextStyle(
                        fontWeight:FontWeight.w500,
                        fontSize:20
                     )),
                     SizedBox(height:10,), 
                      Row(
                        children: [
                            Container(
                              width:80,
                              height:40,
                              decoration:BoxDecoration(
                                border:Border.all(
                                  color:Colors.black
                                ),
                                borderRadius:BorderRadius.circular(10)
                              ),
                              alignment:Alignment.center,
                              child:Text(" ${data[product.getindex].weigth['1kg']}Kg")
                            ),
                            SizedBox(width:10),
                            Container(
                              width:80,
                              height:40,
                              decoration:BoxDecoration(
                                border:Border.all(
                                  color:Colors.black
                                ),
                                borderRadius:BorderRadius.circular(10)
                              ),
                              alignment:Alignment.center,
                              child:Text(" ${data[product.getindex].weigth['500gm']}gm")
                            )   
                      ],)  ,             
                SizedBox(height:10,), 
                Text("Product Details",style:TextStyle(
                        fontWeight:FontWeight.w500,
                        fontSize:20
                     )),
                     SizedBox(height:10,), 
                      Row(
                        children: [
                            Expanded(
                              child: Container(
                                width:80,
                                height:50,
                                decoration:BoxDecoration(
                                  border:Border.all(
                                    color:Colors.black
                                  ),
                                  borderRadius:BorderRadius.circular(10)
                                ),
                                alignment:Alignment.center,
                                child:Text(" ${data[product.getindex].productdetails['food type']}")
                              ),
                            ),
                            SizedBox(width:10),
                            Expanded(
                            child:Container(
                              width:80,
                              height:50,
                              decoration:BoxDecoration(
                                border:Border.all(
                                  color:Colors.black
                                ),
                                borderRadius:BorderRadius.circular(10)
                              ),
                              alignment:Alignment.center,
                              child:Padding(
                                padding: const EdgeInsets.all(3),
                                child: Text(" ${data[product.getindex].productdetails['ingredients']}"),
                              )
                            ) )  
                      ],)               
                
                ]
              ); 
              },
            ),
          )
        ),
      )
    );
  }
}