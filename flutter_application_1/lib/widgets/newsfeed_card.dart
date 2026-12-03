import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final bool hasprofileImage;
  final String postImage;
  final String profileImage;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.hasprofileImage = false,
    this.postImage = '',
    this.profileImage = '',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      color: Colors.white,
      elevation: 1,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 18.r,
                  backgroundImage: hasprofileImage && profileImage.isNotEmpty
                      ? AssetImage(profileImage)
                      : null,
                  child: !(hasprofileImage && profileImage.isNotEmpty)
                      ? const Icon(Icons.person)
                      : null,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: 14.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 4.w),
                          Icon(Icons.public, size: 13.sp, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(
              text: postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),
            if (hasImage && postImage.isNotEmpty) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(6.r),
                child: Image.asset(
                  postImage,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.thumb_up, size: 16.sp, color: fbPrimary),
                    SizedBox(width: 5.w),
                    CustomText(
                      text: '$numOfLikes',
                      fontSize: 13.sp,
                      color: Colors.grey[700] ?? Colors.grey,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.chat_bubble_outline,
                      size: 16.sp,
                      color: Colors.grey[700],
                    ),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: 'Comment',
                      fontSize: 13.sp,
                      color: Colors.grey[700] ?? Colors.grey,
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.share, size: 16.sp, color: fbPrimary),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: 'Share',
                      fontSize: 13.sp,
                      color: Colors.grey[700] ?? Colors.grey,
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 18),
            Row(
              children: [
                CircleAvatar(
                  radius: 15.r,
                  backgroundImage: hasprofileImage && profileImage.isNotEmpty
                      ? AssetImage(profileImage)
                      : null,
                  child: !(hasprofileImage && profileImage.isNotEmpty)
                      ? const Icon(Icons.person, size: 16)
                      : null,
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 7.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: CustomText(
                      text: 'Write a comment...',
                      fontSize: 13.sp,
                      color: Colors.grey[700] ?? Colors.grey,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.send, size: 20.sp, color: fbPrimary),
                  constraints: const BoxConstraints(),
                  padding: EdgeInsets.only(left: 8.w),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            CustomText(
              text: 'View all comments',
              fontSize: 13.sp,
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
  }
}