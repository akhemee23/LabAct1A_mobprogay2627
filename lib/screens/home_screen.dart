import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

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
        title: CustomFont(
          text: 'facebook',
          fontSize: isDesktop ? 34 : 28,
          color: FB_PRIMARY,
          fontFamily: 'Klavika',
          fontWeight: FontWeight.bold,
        ),
        actions: isDesktop
            ? [
                const SizedBox(width: 240, child: _FacebookSearch()),
                const SizedBox(width: 24),
                const _TopNavigationButton(icon: Icons.home, selected: true),
                const _TopNavigationButton(icon: Icons.people_outline),
                const _TopNavigationButton(icon: Icons.ondemand_video),
                const _TopNavigationButton(icon: Icons.storefront_outlined),
                const _TopNavigationButton(icon: Icons.groups_outlined),
                const SizedBox(width: 16),
                const _CircleAction(icon: Icons.apps),
                const SizedBox(width: 8),
                const _CircleAction(icon: Icons.message),
                const SizedBox(width: 8),
                const _CircleAction(icon: Icons.notifications),
                const SizedBox(width: 8),
                const CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/images/atan_icon.jpg'),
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
          ? const _DesktopFacebookLayout()
          : SafeArea(
              child: PageView(
                controller: _pageController,
                children: const <Widget>[
                  NewsFeedScreen(),
                  Center(child: Text('Friends')),
                  Center(child: Text('Videos')),
                  Center(child: Text('Notifications')),
                  Center(child: Text('Menu')),
                ],
                onPageChanged: (page) {
                  setState(() {
                    _selectedIndex = page;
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
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                BottomNavigationBarItem(
                  icon: Icon(Icons.people_outline),
                  label: 'Friends',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.ondemand_video_outlined),
                  label: 'Videos',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.notifications),
                  label: 'Notifications',
                ),
                BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
              ],
              selectedItemColor: FB_PRIMARY,
              currentIndex: _selectedIndex,
            ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}

class _DesktopFacebookLayout extends StatelessWidget {
  const _DesktopFacebookLayout();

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
                  child: const _DesktopFeed(),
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
  const _DesktopFeed();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: const [
        _CreatePostCard(),
        SizedBox(height: 16),
        NewsFeedScreen(),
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
                backgroundImage: AssetImage('assets/images/atan_icon.jpg'),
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

  const _TopNavigationButton({required this.icon, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
    );
  }
}

class _CircleAction extends StatelessWidget {
  final IconData icon;

  const _CircleAction({required this.icon});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: const Color(0xFFF0F2F5),
      foregroundColor: Colors.black,
      child: Icon(icon, size: 20),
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
          asset: 'assets/images/atan_icon.jpg',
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
        for (final name in const [
          'ARVY KARLSON',
          'DARLENG ANTONIO',
          'ICpEP-NCR',
        ])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 17,
                  backgroundImage: AssetImage('assets/images/atan_icon.jpg'),
                ),
                const SizedBox(width: 10),
                Text(name),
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
