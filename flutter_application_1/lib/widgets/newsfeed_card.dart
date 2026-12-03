import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

class NewsfeedCard extends StatefulWidget {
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
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int _likesCount;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _likesCount--;
        _isLiked = false;
      } else {
        _likesCount++;
        _isLiked = true;
      }
    });
  }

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
                _UserAvatarWidget(
                  hasProfileImage: widget.hasprofileImage,
                  profileImage: widget.profileImage,
                  radius: 18.r,
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: 14.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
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
              text: widget.postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),
            _PostImageWidget(
              hasImage: widget.hasImage,
              postImage: widget.postImage,
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LikeActionButton(
                  likesCount: _likesCount,
                  isLiked: _isLiked,
                  onPressed: _toggleLike,
                ),
                _CommentActionButton(
                  onPressed: () {},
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
                _UserAvatarWidget(
                  hasProfileImage: widget.hasprofileImage,
                  profileImage: widget.profileImage,
                  radius: 15.r,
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

/// Enhancement 1: Dedicated widget for the post image area.
class _PostImageWidget extends StatelessWidget {
  final bool hasImage;
  final String postImage;

  const _PostImageWidget({
    required this.hasImage,
    required this.postImage,
  });

  @override
  Widget build(BuildContext context) {
    if (!hasImage || postImage.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(top: 10.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6.r),
        child: Image.asset(
          postImage,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

/// Enhancement 2: Avatar widget for user profile image.
class _UserAvatarWidget extends StatelessWidget {
  final bool hasProfileImage;
  final String profileImage;
  final double radius;

  const _UserAvatarWidget({
    required this.hasProfileImage,
    required this.profileImage,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final hasValidAsset = hasProfileImage && profileImage.isNotEmpty;

    return CircleAvatar(
      radius: radius,
      backgroundImage: hasValidAsset ? AssetImage(profileImage) : null,
      child: !hasValidAsset ? Icon(Icons.person, size: radius) : null,
    );
  }
}

/// Enhancement 3: Widget-based Like button showing number of likes.
class _LikeActionButton extends StatelessWidget {
  final int likesCount;
  final bool isLiked;
  final VoidCallback onPressed;

  const _LikeActionButton({
    required this.likesCount,
    required this.isLiked,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = isLiked ? fbPrimary : (Colors.grey[700] ?? Colors.grey);

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(4.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Row(
          children: [
            Icon(Icons.thumb_up, size: 16.sp, color: activeColor),
            SizedBox(width: 5.w),
            CustomText(
              text: '$likesCount',
              fontSize: 13.sp,
              color: activeColor,
              fontWeight: isLiked ? FontWeight.bold : FontWeight.normal,
            ),
          ],
        ),
      ),
    );
  }
}

/// Enhancement 3: Widget-based Comment icon button.
class _CommentActionButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _CommentActionButton({
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final buttonColor = Colors.grey[700] ?? Colors.grey;

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(4.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        child: Row(
          children: [
            Icon(Icons.chat_bubble_outline, size: 16.sp, color: buttonColor),
            SizedBox(width: 4.w),
            CustomText(
              text: 'Comment',
              fontSize: 13.sp,
              color: buttonColor,
            ),
          ],
        ),
      ),
    );
  }
}