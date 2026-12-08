import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/screens/detail_screen.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

ImageProvider? _resolvePostImage(String path) {
  final trimmed = path.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    return NetworkImage(trimmed);
  }
  return AssetImage(trimmed);
}

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final bool hasprofileImage;
  final String postImage;
  final String profileImage;
  final String avatarImage;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.hasprofileImage = false,
    this.postImage = '',
    this.profileImage = '',
    this.avatarImage = '',
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likesCount;
  bool _isLiked = false;

  String get _effectiveAvatar => widget.profileImage.trim().isNotEmpty
      ? widget.profileImage.trim()
      : widget.avatarImage.trim();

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

  void _openDetail() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          userName: widget.userName,
          postContent: widget.postContent,
          date: widget.date,
          numOfLikes: _likesCount,
          imageUrl: widget.hasImage ? widget.postImage : '',
          profileImageUrl: widget.hasprofileImage ? _effectiveAvatar : '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final avatarProvider = _resolvePostImage(_effectiveAvatar);
    final showAvatar = widget.hasprofileImage || _effectiveAvatar.isNotEmpty;
    final postMediaProvider =
        widget.hasImage ? _resolvePostImage(widget.postImage) : null;
    final isNetworkMedia = widget.postImage.trim().startsWith('http://') ||
        widget.postImage.trim().startsWith('https://');

    return Card(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      color: Colors.white,
      elevation: 1,
      child: InkWell(
        onTap: _openDetail,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 18.r,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: showAvatar ? avatarProvider : null,
                    onBackgroundImageError:
                        (showAvatar && avatarProvider != null) ? (_, __) {} : null,
                    child: (!showAvatar || avatarProvider == null)
                        ? Icon(Icons.person, size: 18.sp, color: Colors.black87)
                        : null,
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
              if (widget.hasImage && postMediaProvider != null) ...[
                SizedBox(height: 10.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6.r),
                  child: isNetworkMedia
                      ? Image.network(
                          widget.postImage.trim(),
                          width: double.infinity,
                          height: 220.h,
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
                          widget.postImage.trim(),
                          width: double.infinity,
                          height: 220.h,
                          fit: BoxFit.cover,
                        ),
                ),
              ],
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                      size: 18.sp,
                      color: _isLiked ? fbPrimary : Colors.grey[700],
                    ),
                    label: CustomText(
                      text: _likesCount == 0 ? 'Like' : '$_likesCount Likes',
                      fontSize: 13.sp,
                      color: _isLiked ? fbPrimary : Colors.grey[700] ?? Colors.grey,
                      fontWeight:
                          _isLiked ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _openDetail,
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      size: 18.sp,
                      color: Colors.grey[700],
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: 13.sp,
                      color: Colors.grey[700] ?? Colors.grey,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _openDetail,
                    icon: Icon(
                      Icons.share_outlined,
                      size: 18.sp,
                      color: Colors.grey[700],
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 13.sp,
                      color: Colors.grey[700] ?? Colors.grey,
                    ),
                  ),
                ],
              ),
              const Divider(height: 18),
              Row(
                children: [
                  CircleAvatar(
                    radius: 15.r,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: showAvatar ? avatarProvider : null,
                    child: (!showAvatar || avatarProvider == null)
                        ? Icon(Icons.person, size: 15.sp, color: Colors.black87)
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
                    onPressed: _openDetail,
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
      ),
    );
  }
}