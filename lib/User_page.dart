import 'dart:ui';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  // final TextEditingController _UsernameController = TextEditingController();
  final TextEditingController _EmailController = TextEditingController();
  final TextEditingController _PasswordController = TextEditingController();
  @override
  void dispose() {
    // _UsernameController.dispose();
    _EmailController.dispose();
    _PasswordController.dispose();
    super.dispose();
  }

  Future<void> CreateUserandPassword() async {
  print("Starting user creation...");
  try {
    final Credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: _EmailController.text.trim(),
      password: _PasswordController.text.trim());

    print("User created: ${Credential.user?.email}");
    
    if (Credential.user != null) {
      print("User is not null, showing success message");
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Account created successfully!'))
      );
      // Navigate to weather screen
      Navigator.pushNamed(context, '/weather');
    }
  } on FirebaseAuthException catch (e) {
    print("Firebase error: ${e.message}");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: ${e.message}'))
    );
  } catch (e) {
    print("General error: $e");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $e'))
    );
  }
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Welcome to Weather App", style: TextStyle(
            fontSize: 24, fontWeight: FontWeight.bold)
          ),
          SizedBox(
            width: double.infinity,
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Column(
                          children: [
                            TextField(
                              controller: _EmailController,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                                border: OutlineInputBorder(),
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              controller: _PasswordController,
                              decoration: const InputDecoration(
                                labelText: 'Password',
                                border: OutlineInputBorder(),
                              ),
                              obscureText: true,
                            ),
                            const SizedBox(height: 32),
                       Center(
                        child: Column(
                          children: [
                            ElevatedButton(
                              onPressed: () async {
                                await CreateUserandPassword();
                                // Navigator.pushNamed(context, '/weather');
                              },
                              child: const Text('Sign Up'),
                            ),
                            SizedBox(height: 16),
                            Text("Already have an account?"),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/login_page');
                              },
                              child: Text("Login"),
                            ),

                          ],
                        ),
                        
                      ),
                          ],
                        ),
                      
                    ],
                    
                  ),
                ),
              ),
                    ),
            ),
          
              // return Scaffold(
              //   appBar: AppBar(
              //     title: const Text('User Page',
              //     style: TextStyle(fontWeight: FontWeight.bold,
              //     fontSize: 24),
              //     ),
              //     centerTitle: true,
              //   ),
              //   body: Column(
              //     mainAxisAlignment: MainAxisAlignment.start,
              //     children: [
              //       SizedBox(
              //         width: double.infinity,
              //         child: Card(
              //           elevation: 10,
              //           shape: RoundedRectangleBorder(
              //           borderRadius: BorderRadius.circular(12),
              //         ),
              //         child: ClipRRect(
              //           borderRadius: BorderRadius.circular(12),
              //           child: BackdropFilter(
              //             filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              //             child: Padding(
              //               padding: const EdgeInsets.all(16.0),
              //               child: Column(
              //                 children: [
              //                   TextField(
              //                     controller: _UsernameController,
              //                     decoration: const InputDecoration(
              //                       labelText: 'Username',
              //                       border: OutlineInputBorder(),
              //                     ),
              //                   ),
              //                   const SizedBox(height: 16),
              //                   TextField(
              //                     controller: _EmailController,
              //                     decoration: const InputDecoration(
              //                       labelText: 'Email',
              //                       border: OutlineInputBorder(),
              //                     ),
              //                   ),
              //                   const SizedBox(height: 16),
              //                   TextField(
              //                     controller: _PasswordController,
              //                     decoration: const InputDecoration(
              //                       labelText: 'Password',
              //                       border: OutlineInputBorder(),
              //                     ),
              //                     obscureText: true,
              //                   ),
              //                   const SizedBox(height: 32),
              //                   ElevatedButton(
              //                     onPressed: () {
              //                       // Handle save action
              //                       String username = _UsernameController.text;
              //                       String email = _EmailController.text;
              //                       String password = _PasswordController.text;
                    
              //                       // For now, just print the values to the console
              //                       print('Username: $username');
              //                       print('Email: $email');
              //                       print('Password: $password');
              //                       Navigator.pushNamed(context, '/weather');
              //                     },
              //                     child: const Text('Save'),
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //     ),
              //     ],
              //   ),
              // );
              ),
        ],
      ),
    );
    
  }
}