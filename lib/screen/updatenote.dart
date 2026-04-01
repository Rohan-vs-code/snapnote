import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:snapnote/porvident/notess.dart';

class updatenote extends StatefulWidget {
  final String doIde,titless,contes;
  const updatenote({super.key, required this.doIde, required this.titless, required this.contes});

  @override
  State<updatenote> createState() => _updatenoteState();
}

class _updatenoteState extends State<updatenote> {
  TextEditingController title = TextEditingController();
  TextEditingController conte = TextEditingController();

  @override
  void initState() {
    super.initState();
    title = TextEditingController(text: widget.titless);
    conte = TextEditingController(text: widget.contes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        backgroundColor: Color(0xFF3D4EB8),
        title: Text("Update Your Notes",style: GoogleFonts.afacad(fontSize: 24,fontWeight: FontWeight.bold,color: Colors.white),),
      ),
      body: ListView(
        children: [
          Container(
            margin: EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  controller: title,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      // label: Text("",style: TextStyle(fontSize: 20),),
                      hintText: "Enter You Title",
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 0,color: Color(0x7CFDFDFD)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 0,color: Color(0x7CFDFDFD)),
                      )
                  ),
                ),
                Divider(color: Color(0xFFDBDBDB,),),

                TextField(
                  minLines: 1,
                  maxLines: null,
                  controller: conte,
                  decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      // label: Text("Enter Your Title",style: TextStyle(fontSize: 20),),
                      hintText: "Type here....",
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 0,color: Color(0x7CFDFDFD)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(width: 0,color: Color(0x7CFDFDFD)),
                      )
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      floatingActionButton: Consumer<notess>(
        builder: (context,provider,child) {
          return FloatingActionButton(backgroundColor: Color(0xFF3D4EB8),onPressed: (){
            provider.updatenotes(title.text, conte.text, widget.doIde);
          },child: Icon(Icons.update,color: Colors.white,));
        }
      ),
    );
  }
}
