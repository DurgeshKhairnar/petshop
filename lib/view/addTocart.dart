
import 'package:flutter/material.dart';
import 'package:petshop/model/product.dart';
import 'package:petshop/view/validation.dart';
import 'package:provider/provider.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});
  @override
  State<Cart> createState() => _Cart();
}

class _Cart extends State<Cart> {
  @override
  void initState() {
    super.initState();
  }

  // double totalAmmount = 0;
  int count = 1;
  @override
  Widget build(BuildContext context) {
    // final cart = Provider.of<Prodetails>(context);
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
            backgroundColor: Colors.white,
            title: Text("Cart",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30))),
        body: SafeArea(
            child: ListView(children: [
          SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text("Subtotl ",
                              style: TextStyle(
                                fontSize: 20,
                                // fontWeight:FontWeight.bold,
                              )),
                          Consumer<Prodetails>(
                            builder: (context, cart, child) {
                              return Text("\u20b9${cart.total}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ));
                            },
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      GestureDetector(
                        onTap:(){
                          Showbottomsheet1();
                        },
                     child: Container(
                          width: 300,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.deepOrange,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Proceed to Buy",
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    )),
                                SizedBox(
                                  width: 10,
                                ),
                                Consumer<Prodetails>(
                                    builder: (context, cart, child) {
                                  return Text("(${cart.addtocart.length} item)",
                                      style: TextStyle(
                                        fontSize: 17,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ));
                                }),
                              ])),
                     ), SizedBox(
                        height: 10,
                      ),
                      Flexible(
                        child: Consumer<Prodetails>(
                            builder: (context, cart, child) {
                          return ListView.builder(
                              shrinkWrap: true,
                              padding: EdgeInsets.zero,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: cart.addtocart.length,
                              itemBuilder: (context, index) {
                                final product = cart.addtocart[index];

                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Container(
                                      width: 210,
                                      height: 170,
                                      decoration: BoxDecoration(
                                          border: Border.all(
                                              color: const Color.fromARGB(
                                                  255, 218, 211, 211))),
                                      child: Column(
                                        children: [
                                          Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                SizedBox(
                                                  height: 120,
                                                  width: 120,
                                                  child: Image.network(
                                                      product.img),
                                                ),
                                                SizedBox(width: 10),
                                                Expanded(
                                                    child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(product.name,
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                            fontSize: 15,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold)),
                                                    Text(
                                                        "size - ${product.size}",
                                                        style: TextStyle(
                                                            color:
                                                                Colors.grey)),
                                                    SizedBox(
                                                      height: 5,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Text(
                                                            " \u20b9${cart.addtocart[index].total}",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 20,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold)),
                                                        Spacer(),
                                                        IconButton(
                                                          onPressed: () {
                                                            cart.removeIndex(
                                                                index);
                                                                // cart.flag = false;
                                                          },
                                                          icon: Icon(
                                                              Icons.delete),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                )),
                                              ]),
                                          SizedBox(
                                            height: 5,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 5),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                inputQty(
                                                    width: 130,
                                                    height: 40,
                                                    count: cart
                                                        .addtocart[index].count,
                                                    iconSize: 25,
                                                    onTap1: () {
                                                      setState(
                                                        () {
                                                          if (cart
                                                                  .addtocart[
                                                                      index]
                                                                  .count >
                                                              1) {
                                                            cart
                                                                .addtocart[
                                                                    index]
                                                                .count--;
                                                            cart
                                                                .addtocart[
                                                                    index]
                                                                .total = (double.tryParse(cart
                                                                        .addtocart[
                                                                            index]
                                                                        .price) ??
                                                                    0) *
                                                                cart
                                                                    .addtocart[
                                                                        index]
                                                                    .count;
                                                            cart.total -= double
                                                                    .tryParse(cart
                                                                        .addtocart[
                                                                            index]
                                                                        .price) ??
                                                                0;
                                                          }
                                                        },
                                                      );
                                                    },
                                                    onTap2: () {
                                                      setState(
                                                        () {
                                                          cart.addtocart[index]
                                                              .count++;
                                                          cart.addtocart[index]
                                                              .total = (double.tryParse(cart
                                                                      .addtocart[
                                                                          index]
                                                                      .price) ??
                                                                  0) *
                                                              cart
                                                                  .addtocart[
                                                                      index]
                                                                  .count;
                                                          cart.total += double
                                                                  .tryParse(cart
                                                                      .addtocart[
                                                                          index]
                                                                      .price) ??
                                                              0;
                                                        },
                                                      );
                                                    }),
                                                SizedBox(
                                                  width: 10,
                                                ),
                                              ],
                                            ),
                                          )
                                        ],
                                      )),
                                );
                              });
                        }),
                      ),
                      Container(
                          width: 350,
                          height: 115,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color:const Color.fromARGB(255, 247, 245, 245)
                            ),
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Total MRP:",
                                        style: TextStyle(
                                          fontSize: 15,
                                         
                                        )),
                                     Consumer<Prodetails>(
                            builder: (context, cart, child) {
                              return Text("\u20b9${cart.total}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ));
                            },
                          )
                                  ],
                                ),
                                 Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Delivery:",
                                        style: TextStyle(
                                          fontSize: 15,
                                         
                                        )),
                                     Consumer<Prodetails>(
                            builder: (context, cart, child) {
                              return Text("\u20b90.00",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ));
                            },
                          )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Total Oreder:",
                                        style: TextStyle(
                                          fontSize: 15,
                                         
                                        )),
                                     Consumer<Prodetails>(
                            builder: (context, cart, child) {
                              return Text("\u20b9${cart.total}",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                  ));
                            },
                          )
                                  ],
                                ),
                              ],
                            ),
                          ))
                    ]),
              )),
        ])));
  }

 void Showbottomsheet1(){
      showModalBottomSheet(
        isScrollControlled: true,
        context: context, builder: (context){
          return Padding(
            padding: EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child:Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
              Text("UPI",style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),),
            
            const SizedBox(height: 10,),
            Container(
              width: MediaQuery.of(context).size.width,
            ),
            Padding(padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                GestureDetector(
                  onTap:(){
                    Navigator.push(
                    context,
                  MaterialPageRoute(builder: (context) => Validation()),  
                  );
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                     
                    ),
                    child:ClipRRect(
                     borderRadius: BorderRadius.circular(25),
                     child: Image.asset("assets/symbol.png",fit: BoxFit.cover,),
                    ),
                  ),
                ),
                const SizedBox(width: 15,),
                Text("PhonePay",style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
                  
              ],
            ),
            ),
             Center(child:  SizedBox(
                      height: 1, // Line height
                      width:  MediaQuery.of(context).size.width, // Full width of the screen
                      child: const DecoratedBox(
                        decoration: BoxDecoration(color: Colors.grey),
                      ),
                    ),),
                    Padding(padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                   
                  ),
                  child:ClipRRect(
                   borderRadius: BorderRadius.circular(25),
                   child: Image.asset("assets/images.jpeg",fit: BoxFit.cover,),
                  ),
                ),
                const SizedBox(width: 15,),
                Text("GooglePay",style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
                  
              ],
            ),
            ),
             Center(child:  SizedBox(
                      height: 1, // Line height
                      width:  MediaQuery.of(context).size.width, // Full width of the screen
                      child: const DecoratedBox(
                        decoration: BoxDecoration(color: Colors.grey),
                      ),
                    ),),
                     Padding(padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                   
                  ),
                  child:ClipRRect(
                   borderRadius: BorderRadius.circular(25),
                   child: Image.asset("assets/upi_500x236.png",fit: BoxFit.fill,),
                  ),
                ),
                const SizedBox(width: 15,),
                Text("UPI ID",style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold
                ),),
                  
              ],
            ),
            ),
              ],
            ), 
          );
        });
    }
    
    
  Widget inputQty(
      {required double width,
      required double height,
      required Function() onTap1,
      required Function() onTap2,
      required double iconSize,
      required int count}) {
    return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            borderRadius: BorderRadius.circular(10)),
        alignment: Alignment.center,
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
          GestureDetector(
            onTap: onTap1,
            child: Icon(Icons.remove, size: iconSize),
          ),
          Text("$count"),
          GestureDetector(
            onTap: onTap2,
            child: Icon(Icons.add, size: iconSize),
          ),
        ]));
  }
}
        
                                                                            
                                                                        
  // Spacer(),
  //                                             GestureDetector(
  //                                               onTap: () {
  //                                                 setState(() {
  //                                                   showBottom();
  //                                                 });
  //                                               },
  //                                               child: Container(
  //                                                   width: 100,
  //                                                   height: 35,
  //                                                   decoration: BoxDecoration(
  //                                                       color:
  //                                                           Colors.deepOrange,
  //                                                       borderRadius:
  //                                                           BorderRadius
  //                                                               .circular(10)),
  //                                                   alignment: Alignment.center,
  //                                                   child: Text("Buy",
  //                                                       style: TextStyle(
  //                                                           color: Colors.white,
  //                                                           fontWeight:
  //                                                               FontWeight
  //                                                                   .bold))),
  //                                             ),
                                                                                                             
                                              