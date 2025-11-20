import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Clinic{
  final String name;
  final String docotrImg;
  final String ex;
  final String degree;
  final List<dynamic> services;

  Clinic({required this.name,required this.docotrImg,required this.ex,required this.degree,required this.services,});
  factory Clinic.fromFirestore(DocumentSnapshot doc){
    var data = doc.data() as Map<String,dynamic>;
    return Clinic(
      name:data['name'] ?? '',
      degree:data['degree'] ?? '',
      ex:data['ex'] ?? '',
      docotrImg:data['img'] ?? '',
      services:data['services'] ?? [],
    );
  }
}

class ClinicDetails extends ChangeNotifier{
  
  final FirebaseFirestore _firebase = FirebaseFirestore.instance;

    List<Clinic> clinic = [];

    Stream<List<Clinic>>get clinicStream {
      return _firebase.collection('doctor').snapshots().map((snapshot){
        return snapshot.docs.map((doc)=> Clinic.fromFirestore(doc)).toList();
      });
    }
}