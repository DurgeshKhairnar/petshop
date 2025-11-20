import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:petshop/model/product.dart';
import 'package:petshop/view/addTocart.dart';
import 'package:petshop/view/search.dart';
import 'package:petshop/view/view_product.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _Home();
}

class _Home extends State<Home> {
  // bool isLoading = false;
  List<String> img = [
    "assets/poster.png",
    "assets/poster1.png",
    "assets/poster2.png",
    "assets/poster3.png",
  ];
  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<Prodetails>(context,listen:false);
    // final cartprovider = Provider.of<Cartprovider>(context,listen:false);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          automaticallyImplyLeading:false,
            toolbarHeight: 120,
            title:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text("PawMart",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.bold)),
                  Spacer(),
                  Consumer<Prodetails>(
                        builder: (context, productProvider, child) {
                    return productProvider.cartlength > 0 ?
                  SizedBox(
                    height:40,
                    width:40,
                    child:Stack(children: [
                      Positioned(
                          bottom:25,
                          left:20,
                          child: Container(
                              width:20,
                              height:20,
                              decoration:BoxDecoration(
                                shape:BoxShape.circle,
                                color:Colors.white
                              ),
                              alignment:Alignment.center,
                              child:
                              Text("${productProvider.cartlength}",style:TextStyle(
                                fontSize:10,
                                fontWeight:FontWeight.bold
                              )),
                            ),
                          ),
                      Positioned(
                        bottom:10,
                        left:10,
                        child: 
                      GestureDetector(
                        onTap:() {
                            Navigator.of(context).push(MaterialPageRoute(builder: (context) => Cart(),));
                        },
                        child: Icon(Icons.shopping_cart, color: Colors.white)),),
                  ],),) : Icon(Icons.shopping_cart, color: Colors.white);
                  })
                  
                ],
              ),
              SizedBox(
                width: 350,
                height: 50,
                child: TextField(
                 readOnly: true,
                  onTap:(){
                      Navigator.of(context).push(MaterialPageRoute(builder: (context) => Search(),));
                  },
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    hintText: "Search Clinics, Services and Food",
                    hintStyle: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                    ),
                    border: OutlineInputBorder(),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.transparent,
                          width: 1.5), // No border when unfocused
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                          color: Colors.white, width: 1.5), // Change this color
                    ),
                  ),
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ]),
            backgroundColor: Colors.deepOrange),
        body: SafeArea(
            child: SingleChildScrollView(
          child:  Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: Column(children: [
                    addverties(),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Text("Best Offers%",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ))
                      ],
                    ),
                    poster(),
                    Row(
                      children: [
                        Text("Get your order deliverd in just",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            )),
                            SizedBox(width:5),
                            Text("90mins",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ))
                      ],
                    ),
                    StreamBuilder<List<Product>>(
                            stream:productProvider.productStream(),
                            builder:(context, snapshot){
                            if(snapshot.connectionState == ConnectionState.waiting){
                                return Center(child: CircularProgressIndicator(),);
                            }
                            
                              if(!snapshot.hasData || snapshot.data!.isEmpty){
                                return Center(child: Text("No data in database"));
                              }
                              final product = snapshot.data!;
                              return GridView.builder(
                                shrinkWrap: true, // This ensures the grid does not take unnecessary space
                               physics: NeverScrollableScrollPhysics(), 
                                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2, // Number of columns
                               crossAxisSpacing: 8, // Space between columns
                               mainAxisSpacing: 8,
                               mainAxisExtent:370, // Space between rows
                                  ), 
                                itemCount:product.length,  
                              itemBuilder: (context,index){
                                return GestureDetector(
                                  onTap:(){
                                     productProvider.getIndex(index,product);
                                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => Viewproduct(),));
                                    setState((){});
                                  },
                                  child: Container(
                                    width:300,
                                    height:300,
                                    decoration:BoxDecoration(
                                      border:Border.all(
                                        color:const Color.fromARGB(255, 150, 143, 143)
                                      )
                                    ),
                                    child:Padding(
                                      padding: const EdgeInsets.symmetric(horizontal:5,vertical:5),
                                      child: Column(
                                        crossAxisAlignment:CrossAxisAlignment.start,
                                        children: [
                                            SizedBox(
                                              height:200,
                                              width:200,
                                              child: Image.network(product[index].img)),
                                            Row(
                                              children: [
                                                Text(product[index].rating),
                                                Icon(Icons.star,size:15)
                                              ],
                                            ),
                                            Flexible(
                                              child: Text(product[index].name,style:TextStyle(
                                                fontWeight:FontWeight.bold,
                                                fontSize:13,
                                              ),maxLines:2,overflow:TextOverflow.ellipsis),
                                            ),
                                             Row(children: [
                                              Text("\u20b9${product[index].price}",style:TextStyle(
                                              fontWeight:FontWeight.w500,
                                              color:Colors.red,
                                              fontSize:20
                                            )
                                            ),
                                            SizedBox(width:5,),
                                              Text(product[index].discount,style:TextStyle(
                                              fontWeight:FontWeight.w500,
                                              color:const Color.fromARGB(255, 25, 85, 27),
                                              fontSize:10
                                            )
                                            ),
                                             ],),
                                             Container(
                                              width:60,
                                              height:30,
                                              alignment:Alignment.center,
                                              decoration:BoxDecoration(
                                                borderRadius:BorderRadius.circular(10),
                                                border:Border.all(
                                                  color:Colors.black
                                                )
                                              ),
                                               child: Text(product[index].size,style:TextStyle(
                                                fontWeight:FontWeight.bold
                                                                                         )),
                                             ) ,    
                                            SizedBox(height: 10,),
                                            GestureDetector(
                                              onTap:(){
                                                    productProvider.addCart(context,product[index]);  
                                                   log("${product.length}");
                                                   setState(() {},);
                                              },
                                              child:
                                            Container(
                                              width:200,
                                              height:50,
                                              decoration:BoxDecoration(
                                                color:Colors.deepOrange
                                              ),
                                              alignment:Alignment.center,
                                              child:Text("ADD TO CART",style:TextStyle(
                                                color:Colors.white,
                                                fontWeight:FontWeight.bold
                                              ))
                                            ))
                                        ],),
                                    )
                                  ),
                                );
                              });
                            },
                          ),
                    
                  ])
                  )
                  ),
        ));
  }

  /// Advertiesment
  Widget addverties() {
    return Container(
        width: 380,
        height: 250,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 252, 231, 231),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(children: [
          SizedBox(
            height: 10,
          ),
          Text("Best Services",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              )),
          Text("Only for your pet",
              style: TextStyle(
                fontSize: 17,
              )),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              container(img: "assets/doctor4-rpng.png", text: "Consultation"),
              container(img: "assets/supliment.png", text: "Supplements"),
              container(img: "assets/food.png", text: "Food")
            ],
          )
        ]));
  }

  Widget container({required String img, required String text}) {
    return Container(
        width: 100,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
          border: Border.all(color: Colors.white),
        ),
        child: Column(children: [
          ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(img, fit: BoxFit.cover)),
          Spacer(),
          Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
        ]));
  }

  Widget poster() {
    return SizedBox(
      height: 220,
      child:  ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: img.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                    height: 300, width: 300, child: Image.asset(img[index])),
              );
            }),
    );
  }
}


 
                  