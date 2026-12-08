import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    required this.imageUrl,
    required this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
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

  bool _isNetworkPath(String path) {
    final lower = path.trim().toLowerCase();
    return lower.startsWith('http://') || lower.startsWith('https://');
  }

  Widget _buildDetailImage(String path) {
    final cleaned = path.trim();
    if (cleaned.isEmpty) {
      return const SizedBox.shrink();
    }

    if (_isNetworkPath(cleaned)) {
      return Image.network(
        cleaned,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Padding(
          padding: EdgeInsets.all(16.w),
          child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
        ),
      );
    }

    return Image.asset(
      cleaned,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Padding(
        padding: EdgeInsets.all(16.w),
        child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
      ),
    );
  }

  Widget _buildProfileAvatar(String path) {
    final cleaned = path.trim();
    if (cleaned.isEmpty) {
      return CircleAvatar(
        radius: 20.r,
        backgroundColor: Colors.grey[200],
        child: const Icon(Icons.person, color: Colors.grey),
      );
    }

    final ImageProvider provider =
        _isNetworkPath(cleaned) ? NetworkImage(cleaned) : AssetImage(cleaned);

    return CircleAvatar(
      radius: 20.r,
      backgroundImage: provider,
      onBackgroundImageError: (_, __) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color activeColor = _isLiked ? fbPrimary : fbDarkPrimary;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.userName),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailImage(widget.imageUrl),
            SizedBox(height: 16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Row(
                children: [
                  _buildProfileAvatar(widget.profileImageUrl),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: 15.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: widget.date.isEmpty
                                  ? 'Just now'
                                  : widget.date,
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
                  const Icon(Icons.more_horiz, color: Colors.grey),
                ],
              ),
            ),
            if (widget.postContent.trim().isNotEmpty) ...[
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: CustomText(
                  text: widget.postContent,
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),
            ],
            SizedBox(height: 14.h),
            const Divider(height: 1, color: Colors.black12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 4.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _isLiked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                      color: activeColor,
                      size: 18.sp,
                    ),
                    label: CustomText(
                      text: (_likesCount == 0)
                          ? 'Like'
                          : _likesCount.toString(),
                      fontSize: 13.sp,
                      color: activeColor,
                      fontWeight:
                          _isLiked ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.comment_outlined,
                      color: fbDarkPrimary,
                      size: 18.sp,
                    ),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: 13.sp,
                      color: fbDarkPrimary,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.share_outlined,
                      color: fbDarkPrimary,
                      size: 18.sp,
                    ),
                    label: CustomText(
                      text: 'Share',
                      fontSize: 13.sp,
                      color: fbDarkPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}