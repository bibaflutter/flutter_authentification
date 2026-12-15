import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_authentification/components/my_button.dart';
import 'package:flutter_authentification/components/my_text_field.dart';
import 'package:flutter_authentification/components/square_tile.dart';
import 'package:flutter_authentification/services/auth_service.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {

  final Function()? onTap;

  const LoginPage({
    super.key,
    required this.onTap,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();


  // sign user un method
  Future<void> signIn() async {

  // show loading circle 
  showDialog(
    context: context, 
    builder: (context) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
  );

  final email = emailController.text.trim();
  final password = passwordController.text;

  debugPrint('Email пустой: ${email.isEmpty}');
  debugPrint('Пароль пустой: ${password.isEmpty}');

  if (email.isEmpty || password.isEmpty) {
    debugPrint('Сначала введи email и пароль');
    emptyEmailandPassword();
    return;
  }

  try {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  } on FirebaseAuthException catch (e) {
    debugPrint('Ошибка Firebase Auth: ${e.code} — ${e.message}');
  } catch (e) {
    debugPrint('Другая ошибка входа: $e');
  }
  // pop the loading circle
}

  void emptyEmailandPassword() {
    if(emailController.text.isEmpty && passwordController.text.isEmpty) {
      showDialog(
        context: context, 
        builder:(context) {
          return AlertDialog(
            title: Text(
              'Сначала введи email и пароль',
            ),
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 50),
                // logo
                const Icon(
                  Icons.lock,
                  size: 100,
                ),
                const SizedBox(height: 50),
                //welcome back, you`we been missed
                Text(
                  'Welcome back, you`we been missed',
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 25),
                // username textfield
                MyTextField(
                  controller: emailController, 
                  hintText: 'Email', 
                  obscureText: false,
                ),
                SizedBox(height: 20),
                //password textfield
                MyTextField(
                  controller: passwordController, 
                  hintText: 'Password', 
                  obscureText: true
                ),
                const SizedBox(height: 10),
                //forgor password?
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Forgot password?',
                        style: TextStyle(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
            
                // sign in button
                MyButton(
                  title: 'Sign In',
                  onTap: signIn
                ),
            
                const SizedBox(height: 50),
                //or continue with
               Padding(
                 padding: const EdgeInsets.symmetric(horizontal: 25),
                 child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.grey[400],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Or continue with',
                        style: TextStyle(
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.grey[400],
                      ),
                    ),
                  ],
                 ),
               ),
               const SizedBox(height: 50),
                // google + apple sign in buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // google button
                   SquareTile(
                    imagePath: 'assets/images/apple.png',
                    onTap: () {
                      
                    },
                   ),
                   const SizedBox(width: 25),
                    //apple button
                  InkWell(
                    child: SquareTile(
                      imagePath: 'assets/images/google.png',
                      onTap: () {
                        AuthService().signInWithGoogle();
                      },
                      ),
                  ),
                  ],
                ),
            
                const SizedBox(height: 50),
            
                //not a member? register now
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Not a member?',
                      style: TextStyle(
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(width: 4),
                    InkWell(
                      onTap: widget.onTap,
                      child: const Text(
                        'Register Now',
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}