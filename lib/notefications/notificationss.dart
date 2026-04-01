import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:snapnote/porvident/notess.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class notificationss{
   static FlutterLocalNotificationsPlugin notifications = FlutterLocalNotificationsPlugin();

  static initss()async{
    AndroidInitializationSettings android = AndroidInitializationSettings("@mipmap/notebook");

    InitializationSettings settingss = InitializationSettings(
      android: android
    );

    await notifications.initialize(settings: settingss);

    await notifications.resolvePlatformSpecificImplementation
    <AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();

    await notifications.resolvePlatformSpecificImplementation
    <AndroidFlutterLocalNotificationsPlugin>()?.requestExactAlarmsPermission();

    tz.initializeTimeZones();
  }

  static settimer(int ids, String titlename, int secd) async{
    AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        "notes id",
        "Snap Notes"
    );
    NotificationDetails detailss = NotificationDetails(android: androidDetails);
    
    await notifications.zonedSchedule(
        id: ids,
        title: titlename,
        body: "This is Your Alarm of Snap Note",
        scheduledDate: tz.TZDateTime.now(tz.local).add(Duration(seconds: secd)),
        notificationDetails: detailss,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle
    );
  }

}