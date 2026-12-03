import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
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
        NewsfeedCard(
          userName: 'Miles Morales',
          postContent: 'With great power comes great responsibility. #SpiderMan',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          hasprofileImage: true,
          postImage: 'assets/images/spiderman.jpg',
          profileImage: 'assets/images/miles_morales.jpg',
        ),
      ],
    );
  }
}