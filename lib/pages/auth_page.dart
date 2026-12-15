import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_authentification/pages/home_page.dart';
import 'package:flutter_authentification/pages/login_or_register_page.dart';
import 'package:material_ui/material_ui.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(), 
        builder:(context, snapshot) {
          // user logged in
          if(snapshot.hasData) {
            return HomePage();
          }

          //User is NOT logged in
          else {
            return LoginOrRegisterPage();
          }
        }
      ),
    );
  }
}