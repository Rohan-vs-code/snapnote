import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:snapnote/screen/logins.dart';

class firstscreen extends StatelessWidget {
  const firstscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              margin: EdgeInsets.only(top: 70),
              height: 250,
                child: Image.asset("assets/images/first.png",)
            ),
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.only(top: 20,bottom: 60),
              child: Text("Think it. Write it. Save it.",style: GoogleFonts.dmSans(
                  fontSize: 25,
                  color: Color(0xFF3D4EB8),
                  fontWeight: FontWeight.bold
              ),),
            ),
            Row(
              // crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  margin: EdgeInsets.only(top: 50,right: 20),
                  child: ElevatedButton(onPressed: (){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>logins()));
                  },style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF4166F5),foregroundColor: Colors.white,minimumSize: Size(120, 50)), child:Row(
                    children: [
                      Text("Let's start"),
                      SizedBox(width: 4,),
                      Icon(Icons.chevron_right)
                    ],
                  ) ,),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
