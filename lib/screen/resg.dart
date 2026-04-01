import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:snapnote/porvident/fires.dart';
import 'package:snapnote/screen/logins.dart';
class resg extends StatefulWidget {
  const resg({super.key});

  @override
  State<resg> createState() => _resgState();
}

class _resgState extends State<resg> {
  final formkey = GlobalKey<FormState>();
  bool swpassword = true;
  TextEditingController names = TextEditingController();
  TextEditingController emails = TextEditingController();
  TextEditingController pass = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ListView(
            children: [
              SizedBox(height: 10,),
              Container(
                margin: EdgeInsets.all(20),
                padding: EdgeInsets.symmetric(horizontal: 25,vertical: 10),
                // height: 570,
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(
                        width: 1,
                        color: Colors.black87
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: Color(0xFF000000),
                          spreadRadius: 2,
                          offset: Offset(1, 4)
                      )
                    ],
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(100),
                        bottomRight: Radius.circular(100),
                        topRight: Radius.circular(20),
                        bottomLeft: Radius.circular(20)
                    )
                ),
                child: Form(
                  key: formkey,
                  child: Column(
                    children: [
                      SizedBox(height: 5,),
                      Image.asset("assets/images/notebook.png",height: 100,),
                      SizedBox(height: 10,),
                      Text("Register Now",style: GoogleFonts.gabarito(
                          fontSize: 34,
                          fontWeight: FontWeight.bold
                      ),),
                      SizedBox(height: 30,),
                      //name
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: names,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFFFFCEC),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                          label: Text("Name"),
                          hintText: "Enter Your Name",
                          prefixIcon: Icon(Icons.person),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 20,
                              horizontal: 20
                          ),

                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Color(0xFF676767)),
                              borderRadius: BorderRadius.circular(30)
                          ),

                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Color(
                                  0xFF292929)),
                              borderRadius: BorderRadius.circular(30)
                          ),
                          floatingLabelStyle: TextStyle(
                              color: Color(0xFF292929)
                          ),
                            errorStyle: TextStyle(fontSize: 0,height: 0),

                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Colors.red,),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30)
                            )
                        ),
                        validator: (value){
                          if(value==null || value.isEmpty){
                            return("");
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20,),

                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: emails,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFFFFCEC),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                          label: Text("Email Id"),
                          hintText: "Enter You Email Id",
                          prefixIcon: Icon(Icons.email),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 20,
                              horizontal: 20
                          ),

                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Color(0xFF676767)),
                              borderRadius: BorderRadius.circular(30)
                          ),

                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Color(
                                  0xFF292929)),
                              borderRadius: BorderRadius.circular(30)
                          ),
                          floatingLabelStyle: TextStyle(
                              color: Color(0xFF292929)
                          ),
                          errorStyle: TextStyle(fontSize: 0,height: 0),

                          errorBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 2,color: Colors.red,),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30)
                          )
                        ),
                        validator: (value){
                          if(value==null || value.isEmpty){
                            return("");
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 20,),

                      TextFormField(
                        // keyboardType: TextInputType.emailAddress,
                        obscureText: swpassword,
                        controller: pass,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFFFFCEC),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                          label: Text("Password"),
                          hintText: "Enter You Password",
                          prefixIcon: Icon(Icons.key_rounded),
                          suffixIcon: IconButton(onPressed: (){
                            setState(() {
                              swpassword = !swpassword;
                            });
                          }, icon: Icon(swpassword? Icons.visibility_off:Icons.visibility)),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 20,
                              horizontal: 20
                          ),

                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Color(0xFF676767)),
                              borderRadius: BorderRadius.circular(30)
                          ),

                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Color(
                                  0xFF292929)),
                              borderRadius: BorderRadius.circular(30)
                          ),
                          floatingLabelStyle: TextStyle(
                              color: Color(0xFF292929)
                          ),

                            errorStyle: TextStyle(fontSize: 0,height: 0),

                            errorBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 2,color: Colors.red,),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30)
                            )
                        ),
                        validator: (value){
                          if(value==null || value.isEmpty){
                            return("");
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 40,),
                      Consumer<fires>(
                        builder: (context, provider, child){
                          return ElevatedButton(style: ElevatedButton.styleFrom(
                              minimumSize: Size(180, 60),
                              foregroundColor: Colors.black87,
                              backgroundColor: Colors.white,
                              side: BorderSide(width: 1,color: Colors.black)
                          ),onPressed: (){
                            if(formkey.currentState!.validate()){
                              provider.regss(emails.text, pass.text, names.text);
                            }
                            }, child: Text("Register"));
                        },

                      ),
                      SizedBox(height: 10,),
                      SizedBox(height: 30,),
                      Row(
                        spacing: 0,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Already have an Account"),
                          TextButton(onPressed: (){
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>logins()));
                          }, child: Text("Login Now"))
                        ],
                      ),

                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
