import 'package:material_ui/material_ui.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({
    super.key,
    this.onLike,
    this.targetPostContent,
    this.onTargetPostHandled,
  });

  final ValueChanged<String>? onLike;
  final String? targetPostContent;
  final VoidCallback? onTargetPostHandled;

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final Map<String, GlobalKey> _postKeys = {};

  @override
  void initState() {
    super.initState();
    _scheduleTargetScroll();
  }

  @override
  void didUpdateWidget(covariant NewsFeedScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetPostContent != widget.targetPostContent) {
      _scheduleTargetScroll();
    }
  }

  void _scheduleTargetScroll() {
    final targetPostContent = widget.targetPostContent;
    if (targetPostContent == null) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final targetContext = _postKeys[targetPostContent]?.currentContext;
      if (targetContext == null) return;
      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.1,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      ).then((_) {
        if (mounted && widget.targetPostContent == targetPostContent) {
          widget.onTargetPostHandled?.call();
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    NewsFeedCard post({
      required String userName,
      required String postContent,
      required String date,
      int numOfLikes = 0,
      bool hasImage = false,
      String? postImagePath,
    }) {
      return NewsFeedCard(
        key: _postKeys.putIfAbsent(postContent, GlobalKey.new),
        userName: userName,
        postContent: postContent,
        date: date,
        numOfLikes: numOfLikes,
        hasImage: hasImage,
        avatarPath: userName == 'ARVY KARLSON'
            ? 'assets/images/arvy_icon.jpg'
            : 'assets/images/darleng_icon.jpg',
        postImagePath: postImagePath,
        onLike: () => widget.onLike?.call(postContent),
      );
    }

    final cards = [
      post(
        userName: 'DARLENG ANTONIO',
        postContent: 'Kamusta BAY!',
        numOfLikes: 100,
        date: 'October 11',
      ),
      post(
        userName: 'ARVY KARLSON',
        postContent: 'Kicking off the holiday season with ICpEP-NCR!',
        numOfLikes: 200,
        hasImage: true,
        postImagePath: 'assets/images/post_portrait.jpg',
        date: 'December 2',
      ),
      post(
        userName: 'DARLENG ANTONIO',
        postContent: 'A great day to learn something new!',
        numOfLikes: 58,
        date: 'December 1',
      ),
      post(
        userName: 'ARVY KARLSON',
        postContent: 'Enjoying the little moments with friends.',
        numOfLikes: 76,
        hasImage: true,
        postImagePath: 'assets/images/post_heart.jpg',
        date: 'November 30',
      ),
      post(
        userName: 'DARLENG ANTONIO',
        postContent: 'Today is a perfect day for a fresh start.',
        numOfLikes: 42,
        date: 'November 29',
      ),
      post(
        userName: 'ARVY KARLSON',
        postContent: 'Working on new ideas for our next project.',
        numOfLikes: 91,
        hasImage: true,
        postImagePath: 'assets/images/post_eye.jpg',
        date: 'November 28',
      ),
      post(
        userName: 'DARLENG ANTONIO',
        postContent: 'Keep going. Progress is progress, no matter how small.',
        numOfLikes: 35,
        hasImage: true,
        postImagePath: 'assets/images/post_mountain.jpg',
        date: 'November 27',
      ),
      post(
        userName: 'ARVY KARLSON',
        postContent: 'A little visitor joined me on my walk today.',
        numOfLikes: 63,
        hasImage: true,
        postImagePath: 'assets/images/post_bird.jpg',
        date: 'November 26',
      ),
      post(
        userName: 'DARLENG ANTONIO',
        postContent: 'Sharing a little inspiration for your week!',
        numOfLikes: 84,
        date: 'November 25',
      ),
      post(
        userName: 'ARVY KARLSON',
        postContent: 'An unforgettable afternoon exploring the forest.',
        numOfLikes: 119,
        hasImage: true,
        postImagePath: 'assets/images/post_forest.jpg',
        date: 'November 24',
      ),
    ];

    if (MediaQuery.sizeOf(context).width >= 900) {
      return Column(children: cards);
    }

    return Container(
      color: const Color(0xFFF0F2F5),
      child: SingleChildScrollView(child: Column(children: cards)),
    );
  }
}
