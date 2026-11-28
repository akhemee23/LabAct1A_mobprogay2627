import 'package:material_ui/material_ui.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      const NewsFeedCard(
        userName: 'DARLENG ANTONIO',
        postContent: 'Kamusta BAY!',
        numOfLikes: 100,
        avatarPath: 'assets/images/atan_icon.jpg',
        date: 'October 11',
      ),
      const NewsFeedCard(
        userName: 'ARVY KARLSON',
        postContent: 'Kicking off the holiday season with ICpEP-NCR!',
        numOfLikes: 200,
        hasImage: true,
        avatarPath: 'assets/images/atan_icon.jpg',
        postImagePath: 'assets/images/atan.jpg',
        date: 'December 2',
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
