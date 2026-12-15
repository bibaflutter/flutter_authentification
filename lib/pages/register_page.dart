import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_authentification/components/my_button.dart';
import 'package:flutter_authentification/components/my_text_field.dart';
import 'package:flutter_authentification/components/square_tile.dart';
import 'package:flutter_authentification/services/auth_service.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({
    super.key,
    required this.onTap,
  });

  final VoidCallback? onTap;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool _isSigningUp = false;

  Future<void> signUserUp() async {
    if (_isSigningUp) return;

    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmedPassword = confirmPasswordController.text;

    if (email.isEmpty || password.isEmpty || confirmedPassword.isEmpty) {
      _showErrorMessage('Заполни все поля.');
      return;
    }

    if (password != confirmedPassword) {
      _showErrorMessage('Пароли не совпадают.');
      return;
    }

    setState(() => _isSigningUp = true);

    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // После успешной регистрации AuthPage должен автоматически
      // переключить экран на HomePage через authStateChanges().
    } on FirebaseAuthException catch (e) {
      final message = switch (e.code) {
        'email-already-in-use' => 'Этот email уже зарегистрирован.',
        'invalid-email' => 'Проверь правильность email.',
        'weak-password' => 'Пароль слишком простой.',
        'operation-not-allowed' =>
          'В Firebase Console не включён вход по Email/Password.',
        'network-request-failed' => 'Проверь подключение к интернету.',
        _ => 'Не удалось создать аккаунт: ${e.message ?? e.code}',
      };

      if (mounted) _showErrorMessage(message);
    } catch (e) {
      if (mounted) _showErrorMessage('Произошла ошибка: $e');
    } finally {
      if (mounted) setState(() => _isSigningUp = false);
    }
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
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
                const SizedBox(height: 25),
                const Icon(Icons.lock, size: 50),
                const SizedBox(height: 50),
                Text(
                  "Let's create an account for you",
                  style: TextStyle(color: Colors.grey[700], fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 25),
                MyTextField(
                  controller: emailController,
                  hintText: 'Email',
                  obscureText: false,
                ),
                const SizedBox(height: 20),
                MyTextField(
                  controller: passwordController,
                  hintText: 'Password',
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                MyTextField(
                  controller: confirmPasswordController,
                  hintText: 'Confirm Password',
                  obscureText: true,
                ),
                const SizedBox(height: 25),
                MyButton(
                  title: _isSigningUp ? 'Creating account...' : 'Sign Up',
                  onTap: signUserUp,
                ),
                const SizedBox(height: 50),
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
                          style: TextStyle(color: Colors.grey[700]),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SquareTile(
                      onTap: () {
                        
                      },
                      imagePath: 'assets/images/apple.png',
                    ),
                    const SizedBox(width: 25),
                    SquareTile(
                      onTap: () => AuthService().signInWithGoogle(),
                      imagePath: 'assets/images/google.png',
                    ),
                  ],
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    const SizedBox(width: 4),
                    InkWell(
                      onTap: widget.onTap,
                      child: const Text(
                        'Login Now',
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