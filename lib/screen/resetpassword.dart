import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:snapnote/porvident/fires.dart';
class resetpassword extends StatefulWidget {
  const resetpassword({super.key});

  @override
  State<resetpassword> createState() => _resetpasswordState();
}

class _resetpasswordState extends State<resetpassword> {
  final formkey = GlobalKey<FormState>();
  TextEditingController reemail = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Color(0xFF3D4EB8),
        title: Text("Reset Your Password",style: GoogleFonts.afacad(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Form(
            key: formkey,
            child: Column(

              children: [
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  controller: reemail,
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
                SizedBox(height: 24,),

                Consumer<fires>(
                  builder: (context,provider,child) {
                    return ElevatedButton(style: ElevatedButton.styleFrom(
                            minimumSize: Size(180, 60),
                            foregroundColor: Colors.black87,
                            backgroundColor: Colors.white,
                            side: BorderSide(width: 1,color: Colors.black)
                        ),onPressed: (){
                          if(formkey.currentState!.validate()){
                            provider.resetpasswords(reemail.text);
                          }
                        }, child: Text("Reset PassWord"));
                  }
                ),
        
              ],
            ),
          ),
        ),
      ),
    );
  }
}
