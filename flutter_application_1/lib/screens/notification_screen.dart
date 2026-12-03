import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/widgets/notification.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView(
        children: const [
          NotificationWidget(
            name: 'John Doe',
            post: 'Flutter is awesome!',
            description: 'liked your post',
          ),
          Divider(height: 1, color: Colors.black12),
          NotificationWidget(
            name: 'Jane Smith',
            post: 'I totally agree with you!',
            description: 'commented on your post',
          ),
          Divider(height: 1, color: Colors.black12),
          NotificationWidget(
            name: 'Berry Allen',
            post: 'Just finished a 10k run!',
            description: 'liked your post',
          ),
          Divider(height: 1, color: Colors.black12),
          NotificationWidget(
            name: 'Miles Morales',
            post: 'With great power comes great responsibility.',
            description: 'commented on your post',
          ),
          Divider(height: 1, color: Colors.black12),
        ],
      ),
    );
  }
}