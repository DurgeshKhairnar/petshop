import 'dart:async';
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:petshop/custom_snakebar.dart';


class Product{
  final String name;
  final String img;
  final String price;
  final String rating;
  final String size;
  final String discount;
   double total;
   int count = 0;
  final  Map weigth;
  final Map productdetails;

   Product({required this.name,required this.img,required this.price,required this.total,required this.discount,required this.size,required this.rating,required this.weigth,required this.productdetails,required this.count});
    factory Product.fromFirestore(DocumentSnapshot doc) {
    var data = doc.data() as Map<String, dynamic>;
    return Product(
        name:data['name'] ?? '',
        img:data['img'] ?? '',
        price:data['price'] ?? '',
        rating:data['rating'] ?? '',
        size:data['size'] ?? '',
        discount:data['discount'] ?? '',
        total:(data['total'] as num ).toDouble(),
        weigth:data['weight'] ?? '',
        productdetails:data['product details'] ?? '',
        count: 0,

    );
  }
    @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.name == name;
  }

  @override
  int get hashCode => name.hashCode;
}

class Prodetails extends ChangeNotifier{

  
   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
   
    List<Product> addtocart = [];

    int get cartlength => addtocart.length;
    double total = 0;
    bool flag = false;


    void addCart(BuildContext context ,Product  product){
      (addtocart.contains(product))? flag = true : flag = false;
      CustomSnakeBar.showSnakeBar(product.img,context,flag);
    if(!addtocart.contains(product)){
    addtocart.add(product);
        total += product.total;
        product.count++;
        log("$total");
    }
    notifyListeners();
   }



    int  getindex = -1;
    List<Product>? data;
    void getIndex(int index,List<Product> product){
      data = product;
      getindex = index;
      notifyListeners();
    }


   void removeIndex(int index){
     total -= double.tryParse(addtocart[index].price) ?? 0;
    log("$total");
    addtocart[index].count = 0;
    addtocart.removeAt(index);
    notifyListeners();
   }
  

  Stream<List<Product>>productStream(){
    return _firestore.collection('food').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Product.fromFirestore(doc))
          .toList();
    });
  }
}
