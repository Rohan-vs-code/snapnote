import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:snapnote/givepg/givepg.dart';
import 'package:snapnote/notefications/notificationss.dart';
import 'package:snapnote/porvident/fires.dart';
import 'package:snapnote/porvident/notess.dart';
import 'package:snapnote/screen/splashs.dart';
import 'firebase_options.dart';

final Navigatorkey = GlobalKey<NavigatorState>();

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  notificationss.initss();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context)=>fires()),
        ChangeNotifierProvider(create: (context)=>notess())
      ],
      child: MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: splashs(),
      navigatorKey: Navigatorkey,
    ),
    );
  }
}

7