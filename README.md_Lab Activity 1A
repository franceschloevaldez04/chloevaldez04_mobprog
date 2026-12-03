# valdez_mobprog

Flutter Facebook replication laboratory activity.

## Lab Activity 1: Discussion

**Laboratory Discussion:** *Discuss how you integrate the Image to the `newsfeed_card.dart` and make it dynamic whether it has image or not.*

To integrate the `Image` widget dynamically into `newsfeed_card.dart`, I added `hasImage` (`bool?`) and `postImage` (`String?`) parameters to the `NewsfeedCard` widget so that each post created in `NewsfeedScreen` can specify whether it contains an image and pass its corresponding asset path (`postImage`). 

Inside the `build()` method of `NewsfeedCard`, I used a conditional check (`if (hasImage == true && postImage != null && postImage!.isNotEmpty)`) to dynamically render `Image.asset(postImage!)` only when an image is provided. When `hasImage` is `false` or `postImage` is empty/null, it renders `const SizedBox.shrink()` instead, ensuring posts without images display cleanly without errors or hardcoded fallback assets.