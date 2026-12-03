import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        PostCard(
          userName: 'Berry Allen',
          postContent:
              'Just finished a 10k run! Feeling great and ready to take on the day. #Running #Fitness',
          date: '2 hours ago',
          numOfLikes: 1500,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/walking.jpg',
          profileImage: 'assets/images/berry.jpg',
        ),
        PostCard(
          userName: 'Miles Morales',
          postContent: 'With great power comes great responsibility. #SpiderMan',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/spiderman.jpg',
          profileImage: 'assets/images/miles_morales.jpg',
        ),
        PostCard(
          userName: 'Frances Chloe Valdez',
          postContent:
              'Testing hybrid asset + network image handling and fallback states.',
          date: 'Just now',
          numOfLikes: 240,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'https://picsum.photos/seed/newsfeed_post/800/450',
          profileImage: '',
        ),
      ],
    );
  }
}