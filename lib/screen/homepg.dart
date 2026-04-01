import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:snapnote/notefications/notificationss.dart';
import 'package:snapnote/porvident/fires.dart';
import 'package:snapnote/porvident/notess.dart';
import 'package:snapnote/screen/addnotes.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapnote/screen/updatenote.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class homepg extends StatefulWidget {
  const homepg({super.key});

  @override
  State<homepg> createState() => _homepgState();
}

class _homepgState extends State<homepg> {
  FirebaseAuth auth = FirebaseAuth.instance;
  User? users = FirebaseAuth.instance.currentUser;

  final showdbs = FirebaseFirestore.instance .collection("allnotes").orderBy("CreateAt",descending: true);


  TimeOfDay? selectedtime;

  void settimes(String yournames,String usrids)async{
    String setnaam = yournames;
    TimeOfDay? newtimes = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now()
    );
    if (newtimes != null) {
      setState(() {
        selectedtime = newtimes;
        // timevalue = (settime.hour*3600)+(settime.minute*60);
      });
      if(selectedtime == null) return;
      DateTime now = DateTime.now();

      DateTime alarmTime = DateTime(
        now.year,
        now.month,
        now.day,
        selectedtime!.hour,
        selectedtime!.minute,
      );

      if (alarmTime.isBefore(now)) {
        alarmTime = alarmTime.add(const Duration(days: 1));
      }

      int idss = usrids.hashCode;

      int seconds = alarmTime.difference(now).inSeconds;

      notificationss.settimer(idss,setnaam, seconds);

      FirebaseFirestore.instance
        .collection("allnotes")
        .doc(usrids)
        .update({
        "reminder_time":alarmTime
      });
    }

  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        // leading: Padding(padding: EdgeInsets.only(top: 3,bottom: 3,left: 20,right: 0),
        // child: Image.asset("assets/images/notebook.png",),),
        backgroundColor: Color(0xFF3D4EB8),
        title: Text("Snap Note",style: GoogleFonts.afacad(color: Colors.white,fontSize: 28,)),
        // actions: [
        //   Consumer<fires>(
        //     builder: (context,provider,child) {
        //       return IconButton(onPressed: (){
        //         showDialog(context: context,
        //             builder: (BuildContext context){
        //               return  AlertDialog(
        //                   title: Text("Logout"),
        //                   content: Text("Are You Sure to Logout your Account"),
        //                   actions: [
        //                     TextButton(onPressed: (){
        //                       Navigator.pop(context);
        //                     }, child: Text("No")),
        //                     TextButton(onPressed: (){
        //                       provider.logouts();
        //                     }, child: Text("Yes")),
        //                   ],
        //                 );
        //
        //             }
        //         );
        //       }, icon: Icon(Icons.login,size: 25,color: Colors.white,));
        //     }
        //   ),
        //   SizedBox(width: 20,),
        // ],
        actions: [
        Image.asset("assets/images/notebook.png",height: 40,),
          SizedBox(width: 25,)
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            StreamBuilder(
              stream: FirebaseFirestore.instance
                  .collection("alluser")
                  .doc(users!.uid)
                  .snapshots(),
              builder: (context, snapshot) {

                if (!snapshot.hasData) {
                  return Container(
                    height: 200,
                    color: Color(0xFF3D4EB8),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                var userdata = snapshot.data!;

                return Container(
                  height: 200,
                  color: Color(0xFF3D4EB8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      CircleAvatar(
                        maxRadius: 38,
                        child: Image.asset("assets/images/penguin.png"),
                      ),

                      SizedBox(height: 10),

                      Text(
                        userdata["Names"],
                        style: GoogleFonts.abyssinicaSil(
                          fontSize: 20,
                          color: Colors.white,
                        ),
                      ),

                      Text(
                        userdata["Email"],
                        style: TextStyle(color: Colors.white70),
                      ),

                    ],
                  ),
                );
              },
            ),

            Consumer<fires>(
              builder: (context, provider, child) {
                return ListTile(
                  title: Text("Logout"),
                  trailing: Icon(Icons.logout),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Logout"),
                          content: Text("Are you sure to logout?"),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text("No"),
                            ),
                            TextButton(
                              onPressed: () {
                                provider.logouts();
                              },
                              child: Text("Yes"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            )

          ],
        ),
      ),
      body: StreamBuilder(
        stream: showdbs. where('uerid',isEqualTo: auth.currentUser!.uid) .snapshots(),
        builder: (context, AsyncSnapshot<QuerySnapshot> shapshot){
          if(shapshot.data == null){
            return Center(child: CircularProgressIndicator(),);
          }
          if(!shapshot.hasData || shapshot.data!.docs.isEmpty){
            return Center(child: Text("Not Notes yet"),);
          }
          var mydoc = shapshot.data!.docs;
          return ListView(
            children: [
              for(var newdbs in mydoc)
                Container(
                  margin: EdgeInsets.only(top: 10,left: 15,right: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Color(0xFFFFFFFF),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 5,
                        // offset: ,
                        color: Color(0xD2CDCDCD),
                        spreadRadius: 2
                      )
                    ]
                  ),

                  // 3.13.26

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        leading: Icon(Icons.menu_book_sharp),
                        title: Text(newdbs["titles"]),
                        subtitle: Text(newdbs["contents"],maxLines: 1,overflow: TextOverflow.ellipsis,),
                        // trailing: Row(
                        //   crossAxisAlignment: CrossAxisAlignment.center,
                        //   mainAxisSize: MainAxisSize.min,
                        //   children: [
                        //     GestureDetector(onTap: (){
                        //       Navigator.push(context,
                        //       MaterialPageRoute(builder:(_)=>updatenote(
                        //         doIde:newdbs.id,
                        //         titless:newdbs["titles"],
                        //         contes:newdbs["contents"]
                        //       ) ));
                        //     },child: Icon(Icons.edit)),
                        //     Consumer<notess>(
                        //       builder: (context,provider,child) {
                        //         return IconButton(onPressed: (){
                        //           showDialog(context: context,
                        //           builder: (BuildContext context){
                        //             return Expanded(
                        //               child: AlertDialog(
                        //                 title: Text("Delete Note"),
                        //                 content: Text("Are You Shure to delete this notes"),
                        //                 actions: [
                        //                   TextButton(onPressed: (){
                        //                     Navigator.pop(context);
                        //                   }, child: Text("No")),
                        //                   TextButton(onPressed: (){
                        //                     provider.deletenote(newdbs.id);
                        //                     Navigator.pop(context);
                        //                   }, child: Text("Yes")),
                        //                 ],
                        //               ),
                        //             );
                        //           });
                        //         }, icon: Icon(Icons.delete,color: Colors.redAccent,));
                        //       }
                        //     ),
                        //   ],
                        // ),
                        trailing: PopupMenuButton(
                            color: Colors.white,
                            offset: Offset(-25, 30),
                            itemBuilder: (contex)=>[
                              PopupMenuItem(
                                onTap: (){
                                  Navigator.push(context,
                                      MaterialPageRoute(builder:(_)=>updatenote(
                                          doIde:newdbs.id,
                                          titless:newdbs["titles"],
                                          contes:newdbs["contents"]
                                      )));
                                },
                                value: 1,
                                child: Container(
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Text("Update Note")
                                    ],
                                  ),
                                ),
                              ),
                              // PopupMenuItem(
                              //   value: 2,
                              //   onTap: (){
                              //     settimes(newdbs['titles'],newdbs.id);
                              //   },
                              //   child: Row(
                              //     children: [
                              //       Icon(Icons.alarm),
                              //        SizedBox(
                              //         width: 10,
                              //       ),
                              //        // Text(selectedtime==null?"Set Remainder": "Alarm at:${selectedtime!.hour}:${selectedtime!.minute}")
                              //       newdbs["reminder_time"] == null?
                              //           Text("Set Remainder"):
                              //           Text("Alarm :${TimeOfDay.fromDateTime(
                              //             newdbs["remainder_time"].toDate()
                              //           ).format(context)}")
                              //     ],
                              //   ),
                              // ),

                              PopupMenuItem(
                                value: 2,
                                onTap: (){
                                  settimes(newdbs['titles'], newdbs.id);
                                },
                                child: Row(
                                  children: [
                                    Icon(Icons.alarm),
                                    SizedBox(width: 10),

                                    Builder(
                                      builder: (context) {
                                        Map<String, dynamic> data =
                                        newdbs.data() as Map<String, dynamic>;

                                        return data.containsKey("reminder_time") &&
                                            data["reminder_time"] != null
                                            ? Text(
                                          "Alarm at: ${TimeOfDay.fromDateTime(
                                            data["reminder_time"].toDate(),
                                          ).format(context)}",
                                        )
                                            : Text("Set Reminder");
                                      },
                                    ),
                                  ],
                                ),
                              ),
                              // second popupmenu

                              PopupMenuItem(
                                value: 3,
                                child: Consumer<notess>(
                                  builder: (context, provider, child) {
                                    return InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: Text("Delete Note"),
                                              content: Text("Are you sure to delete this note?"),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text("No"),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    provider.deletenote(newdbs.id);
                                                    Navigator.pop(context);
                                                  },
                                                  child: Text("Yes"),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      child: Row(
                                        children: [
                                          Icon(Icons.delete, color: Colors.red),
                                          SizedBox(width: 10),
                                          Text("Remove Note"),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              )
                            ]),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 51,bottom: 5),
                        child: Text(
                          DateFormat('dd MMM yyyy hh:mm a')
                              .format(newdbs["CreateAt"].toDate()),style: TextStyle(fontSize: 12),
                        )
                      ),
                    ],
                  ),

                ),


            ],
          );
        },
      ),

      floatingActionButton: FloatingActionButton(foregroundColor: Colors.white,backgroundColor: Color(0xFF3D4EB8),onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (_)=>addnotes()));
      },child: Icon(Icons.add),),
    );
  }
}
