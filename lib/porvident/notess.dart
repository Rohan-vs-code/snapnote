import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:snapnote/main.dart';

class notess with ChangeNotifier{
  final dbss = FirebaseFirestore.instance.collection("allnotes");

  FirebaseAuth auth = FirebaseAuth.instance;

  void addnotes(String title,String content) async{
    String id = DateTime.now().millisecondsSinceEpoch.toString();
    try{
      await dbss.add({
        "id":id,
        "uerid":auth.currentUser!.uid,
        "titles":title,
        "contents":content,
        "CreateAt":Timestamp.now()
      });
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text("Your Note is Add",style: TextStyle(color: Colors.white),),backgroundColor: Colors.green,
      ));
      Navigator.pop(Navigatorkey.currentContext!);
    }catch(e){
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text(e.toString(),style: TextStyle(color: Colors.white),),backgroundColor: Colors.red,
      ));
    }

  }
  void updatenotes(String titles,String contents,String idss) async{
    try{
      await dbss.doc(idss).update({
        "titles":titles,
        "contents":contents,
      });
      Navigator.pop(Navigatorkey.currentContext!);
    }catch(e){
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text(e.toString()),
      ));
    }
  }

  void deletenote(String ids) async{
    try{
      await dbss.doc(ids).delete();
    }catch(e){
      ScaffoldMessenger.of(Navigatorkey.currentContext!).showSnackBar(SnackBar(
        content: Text(e.toString(),style: TextStyle(color: Colors.white),),backgroundColor: Colors.redAccent,
      ));
    }
  }
}