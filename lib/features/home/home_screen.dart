import 'package:flutter/material.dart';
import 'package:push_notification/services/push_notification_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Push Notification"), centerTitle: true),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () {
                //Person	Token used	Who gets notification
                //A sends message to B	B’s token	✅ B
                //B sends message to A	A’s token	✅ A
                PushNotificationService().sendPushNotification(
                  deviceToken:
                   // A person Token
                  "dnXgW4kASoyxdtuzhHcKtZ:APA91bEYz-QlnXG1LIhb5PUCWaNLA0YYoGELj8qr1E0rx19JEtfGhnvpAia5UwuV0sCQ7-jE56ArirfW3x2gGDJORQeVwKXTWIRhFmmrOSmByCCseJ5sBeQ",
                   //B Person Token  //  "fbn_YUgnTLuTqzDRsULLyG:APA91bGyyP6Z7iZdN8vOlP0d7tr2t1ZF9-8Qj5Du43ePSjr1NO32vcdPB9FoDv5nEuzFdZ-VPGQxKZS5kfwqSK9j0egZkfdoE0PmzFPdmcCpgSRRYN6jJ6A",
                  title: "Test",
                  body: "Test Push Notification.",
                );
              },
              child: Text(
                "Push Notification",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
