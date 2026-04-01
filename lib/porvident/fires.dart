import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapnote/main.dart';
import 'package:snapnote/screen/firstscreen.dart';
import 'package:snapnote/screen/homepg.dart';
import 'package:snapnote/screen/resetpassword.dart';


class fires with ChangeNotifier{
  FirebaseAuth auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;
  final userdb = FirebaseFirestore.instance.collection("alluser");

  void logins(String emails, String passwords) async {
    try {
      await auth.signInWithEmailAndPassword(email: emails, password: passwords);
      Navigator.pushAndRemoveUntil(Navigatorkey.currentContext!,
          MaterialPageRoute(builder: (_) => homepg()),
          (router)=>false,);
    } catch (e) {
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text(e.toString(), style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.red,
      ));
    }
  }


  // void regss(String emails, String passwords,String name) async{
  //   try{
  //     final result =  await auth.createUserWithEmailAndPassword(email: emails, password: passwords);
  //     await db.collection('alluser').doc(result.user!.uid).set({
  //       "id":result.user!.uid,
  //       "Names":name,
  //       "Email":emails,
  //     });
  //     Navigator.pushAndRemoveUntil(Navigatorkey.currentContext!, MaterialPageRoute(builder: (_)=>homepg()),
  //         (router)=>false,
  //     );
  //   }catch(e){
  //     ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
  //       content: Text(e.toString(),style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,
  //     ));
  //   }
  //
  //
  // }




  void regss(String emails, String passwords,String name) async{
    try{
      final result = await auth.createUserWithEmailAndPassword(
          email: emails,
          password: passwords
      );

      // SEND WELCOME / VERIFY EMAIL
      await result.user!.sendEmailVerification();

      await db.collection('alluser').doc(result.user!.uid).set({
        "id":result.user!.uid,
        "Names":name,
        "Email":emails,
      });

      Navigator.pushAndRemoveUntil(
        Navigatorkey.currentContext!,
        MaterialPageRoute(builder: (_)=>homepg()),
            (router)=>false,
      );

    }catch(e){
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(
          SnackBar(
            content: Text(e.toString(),style: TextStyle(color: Colors.white)),
            backgroundColor: Colors.red,
          )
      );
    }
  }
  void logouts() async {
    try {
      await auth.signOut();
      Navigator.pushAndRemoveUntil(Navigatorkey.currentContext!,
          MaterialPageRoute(builder: (_) => firstscreen()),
            (router) => false,
      );
    } catch (e) {
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text(e.toString(), style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.red,
      ));
    }
  }

  void resetpasswords(String emails) async {
    try {
      await auth.sendPasswordResetEmail(email: emails);
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text("Check you Email", style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.green,
      ));

    } catch (e) {
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text(e.toString(), style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.red,
      ));
    }
  }
}