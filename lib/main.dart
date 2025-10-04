import 'package:flutter/material.dart';
import 'package:weather_app2/Weather_Screen.dart';
import 'package:weather_app2/User_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:weather_app2/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'Login_page.dart';



void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StreamBuilder(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot){
          if(snapshot.connectionState == ConnectionState.waiting){
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          if(snapshot.hasData){
            return const WeatherScreen();
          }
          return const LoginPage();
        }
      ),
      theme: ThemeData.dark(useMaterial3: true ),
      routes: {
        '/user': (context) => const UserPage(),
        '/weather': (context) => const WeatherScreen(),
        '/login_page': (context) => const LoginPage(),
        '/User_page': (context) => const UserPage(),
      },
    );
  }
}

