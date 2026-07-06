import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:pokepedia/widgets/button.dart';
import 'package:pokepedia/screens/registeration_screen.dart';

import 'home_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  void initState() {
    // TODO: implement initState
    emailController.addListener(() {listener:(context);});
    passwordController.addListener(() {listener:(context);});
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    emailController.removeListener(() {listener:(context);});
    passwordController.removeListener(() {listener:(context);});
    super.dispose();
  }

  @override


  final formkey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  bool obscureText = true;
  
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: SafeArea(
          child: Form(
            key: formkey,
            child: Column(
              children: [
                Center(
                  child: Container(
                    height: 300,
                    width: 300,
                    child: Lottie.asset(
                        'assets/animations/lottie1.json',
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("Login in",
                    style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                Text("Enter valid email & password",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 14,top: 10),
                  child: TextFormField(
                    controller: emailController,
                    decoration: InputDecoration(
                      hintText: "Email",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(width: 2, color: Colors.yellow),
                      ),
                      prefixIcon: Icon(Icons.email),
                      suffixIcon: emailController.text.isEmpty ? Container(width: 0,)
                          : IconButton(
                        onPressed:(){
                          emailController.clear();
                        },
                        icon: Icon(Icons.clear,
                        color: Colors.black,
                        ),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: [AutofillHints.email],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 14, right: 14,top: 10),
                  child: TextFormField(
                    obscureText: obscureText,
                    obscuringCharacter: "*",
                    controller: passwordController,
                    decoration: InputDecoration(
                      hintText: "Password",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20)
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide(width: 2, color: Colors.yellow),
                      ),
                      prefixIcon: Icon(Icons.password),
                      suffixIcon: passwordController.text.isEmpty ? Container(width: 0,)
                          : GestureDetector(
                        onTap: (){
                          setState(() {
                            obscureText = !obscureText;
                          });
                        },
                        child: Icon(obscureText ? Icons.visibility_off : Icons.visibility,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(40),
                  child: LoadingAnimatedButton(
                      child: Text("Login",
                        style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.white)
                      ),
                      onTap: (){
                        loginUser();
                        final form = formkey.currentState;
                        String email = emailController.text;
                        String password = passwordController.text;
                        print('$email is email and $password is password' );
                        if(form!.validate()){
                          final email = emailController.text;
                          final password = passwordController.text;
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
                        }
                        else{}
                      },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?  ",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterationScreen()));
                      },
                      child: Text("Sing Up",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                    ),
                  ],
                ),

              ],
            ),
          ),
      ) ,
    );
  }

  void loginUser(){
    if(passwordController.text == ""){
      Fluttertoast.showToast(msg: "Password can not be blank",backgroundColor: Colors.red,);
    }
    else{
      String email = emailController.text;
      String password = passwordController.text;
      FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password).then((value){
      // Navigator.pushReplacement(context, (MaterialPageRoute(builder: (_) => HomeScreen()));
      }).catchError((e){
        Fluttertoast.showToast(msg: '$e',backgroundColor: Colors.red,);
      });
    }
  }
}
