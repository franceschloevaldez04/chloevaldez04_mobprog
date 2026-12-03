import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/widgets/custom_info.dart';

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
          CustomInfo(
            name: 'John Doe',
            post: 'Flutter is awesome!',
            description: 'liked your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=John',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Jane Smith',
            post: 'I totally agree with you!',
            description: 'commented on your post',
            avatarImage: 'assets/images/berry.jpg',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Berry Allen',
            post: 'Just finished a 10k run!',
            description: 'liked your post',
            avatarImage: '',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Miles Morales',
            post: 'With great power comes great responsibility.',
            description: 'commented on your post',
            avatarImage: 'assets/images/miles_morales.jpg',
          ),
          Divider(height: 1, color: Colors.black12),
        ],
      ),
    );
  }
}