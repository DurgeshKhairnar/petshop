



import 'dart:developer';

import 'package:supabase_flutter/supabase_flutter.dart' hide Provider;

class Authentication{


 static  Future<void> signUp(String email, String password) async {
  try {
    final AuthResponse res = await Supabase.instance.client.auth.signUp(
      email: email.trim(),
      password: password,
    );
    final user = res.user;
    if (user != null) {
      log("Signup successful: ${user.email}");
    }
  } on AuthException catch (error) {
    log('Signup Error: ${error.message}');
  }
}


   static Future<AuthResponse?> signIn(String email, String password) async {
  try {
    final AuthResponse res = await Supabase.instance.client.auth
        .signInWithPassword(email: email, password: password);
    return res;
  } on AuthException catch (error) {
    print('Login Error: ${error.message}');
    rethrow; // let the UI handle it
  }
}




}