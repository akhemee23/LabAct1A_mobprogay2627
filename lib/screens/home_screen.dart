import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'friends_screen.dart';
import 'notification.dart';
import 'newsfeed_screen.dart';
import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _unreadNotifications = 0;
  String? _pendingPostContent;
  final PageController _pageController = PageController();
  final List<AppNotification> _notifications = List.of(initialNotifications);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        toolbarHeight: isDesktop ? 56 : kToolbarHeight,
        elevation: 2,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        scrolledUnderElevation: 0,
        titleSpacing: isDesktop ? 16 : 8,
        title: isDesktop || _selectedIndex != 3
            ? CustomFont(
                text: 'facebook',
                fontSize: isDesktop ? 34 : 28,
                color: FB_PRIMARY,
                fontFamily: 'Klavika',
                fontWeight: FontWeight.bold,
              )
            : const Text('Notifications'),
        actions: isDesktop
            ? [
                const SizedBox(width: 240, child: _FacebookSearch()),
                const SizedBox(width: 24),
                _TopNavigationButton(
                  icon: Icons.home,
                  selected: _selectedIndex == 0,
                  onPressed: () => _onTappedBar(0),
                ),
                _TopNavigationButton(
                  icon: Icons.people_outline,
                  selected: _selectedIndex == 1,
                  onPressed: () => _onTappedBar(1),
                ),
                _TopNavigationButton(
                  icon: Icons.ondemand_video,
                  selected: _selectedIndex == 2,
                  onPressed: () => _onTappedBar(2),
                ),
                const _TopNavigationButton(icon: Icons.storefront_outlined),
                const _TopNavigationButton(icon: Icons.groups_outlined),
                const SizedBox(width: 16),
                const _CircleAction(icon: Icons.apps),
                const SizedBox(width: 8),
                const _CircleAction(icon: Icons.message),
                const SizedBox(width: 8),
                _CircleAction(
                  icon: Icons.notifications,
                  onPressed: () => _onTappedBar(3),
                  badgeCount: _unreadNotifications,
                ),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/darleng_icon.jpg'),
                ),
                const SizedBox(width: 16),
              ]
            : [
                IconButton(onPressed: () {}, icon: const Icon(Icons.add)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.message)),
              ],
      ),
      body: isDesktop
          ? _selectedIndex == 3
                ? NotificationScreen(
                    notifications: _notifications,
                    onOpenNotification: _openNotification,
                  )
                : _selectedIndex == 1
                ? FriendsScreen(onAddFriend: _addNotification)
                : _DesktopFacebookLayout(
                    onLike: _onLike,
                    targetPostContent: _pendingPostContent,
                    onTargetPostHandled: _clearTargetPost,
                  )
          : SafeArea(
              child: PageView(
                controller: _pageController,
                children: <Widget>[
                  NewsFeedScreen(
                    onLike: _onLike,
                    targetPostContent: _pendingPostContent,
                    onTargetPostHandled: _clearTargetPost,
                  ),
                  FriendsScreen(onAddFriend: _addNotification),
                  const Center(child: Text('Videos')),
                  NotificationScreen(
                    notifications: _notifications,
                    onOpenNotification: _openNotification,
                  ),
                  const Center(child: Text('Menu')),
                ],
                onPageChanged: (page) {
                  setState(() {
                    _selectedIndex = page;
                    if (page == 3) _unreadNotifications = 0;
                  });
                },
              ),
            ),
      bottomNavigationBar: isDesktop
          ? null
          : BottomNavigationBar(
              iconSize: 24,
              type: BottomNavigationBarType.fixed,
              showSelectedLabels: false,
              showUnselectedLabels: false,
              onTap: _onTappedBar,
              items: [
                const BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.people_outline),
                  label: 'Friends',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.ondemand_video_outlined),
                  label: 'Videos',
                ),
                BottomNavigationBarItem(
                  icon: _NotificationBadge(
                    count: _unreadNotifications,
                    child: const Icon(Icons.notifications),
                  ),
                  label: 'Notifications',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.menu),
                  label: 'Menu',
                ),
              ],
              selectedItemColor: FB_PRIMARY,
              currentIndex: _selectedIndex,
            ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
      if (value == 3) _unreadNotifications = 0;
    });
    if (MediaQuery.sizeOf(context).width < 900) {
      _pageController.jumpToPage(value);
    }
  }

  void _addNotification(AppNotification notification) {
    setState(() {
      _notifications.insert(0, notification);
      _unreadNotifications++;
    });
  }

  void _onLike(String postContent) {
    _addNotification(
      AppNotification(
        name: 'ARVY KARLSON',
        action: 'liked your post',
        description: postContent,
        avatarPath: 'assets/images/arvy_icon.jpg',
        postContent: postContent,
      ),
    );
  }

  void _openNotification(AppNotification notification) {
    if (notification.isFriendRequest) {
      _onTappedBar(1);
      return;
    }

    setState(() {
      _selectedIndex = 0;
      _unreadNotifications = 0;
      _pendingPostContent = notification.postContent;
    });
    if (MediaQuery.sizeOf(context).width < 900) {
      _pageController.jumpToPage(0);
    }
  }

  void _clearTargetPost() {
    if (_pendingPostContent == null) return;
    setState(() {
      _pendingPostContent = null;
    });
  }
}

