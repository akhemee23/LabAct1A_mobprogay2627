import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'app_image.dart';
import 'custom_text.dart';

/// Reusable wall/feed post (formerly NewsFeedCard).
///
/// [imageUrl] and [profileImageUrl] accept either an asset path
/// (e.g. 'assets/images/atan.jpg') or a network URL. Leave [imageUrl]
/// empty for a text-only post; an empty [profileImageUrl] shows a
/// default person avatar.
class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  // Each action shares the row equally and shrinks on narrow screens
  // instead of overflowing.
  Widget _action(IconData icon, String label) => Expanded(
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: TextButton.icon(
        onPressed: () {},
        icon: Icon(icon, color: FB_DARK_PRIMARY, size: ScreenUtil().setSp(20)),
        label: CustomFont(text: label, fontSize: 13, color: FB_DARK_PRIMARY),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: ScreenUtil().setHeight(8)),
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      color: Colors.white,
      shape: const RoundedRectangleBorder(),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppAvatar(source: profileImageUrl, radius: 20),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: userName,
                        fontSize: 15,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomFont(
                            text: date,
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(8)),
            CustomFont(text: postContent, fontSize: 15, color: Colors.black),
            SizedBox(height: ScreenUtil().setHeight(8)),
            if (imageUrl.trim().isNotEmpty)
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1080),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                    child: AspectRatio(
                      aspectRatio: 4 / 5,
                      child: AppImage(
                        source: imageUrl,
                        width: double.infinity,
                        fallbackIcon: Icons.broken_image_outlined,
                      ),
                    ),
                  ),
                ),
              ),
            SizedBox(height: ScreenUtil().setHeight(5)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _action(Icons.thumb_up, numOfLikes.toString()),
                _action(Icons.comment, 'Comment'),
                _action(Icons.redo, 'Share'),
              ],
            ),
            Row(
              children: [
                AppAvatar(
                  source: profileImageUrl,
                  radius: ScreenUtil().setSp(12),
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: ScreenUtil().setSp(10)),
                    alignment: Alignment.centerLeft,
                    height: ScreenUtil().setHeight(32),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.all(
                        Radius.circular(ScreenUtil().setSp(10)),
                      ),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomFont(
              text: 'View comments',
              fontSize: ScreenUtil().setSp(13),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }
}
