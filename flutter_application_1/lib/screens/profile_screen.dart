import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/widgets/custom_button.dart';
import 'package:flutter_application_1/widgets/custom_info.dart';
import 'package:flutter_application_1/widgets/custom_text.dart';
import 'package:flutter_application_1/widgets/post_card.dart';

ImageProvider? _resolveProfileImage(String path) {
  final trimmed = path.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
    return NetworkImage(trimmed);
  }
  return AssetImage(trimmed);
}

class ProfileScreen extends StatefulWidget {
  final String fullName;
  final String followersCount;
  final String followingCount;
  final String coverImage;
  final String avatarImage;

  const ProfileScreen({
    super.key,
    this.fullName = 'Frances Chloe Valdez',
    this.followersCount = '1.8K',
    this.followingCount = '420',
    this.coverImage = 'https://picsum.photos/seed/chloe_cover/800/400',
    this.avatarImage = 'assets/images/chloe.jpg',
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;

  Widget _buildPhotoTile(String path) {
    final trimmed = path.trim();
    final provider = _resolveProfileImage(trimmed);
    final isNetwork =
        trimmed.startsWith('http://') || trimmed.startsWith('https://');

    if (provider == null) {
      return Container(
        color: Colors.grey[200],
        alignment: Alignment.center,
        child: Icon(Icons.image_not_supported, size: 28.sp, color: Colors.grey),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(6.r),
      child: isNetwork
          ? Image.network(
              trimmed,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[200],
                alignment: Alignment.center,
                child: const Icon(Icons.broken_image, color: Colors.grey),
              ),
            )
          : Image.asset(
              trimmed,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[200],
                alignment: Alignment.center,
                child: const Icon(Icons.broken_image, color: Colors.grey),
              ),
            ),
    );
  }

  Widget _posts() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      child: Column(
        children: [
          PostCard(
            userName: widget.fullName,
            postContent:
                'Finally taking a break after a long week of coding and school activities.',
            date: 'Today at 10:30 AM',
            numOfLikes: 320,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/view.jpg',
            profileImage: widget.avatarImage,
          ),
          PostCard(
            userName: widget.fullName,
            postContent:
                'A little photo dump of the things that made my week better.',
            date: 'Yesterday at 3:45 PM',
            numOfLikes: 215,
            hasImage: true,
            hasprofileImage: true,
            postImage: 'assets/images/sea.jpg',
            profileImage: widget.avatarImage,
          ),
          PostCard(
            userName: widget.fullName,
            postContent:
                'I need a vacation from my responsibilities. Just kidding, I love what I do!',
            date: '2 days ago at 1:15 PM',
            numOfLikes: 148,
            hasImage: false,
            hasprofileImage: false,
            postImage: '',
            profileImage: 'assets/images/chloe.jpg',
          ),
        ],
      ),
    );
  }

  Widget _about() {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      children: const [
        CustomInfo(
          name: 'Education',
          post: 'Bachelor of Science in Information Technology',
          description: 'College student interested in technology and software development.',
          fallbackIcon: Icons.school,
        ),
        Divider(height: 1, color: Colors.black12),
        CustomInfo(
          name: 'Skills & Tools',
          post: 'UI/UX Design, Figma, Wireframing, Prototyping',
          description: 'Focused on creating clean, intuitive, and user-friendly designs with attention to layout and user experience.',
          fallbackIcon: Icons.code,
        ),
        Divider(height: 1, color: Colors.black12),
        CustomInfo(
          name: 'Location & Interests',
          post: 'Metro Manila, Philippines',
          description: 'Watching Formula 1 and playing roblox games in my free time.',
          fallbackIcon: Icons.location_on,
        ),
      ],
    );
  }

  Widget _photos() {
    final photoSources = <String>[
      'assets/images/f1.jpg',
      'assets/images/chloe.jpg',
      'assets/images/sea.jpg',
      'assets/images/view.jpg',
      'https://picsum.photos/seed/gallery1/400/400',
      'https://picsum.photos/seed/gallery2/400/400',
    ];

    return GridView.count(
      primary: false,
      padding: EdgeInsets.all(14.w),
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      crossAxisCount: 2,
      children: photoSources.map(_buildPhotoTile).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final coverProvider = _resolveProfileImage(widget.coverImage);
    final avatarProvider = _resolveProfileImage(widget.avatarImage);

    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 180.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: coverProvider != null
                          ? DecorationImage(
                              image: coverProvider,
                              fit: BoxFit.cover,
                            )
                          : null,
                    ),
                    child: coverProvider == null
                        ? Center(
                            child: Icon(
                              Icons.landscape,
                              size: 40.sp,
                              color: Colors.grey[600],
                            ),
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: -45.r,
                    left: 18.w,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 45.r,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: avatarProvider,
                          onBackgroundImageError:
                              avatarProvider != null ? (_, __) {} : null,
                          child: avatarProvider == null
                              ? Icon(
                                  Icons.person,
                                  size: 42.sp,
                                  color: Colors.black87,
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: CircleAvatar(
                            radius: 15.r,
                            backgroundColor: Colors.grey[200],
                            child: Icon(
                              Icons.camera_alt,
                              size: 16.sp,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 54.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.fullName,
                      fontSize: 18.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        CustomText(
                          text: widget.followersCount,
                          fontSize: 14.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 4.w),
                        CustomText(
                          text: 'Followers',
                          fontSize: 14.sp,
                          color: Colors.grey[700] ?? Colors.grey,
                        ),
                        SizedBox(width: 8.w),
                        Icon(Icons.circle, size: 5.sp, color: Colors.grey),
                        SizedBox(width: 8.w),
                        CustomText(
                          text: widget.followingCount,
                          fontSize: 14.sp,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: 4.w),
                        CustomText(
                          text: 'Following',
                          fontSize: 14.sp,
                          color: Colors.grey[700] ?? Colors.grey,
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        CustomButton(
                          buttonType: _isFollowing ? 'outlined' : 'elevated',
                          buttonName: _isFollowing ? 'Following' : 'Follow',
                          fontColor: _isFollowing ? fbPrimary : Colors.white,
                          outlineColor: fbPrimary,
                          onPressed: () {
                            setState(() {
                              _isFollowing = !_isFollowing;
                            });
                          },
                        ),
                        SizedBox(width: 10.w),
                        CustomButton(
                          buttonType: 'outlined',
                          buttonName: 'Message',
                          fontColor: Colors.black87,
                          outlineColor: Colors.grey,
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              TabBar(
                indicatorColor: fbDarkPrimary,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: 14.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: 14.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: 14.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 750.h,
                child: TabBarView(
                  children: [
                    _posts(),
                    _about(),
                    _photos(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}