import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:snapnote/porvident/fires.dart';
import 'package:snapnote/screen/resetpassword.dart';
import 'package:snapnote/screen/resg.dart';
class logins extends StatefulWidget {
  const logins({super.key});

  @override
  State<logins> createState() => _loginsState();
}

class _loginsState extends State<logins> {
  final kyss = GlobalKey<FormState>();
  TextEditingController emails = TextEditingController();
  TextEditingController pass = TextEditingController();
  bool swpassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          ListView(
            children: [
              SizedBox(height: 30,),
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
                  key: kyss,
                  child: Column(
                    children: [
                      SizedBox(height: 15,),
                      Image.asset("assets/images/notebook.png",height: 100,),
                      SizedBox(height: 20,),
                      Text("Login Now",style: GoogleFonts.gabarito(
                        fontSize: 34,
                        fontWeight: FontWeight.bold
                      ),),
                      SizedBox(height: 30,),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        controller: emails,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Color(0xFFFFFCEC),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
                          label: Text("Email Id"),
                          hintText: "Enter You Email Id",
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
                        // keyboardType: TextInputType.emailAddress,
                        controller: pass,
                        obscureText: swpassword,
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
                        builder: (context,provider,child) {
                          return ElevatedButton(style: ElevatedButton.styleFrom(
                            minimumSize: Size(180, 60),
                            foregroundColor: Colors.black87,
                            backgroundColor: Colors.white,
                            side: BorderSide(width: 1,color: Colors.black)
                          ),onPressed: (){
                            if(kyss.currentState!.validate()){
                              provider.logins(emails.text.trim(), pass.text.trim());
                            }

                          }, child: Text("Login In"));
                        }
                      ),

                      SizedBox(height: 10,),
                      Row(
                        spacing: 0,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Text("Forgot Your"),
                          TextButton(onPressed: (){
                            Navigator.push(context,
                            MaterialPageRoute(builder: (_)=>resetpassword()));
                          }, child: Text("Forget Password"))
                        ],
                      ),
                      SizedBox(height: 30,),
                      Row(
                        spacing: 0,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have Account?"),
                          TextButton(onPressed: (){
                            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>resg()));
                          }, child: Text("Register Now"))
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
