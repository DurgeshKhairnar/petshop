import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:petshop/navigation.dart';
import 'package:petshop/view/auth.dart';
import 'package:petshop/view/singup.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SingIn extends StatefulWidget{
  const SingIn({super.key});
  @override
  State<SingIn>createState() => _SingIn();
}

class _SingIn extends State<SingIn>{
  final user = Supabase.instance.client.auth.currentUser;
  TextEditingController userName = TextEditingController();
  TextEditingController pass = TextEditingController();
  
  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: SizedBox(
        width: 390,
        height: 803,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Padding(padding: EdgeInsets.symmetric(horizontal:20,),
           child: TextField(
              controller:userName,
              decoration: InputDecoration(
                hintText: 'Enter Email',
                label: Text("Email"),
                border: OutlineInputBorder(),
              ),
            ),
           ),
            SizedBox(height: 10,),
             Padding(
               padding:EdgeInsets.symmetric(horizontal:20,),
               child: TextField(
                controller: pass,
                decoration: InputDecoration(
                  hintText: 'Enter Password',
                  label: Text("Password"),
                  border: OutlineInputBorder(),
                ),
                           ),
             ),
             SizedBox(height: 10,),
                        GestureDetector(
              onTap: () async {
    if (userName.text.isNotEmpty && pass.text.isNotEmpty) {
      try {
        final session = await Authentication.signIn(
          userName.text.trim(),
          pass.text.trim(),
        );

        Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => Nav()),
);
        if (session?.user != null) {
          log("Logged in user: ${session!.user!.email}");
          // Navigate to home or show success
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Invalid credentials or unconfirmed email")),
          );
        }
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: $e")),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill in both fields")),
      );
    }
  },
              child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
             child: Container(
              width:double.infinity,
              height:50,
              decoration:BoxDecoration(
                borderRadius:BorderRadius.circular(10),
               color:Colors.blue
            ),
            alignment:Alignment.center,
            child:Text("Sing In",style:TextStyle(
              color:Colors.white,
              fontSize:20,
              fontWeight:FontWeight.bold
            ))
            )),),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment:MainAxisAlignment.center,
              children: [
                Text("Already have an account ?"),
                SizedBox(width:5),
                GestureDetector(onTap: (){
                  Navigator.of(context).push(MaterialPageRoute(builder:(context) =>SingUp()));
                },
                child:Text("Sing up",style:TextStyle(
                  fontWeight:FontWeight.w500,
                  color:Colors.blue
                ))
                )
            ],)
          ],
        ),
      ),
   
    );
  }
}