import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:push_notification/features/home/home_screen.dart';
import 'package:push_notification/firebase_options.dart';
import 'package:push_notification/services/push_notification_service.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform
  );

  await PushNotificationService().initFCM();
  FirebaseMessaging.onBackgroundMessage(handleBackGroundMessage);
  runApp(const PushNotification());

}

class PushNotification extends StatelessWidget {
  const PushNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}


Future<void>handleBackGroundMessage(RemoteMessage message)async{
log(
    "MessageOpenedApp => ${message.notification!.title}",
  );
}