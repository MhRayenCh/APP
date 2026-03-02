import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myapp/screen/Logiin.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {

  final _formSignupKey = GlobalKey<FormState>();

  final TextEditingController controllerName = TextEditingController();
  final TextEditingController controllerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();
  final TextEditingController controllerConfirmPassword =
      TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Color(0xFFF5F6F7),

      body: SingleChildScrollView(

        child: Column(

          children: [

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

            SizedBox(height: 20),

/// TITLE

            Text(
              "S'inscrire",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),

            SizedBox(height: 10),

/// SUBTITLE

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),

              child: Text(
                "Veuillez saisir vos informations pour créer un nouveau compte.",

                textAlign: TextAlign.center,

                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 14,
                ),
              ),
            ),

            SizedBox(height: 30),

/// FORM

            Padding(
              padding: EdgeInsets.only(left: 25,right: 25),

              child: Form(

                key: _formSignupKey,

                child: Column(

                  children: [

/// NAME TITLE

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Nom",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

/// NAME FIELD

                    TextFormField(

                      controller: controllerName,

                      validator: (value){

                        if(value == null || value.isEmpty){
                          return "Nom vide";
                        }

                        return null;
                      },

                      decoration: InputDecoration(
                        
                        hintText: "Nom",

                        hintStyle: TextStyle(
                              color: Color(0xFF9CA3AF),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                            prefixIcon: Icon(
                              Icons.person,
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

                    SizedBox(height: 20),

/// EMAIL TITLE

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Adresse email",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

/// EMAIL FIELD

                    TextFormField(

                      controller: controllerEmail,

                      validator: (value){

                        if(value == null || value.isEmpty){
                          return "Email vide";
                        }

                        final emailRegex = RegExp(
                                r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');

                        if(!emailRegex.hasMatch(value)){
                          return "Email incorrect";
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

                    SizedBox(height: 20),

/// PASSWORD TITLE

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Mot de passe",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

/// PASSWORD FIELD (IDENTIQUE LOGIN)

                    TextFormField(

                      controller: controllerPassword,

                      obscureText: obscurePassword,

                      validator: (value){

                        if(value == null || value.trim().isEmpty){
                          return "Password vide";
                        }

                        final PasswordRegex = RegExp(
                          r'^[a-zA-Z0-9@\$!%*?&]{8,}$',
                        );

                        if(!PasswordRegex.hasMatch(value)){
                          return "Password incorrecte";
                        }

                        return null;
                      },

                      decoration: InputDecoration(
                            hintText: "••••••••",
                            hintStyle: TextStyle(
                              color: Color(0xFF9CA3AF),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                            prefixIcon: Icon(
                              Icons.lock,
                              color: Color(0xFF9CA3AF),
                            ),

                        suffixIcon: IconButton(

                          icon: Icon(
                              obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Color(0xFF9CA3AF),
                          ),

                          onPressed: (){
                            setState(() {
                              obscurePassword =
                              !obscurePassword;
                            });
                          },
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

                    SizedBox(height: 20),

/// CONFIRM PASSWORD TITLE

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Confirmer mot de passe",
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ),

                    SizedBox(height: 10),

/// CONFIRM PASSWORD FIELD

                    TextFormField(

                      controller: controllerConfirmPassword,

                      obscureText: obscureConfirmPassword,

                      validator: (value){

                        if(value != controllerPassword.text){
                          return "Password non identique";
                        }

                        return null;
                      },

                      decoration: InputDecoration(
                            hintText: "••••••••",
                            hintStyle: TextStyle(
                              color: Color(0xFF9CA3AF),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              fontFamily: 'Inter',
                            ),
                            prefixIcon: Icon(
                              Icons.lock,
                              color: Color(0xFF9CA3AF),
                            ),

                        suffixIcon: IconButton(

                          icon: Icon(
                              obscureConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Color(0xFF9CA3AF),
                          ),

                          onPressed: (){
                            setState(() {
                              obscureConfirmPassword =
                              !obscureConfirmPassword;
                            });
                          },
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

                    SizedBox(height: 30),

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
                          "S'inscrire",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        onPressed: (){

                          if(_formSignupKey.currentState!.validate()){

                            print("Compte créé");

                          }

                        },
                      ),
                    ),

                    SizedBox(height: 20),

/// LOGIN LINK

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: [

                        Text(
                          "Vous avez un compte ?",
                          style: TextStyle(
                            color: Color(0xFF64748B),
                          ),
                        ),

                        TextButton(

                          onPressed: (){

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context)
                                  => Logiin()),
                            );

                          },

                          child: Text(
                            "Se connecter",
                            style: TextStyle(
                              color: Color(0xFF1565C0),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )

                      ],
                    )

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