import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController controllerEmail =
      TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFF5F6F7),

      body: SingleChildScrollView(

        child: Column(

          children: [

/// SPACE TOP

            SizedBox(height: 50),

/// BACK BUTTON

            Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: (){
                  Navigator.pop(context);
                },
              ),
            ),

            SizedBox(height: 120),

/// TITLE

            Text(
              "Mot de passe oublié",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            SizedBox(height: 15),

/// SUBTITLE

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),

              child: Text(

                "Veuillez saisir votre adresse e-mail pour réinitialiser le mot de passe",

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 14,
                ),
              ),
            ),

            SizedBox(height: 40),

/// FORM

            Padding(
              padding: EdgeInsets.only(left: 25,right: 25),

              child: Form(

                key: _formKey,

                child: Column(

                  children: [

/// EMAIL TITLE

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Adresse email",
                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

/// EMAIL FIELD

                    TextFormField(

                      controller: controllerEmail,

                      validator: (value){

                        if(value == null || value.trim().isEmpty){
                          return "Email vide";
                        }

                        final emailRegex = RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        );

                        if(!emailRegex.hasMatch(value)){
                          return "Entrer correcte email";
                        }

                        return null;
                      },

                      decoration: InputDecoration(

                        hintText: "exemple@gmail.com",

                        hintStyle: TextStyle(
                          color: Color(0xFF9CA3AF),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                        ),

                        prefixIcon: Icon(
                          Icons.email,
                          color: Color(0xFF9CA3AF),
                        ),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(17),
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(17),
                          borderSide: BorderSide(
                            color: Color(0xFFD1D5DB),
                            width: 2,
                          ),
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(17),
                          borderSide: BorderSide(
                            color: Color(0xFF1565C0),
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 40),

/// BUTTON

                    Container(

                      height: 54,
                      width: 360,

                      decoration: BoxDecoration(
                        color: Color(0xFF1565C0),
                        borderRadius: BorderRadius.circular(17),
                      ),

                      child: CupertinoButton(

                        child: Text(
                          "Envoyer le code",
                          style: TextStyle(
                            color: Color(0xFFFFFFFF),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Inter',
                          ),
                        ),

                        onPressed: (){

                          if(_formKey.currentState!.validate()){

                            print("Code envoyé");

                          } else {

                            print("Email invalide");

                          }

                        },
                      ),
                    ),

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}