import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:snapnote/screen/firstscreen.dart';
import 'package:snapnote/screen/homepg.dart';

class splashs extends StatefulWidget {
  const splashs({super.key});

  @override
  State<splashs> createState() => _splashsState();
}

class _splashsState extends State<splashs> {
  FirebaseAuth auth = FirebaseAuth.instance;
  @override
  void spl() async{
    await Future.delayed(Duration(seconds: 3));
    if(auth.currentUser==null){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>firstscreen()));
    }
    else{
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>homepg()));
    }

  }

  @override
  void initState() {
    super.initState();
    spl();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 170,
                margin: EdgeInsets.only(top: 100),
                // color: Colors.pink,
                child: Image.asset("assets/images/notebook.png",height: 170,)
            ),
            SizedBox(height: 20,),
            Container(
              margin: EdgeInsets.only(top: 200),
              // color: Colors.blue,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Snap",style: GoogleFonts.dmSans(
                      fontSize: 31,
                      fontWeight: FontWeight.bold
                  ),),
                  Text("Note",style: GoogleFonts.dmSans(
                      fontSize: 31,
                      color: Colors.deepOrange,
                      fontWeight: FontWeight.bold
                  ),),
                ],
              ),
            ),

          ],
        ),
      ),
    );
  }
}
