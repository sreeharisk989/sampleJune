import 'package:demo/screen/home.dart';
import 'package:demo/screen/staggered.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController =TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String username="admin";
  String password="admin";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              enableInteractiveSelection: false,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.amberAccent,
                //hintText: "Enter your email",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(color: Colors.red),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                labelText: "Enter your email",
                helperText: "haiiii",
                prefixIcon: Icon(Icons.email, color: Colors.red),
              ),
              keyboardType: TextInputType.text,
            ),
            TextField(
              controller: passwordController,
              enableInteractiveSelection: false,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.amberAccent,
                //hintText: "Enter your email",
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                  borderSide: const BorderSide(color: Colors.red),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                labelText: "Enter your password",

                prefixIcon: Icon(Icons.lock, color: Colors.red),
                suffixIcon: Icon(Icons.visibility)
              ),
              keyboardType: TextInputType.text,
              obscureText: true,
              obscuringCharacter: "*",
              
            ),
            SizedBox(height: 30,),
            ElevatedButton(onPressed: (){
              if(username == emailController.text && password == passwordController.text){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> HomePage()));
              }
              
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              
            ),
             child: Text("Login",style: TextStyle(color: Colors.white),)
             
             )
          ],
        ),
      ),
    );
  }
}
