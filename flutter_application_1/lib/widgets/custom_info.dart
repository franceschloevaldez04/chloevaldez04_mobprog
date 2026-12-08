import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/screens/detail_screen.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

ImageProvider? _resolveImageProvider(String imagePath) {
  final trimmed = imagePath.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    return NetworkImage(trimmed);
  }
  return AssetImage(trimmed);
}

class CustomInfo extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String avatarImage;
  final IconData fallbackIcon;
  final String date;
  final int numOfLikes;
  final String imageUrl;

  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarImage = '',
    this.fallbackIcon = Icons.info_outline,
    this.date = '',
    this.numOfLikes = 0,
    this.imageUrl = '',
  });

  @override
  Widget build(BuildContext context) {
    final provider = _resolveImageProvider(avatarImage);

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              userName: name,
              postContent: post,
              date: date,
              numOfLikes: numOfLikes,
              imageUrl: imageUrl,
              profileImageUrl: avatarImage,
            ),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: Colors.grey[200],
              backgroundImage: provider,
              onBackgroundImageError: provider != null ? (_, __) {} : null,
              child: provider == null
                  ? Icon(fallbackIcon, size: 20.sp, color: Colors.black87)
                  : null,
            ),
            SizedBox(width: 12.w),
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
                    text: post,
                    fontSize: 13.sp,
                    color: Colors.black87,
                  ),
                  SizedBox(height: 2.h),
                  CustomText(
                    text: description,
                    fontSize: 12.sp,
                    color: Colors.grey[700] ?? Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ],
              ),
            ),
            Icon(Icons.more_horiz, size: 20.sp, color: Colors.black87),
          ],
        ),
      ),
    );
  }
}