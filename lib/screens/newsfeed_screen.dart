import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      // Asset profile picture, text-only post
      const PostCard(
        userName: 'DARLENG ANTONIO',
        postContent: 'Kamusta BAY!',
        numOfLikes: 100,
        profileImageUrl: 'assets/images/atan_icon.jpg',
        date: 'October 11',
      ),
      // Asset profile picture + asset post image
      const PostCard(
        userName: 'ARVY KARLSON',
        postContent: 'Kicking off the holiday season with ICpEP-NCR!',
        numOfLikes: 200,
        profileImageUrl: 'assets/images/atan_icon.jpg',
        imageUrl: 'assets/images/atan.jpg',
        date: 'December 2',
      ),
      // Network profile picture + network post image
      const PostCard(
        userName: 'Flutter Dev',
        postContent: 'Exploring Flutter network images and custom widgets!',
        numOfLikes: 58,
        profileImageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
        imageUrl: 'https://picsum.photos/id/237/400/500',
        date: 'December 15',
      ),
      // Empty values -> fallback avatar, no image
      const PostCard(
        userName: 'Anonymous',
        postContent: 'No profile picture here, so the fallback avatar shows.',
        numOfLikes: 3,
        date: 'December 20',
      ),
    ];

    if (MediaQuery.sizeOf(context).width >= 900) {
      return Column(children: cards);
    }

    return Container(
      color: const Color(0xFFF0F2F5),
      child: ListView(children: cards),
    );
  }
}
