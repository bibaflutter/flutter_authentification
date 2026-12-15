import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_authentification/firebase_options.dart';
import 'package:flutter_authentification/pages/auth_page.dart';
import 'package:material_ui/material_ui.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AuthPage(),
    );
  }
}