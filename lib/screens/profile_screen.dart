import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/app_image.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _isFollowing = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this)
      ..addListener(() {
        if (!_tabController.indexIsChanging) setState(() {});
      });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: CustomText(
          text: PROFILE_NAME,
          fontSize: ScreenUtil().setSp(20),
          color: FB_PRIMARY,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          // Keep the profile a readable width on desktop/web.
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: _content(),
          ),
        ),
      ),
    );
  }

  Widget _content() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header(),
        SizedBox(height: ScreenUtil().setHeight(10)),
        _profileDetails(),
        SizedBox(height: ScreenUtil().setHeight(10)),
        TabBar(
          controller: _tabController,
          labelColor: Colors.black,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.black,
          tabs: const [
            Tab(text: 'Posts'),
            Tab(text: 'About'),
            Tab(text: 'Photos'),
          ],
        ),
        // Tab contents are rendered inline (not in a fixed-height
        // TabBarView) so the whole page scrolls as one.
        [_posts(), _about(), _photos()][_tabController.index],
      ],
    );
  }

  // Cover photo + overlapping profile picture
  Widget _header() {
    final coverHeight = ScreenUtil().setHeight(200);
    final avatarRadius = ScreenUtil().setSp(55);

    return SizedBox(
      height: coverHeight + avatarRadius,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AppImage(
            source: PROFILE_COVER,
            width: double.infinity,
            height: coverHeight,
          ),
          Positioned(
            top: coverHeight - avatarRadius,
            left: ScreenUtil().setWidth(16),
            child: Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: AppAvatar(source: PROFILE_IMAGE, radius: avatarRadius),
                ),
                Positioned(
                  bottom: 4,
                  right: 4,
                  child: CircleAvatar(
                    radius: ScreenUtil().setSp(15),
                    backgroundColor: Colors.grey[300],
                    child: Icon(
                      Icons.camera_alt,
                      size: ScreenUtil().setSp(16),
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Name, followers/following and buttons
  Widget _profileDetails() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: PROFILE_FULL_NAME,
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: ScreenUtil().setHeight(4)),
          Wrap(
            children: [
              CustomText(
                text: '$PROFILE_FOLLOWERS',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              CustomText(
                text: ' followers  •  ',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.grey,
              ),
              CustomText(
                text: '$PROFILE_FOLLOWING',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              CustomText(
                text: ' following',
                fontSize: ScreenUtil().setSp(13),
                color: Colors.grey,
              ),
            ],
          ),
          SizedBox(height: ScreenUtil().setHeight(10)),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  buttonName: _isFollowing ? 'Following' : 'Follow',
                  icon: _isFollowing ? Icons.check : Icons.person_add,
                  fontColor: Colors.white,
                  backgroundColor: FB_PRIMARY,
                  onPressed: () => setState(() => _isFollowing = !_isFollowing),
                ),
              ),
              SizedBox(width: ScreenUtil().setWidth(8)),
              Expanded(
                child: CustomButton(
                  buttonType: 'outlined',
                  buttonName: 'Message',
                  icon: Icons.message,
                  outlineColor: Colors.grey,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Enhancement 3: reuse PostCard for wall posts
  Widget _posts() {
    return Container(
      color: const Color(0xFFF0F2F5),
      child: const Column(
        children: [
          PostCard(
            userName: PROFILE_FULL_NAME,
            postContent: 'Kamusta! First post on my profile.',
            numOfLikes: 100,
            date: 'December 22',
            profileImageUrl: PROFILE_IMAGE,
          ),
          PostCard(
            userName: PROFILE_FULL_NAME,
            postContent: 'Exploring Flutter network images and custom widgets!',
            numOfLikes: 100,
            date: 'December 15',
            imageUrl: 'https://picsum.photos/id/237/400/500',
            profileImageUrl: PROFILE_IMAGE,
          ),
          PostCard(
            userName: PROFILE_FULL_NAME,
            postContent: 'Testing local asset image in PostCard.',
            numOfLikes: 100,
            date: 'December 2',
            imageUrl: 'assets/images/atan.jpg',
            profileImageUrl: PROFILE_IMAGE,
          ),
        ],
      ),
    );
  }

  // Enhancement 4: About tab
  Widget _about() {
    return Column(
      children: [
        SizedBox(height: ScreenUtil().setHeight(8)),
        const CustomInformation(
          name: 'Studies at',
          post: 'National University Philippines',
          description: 'BS Information Technology',
          imageUrl: 'https://picsum.photos/id/1062/200/200',
        ),
        const CustomInformation(
          name: 'Class',
          post: 'INF243 – Mobile Programming',
          description: 'AY 2026–2027',
          icon: Icon(Icons.school, color: FB_PRIMARY, size: 36),
        ),
        const CustomInformation(
          name: 'Lives in',
          post: 'Philippines',
          icon: Icon(Icons.home, color: FB_PRIMARY, size: 36),
        ),
        CustomInformation(
          name: 'Interests',
          post: 'Flutter, UI design, coding',
          icon: Icon(
            Icons.favorite,
            color: Colors.red,
            size: ScreenUtil().setSp(35),
          ),
        ),
      ],
    );
  }

  // Enhancement 5: Photos tab using GridView.count
  Widget _photos() {
    const photos = [
      'https://picsum.photos/id/237/400/400',
      'https://picsum.photos/id/1025/400/400',
      'assets/images/atan.jpg',
      'https://picsum.photos/id/1074/400/400',
      'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
      'assets/images/atan_icon.jpg',
      'https://picsum.photos/id/1062/400/400',
      'https://picsum.photos/id/1015/400/400',
      'https://picsum.photos/id/1084/400/400',
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(12),
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
      crossAxisCount: 3,
      children: [
        for (final photo in photos)
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: AppImage(source: photo),
          ),
      ],
    );
  }
}
