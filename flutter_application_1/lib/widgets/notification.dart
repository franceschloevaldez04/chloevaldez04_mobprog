import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

class NotificationWidget extends StatelessWidget {
  final String name;
  final String post;
  final String description;

  const NotificationWidget({
    super.key,
    required this.name,
    required this.post,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.person, size: 22.sp, color: Colors.black87),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: 15.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: 'Post: $post',
                  fontSize: 13.sp,
                  color: Colors.black87,
                ),
                SizedBox(height: 2.h),
                CustomText(
                  text: description,
                  fontSize: 12.sp,
                  color: Colors.black87,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          Icon(Icons.more_horiz, size: 20.sp, color: Colors.black87),
        ],
      ),
    );
  }
}