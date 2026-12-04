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
            post: 'Nice view!',
            description: 'liked your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=John',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Jane Smith',
            post: 'I totally agree with you!',
            description: 'commented on your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Jane',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Berry Allen',
            post: 'Just finished a 10k run!',
            description: 'posted a new photo',
            avatarImage: 'assets/images/berry.jpg',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Miles Morales',
            post: 'With great power comes great responsibility.',
            description: 'posted a new photo',
            avatarImage: 'assets/images/miles_morales.jpg',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Alex Rivera',
            post: 'That F1 edit looks so cool!',
            description: 'liked your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Alex',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Sam Taylor',
            post: 'Love the calm sea vibes!',
            description: 'commented on your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Sam',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Kate Mendoza',
            post: 'Finally taking a break after a long week!',
            description: 'liked your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Kate',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Liam Carter',
            post: 'Super clean UI layout!',
            description: 'commented on your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Liam',
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Mia Santos',
            post: 'A little photo dump of the week',
            description: 'liked your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Mia',
            fallbackIcon: Icons.person,
          ),
          Divider(height: 1, color: Colors.black12),
          CustomInfo(
            name: 'Noah Cruz',
            post: 'Racing dreams unlocked!',
            description: 'commented on your post',
            avatarImage: 'https://api.dicebear.com/9.x/avataaars/png?seed=Noah',
            fallbackIcon: Icons.person,
          ),
          Divider(height: 1, color: Colors.black12),
        ],
      ),
    );
  }
}