class _DesktopFacebookLayout extends StatelessWidget {
  const _DesktopFacebookLayout({
    required this.onLike,
    required this.targetPostContent,
    required this.onTargetPostHandled,
  });

  final ValueChanged<String> onLike;
  final String? targetPostContent;
  final VoidCallback onTargetPostHandled;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showRightSidebar = constraints.maxWidth >= 1180;
        final showLeftSidebar = constraints.maxWidth >= 980;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showLeftSidebar)
              const SizedBox(width: 280, child: _LeftSidebar()),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: _DesktopFeed(
                    onLike: onLike,
                    targetPostContent: targetPostContent,
                    onTargetPostHandled: onTargetPostHandled,
                  ),
                ),
              ),
            ),
            if (showRightSidebar)
              const SizedBox(width: 280, child: _RightSidebar()),
          ],
        );
      },
    );
  }
}

class _DesktopFeed extends StatelessWidget {
  const _DesktopFeed({
    required this.onLike,
    required this.targetPostContent,
    required this.onTargetPostHandled,
  });

  final ValueChanged<String> onLike;
  final String? targetPostContent;
  final VoidCallback onTargetPostHandled;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        const _CreatePostCard(),
        const SizedBox(height: 16),
        NewsFeedScreen(
          onLike: onLike,
          targetPostContent: targetPostContent,
          onTargetPostHandled: onTargetPostHandled,
        ),
      ],
    );
  }
}

class _CreatePostCard extends StatelessWidget {
  const _CreatePostCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage('assets/images/darleng_icon.jpg'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  height: 40,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F2F5),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Text(
                    "What's on your mind?",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _PostAction(
                icon: Icons.videocam,
                color: Colors.red,
                label: 'Live video',
              ),
              _PostAction(
                icon: Icons.photo_library,
                color: Colors.green,
                label: 'Photo/video',
              ),
              _PostAction(
                icon: Icons.sentiment_satisfied,
                color: Colors.amber,
                label: 'Feeling/activity',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PostAction extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;

  const _PostAction({
    required this.icon,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

class _FacebookSearch extends StatelessWidget {
  const _FacebookSearch();

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF0F2F5),
        hintText: 'Search Facebook',
        prefixIcon: const Icon(Icons.search),
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }
}

class _TopNavigationButton extends StatelessWidget {
  final IconData icon;
  final bool selected;
  final VoidCallback? onPressed;

  const _TopNavigationButton({
    required this.icon,
    this.selected = false,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: SizedBox(
        width: 90,
        height: 56,
        child: Column(
          children: [
            Expanded(
              child: Icon(
                icon,
                color: selected ? FB_PRIMARY : Colors.grey.shade700,
              ),
            ),
            if (selected) Container(height: 3, color: FB_PRIMARY),
          ],
        ),
      ),
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final int badgeCount;

  const _CircleAction({
    required this.icon,
    this.onPressed,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: const Color(0xFFF0F2F5),
      foregroundColor: Colors.black,
      child: IconButton(
        onPressed: onPressed,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(width: 36, height: 36),
        icon: _NotificationBadge(
          count: badgeCount,
          child: Icon(icon, size: 20),
        ),
      ),
    );
  }
}

class _NotificationBadge extends StatelessWidget {
  const _NotificationBadge({required this.count, required this.child});

  final int count;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        if (count > 0)
          Positioned(
            top: -7,
            right: -9,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: const BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
              child: Text(
                count > 99 ? '99+' : '$count',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _LeftSidebar extends StatelessWidget {
  const _LeftSidebar();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: const [
        _SidebarItem(
          icon: Icons.person,
          label: 'DARLENG ANTONIO',
          asset: 'assets/images/darleng_icon.jpg',
        ),
        _SidebarItem(icon: Icons.people, label: 'Friends'),
        _SidebarItem(icon: Icons.groups, label: 'Groups'),
        _SidebarItem(icon: Icons.storefront, label: 'Marketplace'),
        _SidebarItem(icon: Icons.ondemand_video, label: 'Video'),
        _SidebarItem(icon: Icons.history, label: 'Memories'),
        _SidebarItem(icon: Icons.bookmark, label: 'Saved'),
      ],
    );
  }
}

class _RightSidebar extends StatelessWidget {
  const _RightSidebar();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Contacts',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 12),
        for (final contact in const [
          ('ARVY KARLSON', 'assets/images/arvy_icon.jpg'),
          ('DARLENG ANTONIO', 'assets/images/darleng_icon.jpg'),
          ('ICpEP-NCR', null),
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: contact.$2 == null
                      ? null
                      : AssetImage(contact.$2!),
                  child: contact.$2 == null
                      ? const Icon(Icons.person, color: Colors.black54)
                      : null,
                ),
                const SizedBox(width: 10),
                Text(contact.$1),
              ],
            ),
          ),
      ],
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? asset;

  const _SidebarItem({required this.icon, required this.label, this.asset});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          asset == null
              ? Icon(icon, color: FB_PRIMARY)
              : CircleAvatar(radius: 18, backgroundImage: AssetImage(asset!)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
