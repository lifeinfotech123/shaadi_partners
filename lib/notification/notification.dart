
import 'dart:async';
import 'dart:math';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationServices{
  final FlutterLocalNotificationsPlugin flutterLocalNotificationPlugin = FlutterLocalNotificationsPlugin();
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  void requestNotificationPermission () async{
    NotificationSettings settings  =  await messaging.requestPermission(
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
    if(settings.authorizationStatus == AuthorizationStatus.authorized){
      print("user granded permissin ");
    }else if (settings.authorizationStatus == AuthorizationStatus.provisional){
      print("user granded provisional permissin ");
    }else{
      print('User denied permission::::::::::::');
    }
  }

  void initLocalNotification(BuildContext context,RemoteMessage message) async{
    // var androidInitlization =  AndroidInitializationSettings("@mipmap/ic_launcher");
    var androidInitlization =  AndroidInitializationSettings("@drawable/ic_notification");
    var iosInitlization =  DarwinInitializationSettings();

    var initializationSettings =  InitializationSettings(
      android: androidInitlization,
      iOS: iosInitlization,
    );
    await flutterLocalNotificationPlugin.initialize(
        initializationSettings,
        onDidReceiveNotificationResponse: (payload){

        }
    );
  }




  Future<void> showNotification(RemoteMessage message)async {
    final AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    final InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);

    await flutterLocalNotificationPlugin.initialize(initializationSettings);
    print('this notyfing messgae');
    AndroidNotificationChannel channel =  AndroidNotificationChannel(
      Random.secure().nextInt(1000).toString(),
      "High Importance Notification",
      importance: Importance.max,
    );
    AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
      channel.id.toString(),
      channel.name.toString(),
      channelDescription: "1",
      importance: Importance.high,
      priority: Priority.high,
      ticker: "ticker",
      // icon: "@drawable/ic_notification"
    );

    DarwinNotificationDetails darwinNotificationDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    NotificationDetails notificationDetails = NotificationDetails(
      android:  androidNotificationDetails,
      iOS:  darwinNotificationDetails,
    );

    Future.delayed(Duration.zero,(){
      flutterLocalNotificationPlugin.show(
          0,
          message.notification!.title.toString(),
          message.notification!.body.toString(),
          notificationDetails
      );

    });

  }
  Future<String> getDeviceToken() async {
    await messaging.deleteToken(); // Delete current token
    String? token = await messaging.getToken(); // Get a new token
    return token!;
  }


  void isTokenRefresh() {
    messaging.onTokenRefresh.listen((newToken) {
      print("FCM token refreshed: $newToken");
      // You can update local storage or send the newToken to your server here
    });
  }

  Future<String> getRefreshedTokenOnce() {
    final completer = Completer<String>();
    messaging.onTokenRefresh.listen((newToken) {
      completer.complete(newToken);
    });
    return completer.future;
  }

  void firebaseInit(){
    FirebaseMessaging.onMessage.listen((message) {
      print(message.notification!.title.toString());
      print(message.notification!.body.toString());
      showNotification(message);
    });
  }





  Future<void> showNotificationWithData(String title, String body) async {
    final AndroidNotificationDetails androidNotificationDetails =
    AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'This channel is used for important notifications.',
      importance: Importance.max,
      priority: Priority.high,
    );

    final DarwinNotificationDetails darwinNotificationDetails =
    DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    final NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails,
    );

    await flutterLocalNotificationPlugin.show(
      0,
      title,
      body,
      notificationDetails,
    );
  }


}

