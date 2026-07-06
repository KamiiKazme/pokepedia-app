import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lottie/lottie.dart';
import 'package:pokepedia/screens/home_screen.dart';
import '../widgets/button.dart';
import 'login_screen.dart';

class RegisterationScreen extends StatefulWidget {
  const RegisterationScreen({super.key});

  @override
  State<RegisterationScreen> createState() => _RegisterationScreenState();
}

class _RegisterationScreenState extends State<RegisterationScreen> {
  @override
  final formkey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  bool obscureText = true;

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[100],
      body: SafeArea(
        child: Form(
          key: formkey,
          child: Column(
            children: [
              Center(
                child: Container(
                  height: 200,
                  width: 200,
                  child: Lottie.asset(
                    'assets/animations/lottie2.json',
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text("Sign up",
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Use Proper Informations",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 14, right: 14,top: 10),
                child: TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "User Name",
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide(width: 2, color: Colors.yellow),
                    ),
                    prefixIcon: Icon(Icons.person),
                    suffixIcon: nameController.text.isEmpty ? Container(width: 0,)
                        : IconButton(
                      onPressed:(){
                        nameController.clear();
                      },
                      icon: Icon(Icons.clear,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  autofillHints: [AutofillHints.name],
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
                    color: Colors.yellow,
                    onTap: (){
                      registerUser();
                      final form = formkey.currentState;
                      String email = emailController.text;
                      String password = passwordController.text;
                      String name = nameController.text;
                      print('$email is email and $password is password and $name is name' );
                      if(form!.validate()){
                        final email = emailController.text;
                        final password = passwordController.text;
                        final name = nameController.text;
                      }
                      else{}

                    },
                    child: Text("Register",
                        style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold,color: Colors.black)
                    )
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an account?  ",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  InkWell(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_) => LoginScreen()));
                      },
                    child: Text("Login",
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
  void  registerUser(){
    if(passwordController.text == ""){
      Fluttertoast.showToast(msg: "Password cannot br blank",backgroundColor: Colors.red);
    }else if(emailController.text == "") {
      Fluttertoast.showToast(
          msg: "Email cannot be blank", backgroundColor: Colors.red);
      }else if(nameController.text == ""){
        Fluttertoast.showToast(msg: "Name cannot be blank",backgroundColor: Colors.red);
      }else{
      String email = emailController.text;
      String password = passwordController.text;
      FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password).then((value) {
      if(value != null){
        var user = value.user;
        var uid = user!.uid;
        addUserData(uid);
    }
    }).catchError((e){
    Fluttertoast.showToast(msg: '$e',backgroundColor: Colors.red,);
    });
    }
  }

  void addUserData(String uid){
    Map<String,dynamic> userData = {
      'name': nameController.text,
      'email': emailController.text,
      'password': passwordController.text,
      'uid': uid,
    };
    FirebaseFirestore.instance.collection('users').doc(uid).set(userData).then((value){
      Fluttertoast.showToast(msg: "Account created successfully",backgroundColor: Colors.green,);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    }).catchError((e){
      Fluttertoast.showToast(msg: '$e',backgroundColor: Colors.red,);
    });
  }
}
