import 'package:chat_app/constants.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../generated/assets.dart';
import '../helper/methods.dart';
import '../widgets/authentication_button.dart';
import '../widgets/custom_text_form_field.dart';

class LoginPage extends StatefulWidget {
   LoginPage({super.key});
  static final String id = 'LoginPage';

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String? email, password;

   GlobalKey<FormState> formKey = GlobalKey();

   bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
    inAsyncCall: isLoading,
      child: Scaffold(
        body: Container(
          color: kPrimaryColor,
          padding: EdgeInsets.all(8),
          child: Form(
        key: formKey,
            child: ListView(
              children: [
                SizedBox(height: 64),
                Image.asset(Assets.imagesScholar, height: 100),
                Center(
                  child: Text(
                    'Scholar Chat',
                    style: TextStyle(
                      fontSize: 32,
                      fontFamily: 'Pacifico',
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 75),
                Align(
                  alignment: AlignmentDirectional.bottomStart,
                  child: Text(
                    'Login',
                    style: TextStyle(fontSize: 24, color: Colors.white),
                  ),
                ),
                SizedBox(height: 16),
                CustomTextFormField(text: 'Email', onChanged: (value) {
                  email = value;
                }),
                SizedBox(height: 12),
                CustomTextFormField(
                  hide: true,
                    text: 'Password', onChanged: (value) {
                  password = value;
                }),
                SizedBox(height: 32),
                AuthenticationButton(text: 'Login', onPressed: () async{
                  if(formKey.currentState!.validate()){
                  isLoading = true;
                  setState(() {

                  });
                  try {
                  await loginUser();
                  Navigator.pushNamed(context, ChatPage.id, arguments: email);
                  } on FirebaseAuthException catch (e) {
                  if (e.code == 'user-not-found') {
                  showSnackBar(
                  context, 'No user found for that email.',);
                  } else if (e.code == 'wrong-password') {
                  showSnackBar(context,
                  'Wrong password provided for that user.',);
                  }else if (e.code == 'invalid-credential') {
                    // This now covers both wrong email and wrong password in new Firebase versions
                    showSnackBar(context, 'Invalid email or password.');
                  }
                  } catch (e) {
                  print(e);
                  }
                  isLoading = false;
                  setState(() {

                  });
                }},
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'don\'t have an account',
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, RegisterPage.id);
                      },
                      child: Text(
                        'Register',
                        style: TextStyle(fontSize: 18, color: Colors.blueAccent),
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

   Future<void> loginUser() async {
     UserCredential user = await FirebaseAuth.instance
         .signInWithEmailAndPassword(
       email: email!,
       password: password!,
     );
   }
}
