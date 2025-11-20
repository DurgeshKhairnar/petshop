import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:petshop/model/clinic.dart';
import 'package:petshop/model/product.dart';
import 'package:petshop/view/singin.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
   await Supabase.initialize(
    url: 'https://adrchrhxhjgslenidkku.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFkcmNocmh4aGpnc2xlbmlka2t1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDcwNDYwNDIsImV4cCI6MjA2MjYyMjA0Mn0.OhA-D0yEzyD5gGfemzntuIyg2UqTNwAzzGEUGE0E7w0',
  );
  await Firebase.initializeApp(
    options:FirebaseOptions(
      apiKey: "AIzaSyAYEhwY_6o2xqPPTV7WorPX3c2aGqYEzQQ", 
      appId: "1:935241316302:android:16334a3f17794aaf6fdd9f", 
      messagingSenderId: "935241316302", 
      projectId: "petshop-ee59b"
      )
  );
  runApp( 
    MultiProvider(
      providers:[
      ChangeNotifierProvider(create:(context)=>Prodetails()),
      ChangeNotifierProvider(create:(context)=>ClinicDetails()),
      ],
      child:MainApp(),
    ),
    );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    
    return const MaterialApp(
      debugShowCheckedModeBanner:false,
      home:SingIn(),
    );
  }
}
