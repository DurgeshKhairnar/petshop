
import 'package:flutter/material.dart';
import 'package:petshop/view/auth.dart';
import 'package:petshop/view/singin.dart';


class SingUp extends StatefulWidget{
  const SingUp({super.key});
  @override
  State<SingUp>createState() => _SingUp();
}

class _SingUp extends State<SingUp>{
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller:userName,
                decoration: InputDecoration(
                  hintText: 'Enter Email Id..',
                  label: Text("Enter Email Id"),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller:pass,
                decoration: InputDecoration(
                  hintText: 'Enter Password',
                  label: Text("Password"),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            SizedBox(height: 10),
             GestureDetector(
              onTap:()async{
                   if(userName.text.isNotEmpty && pass.text.isNotEmpty){
                      try{
                      await  Authentication.signUp(userName.text,pass.text);
                      
                      }catch (e){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("$e"),));
                      }
                    }else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Plz fill the fields"),));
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
            child:Text("Sing Up",style:TextStyle(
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
                  Navigator.of(context).push(MaterialPageRoute(builder:(context) =>SingIn()));
                },
                child:Text("Sing In",style:TextStyle(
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