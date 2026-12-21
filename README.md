# cain_mobprogay2627

Discussion

In this activity, I built a Facebook-style mobile UI using Flutter. The app starts in main.dart, where the root widget sets up the app theme and opens the HomeScreen. The home screen holds the main layout, and the NewsfeedScreen shows a scrollable list of posts.

To keep the code clean and reusable, I split the UI into smaller widgets:

screens/home_screen.dart – a StatefulWidget that serves as the main screen of the app.
screens/newsfeed_screen.dart – displays the list of posts.
widgets/newsfeed_card.dart – a reusable card for each post (profile, name, time, caption, image, and action buttons).
widgets/custom_text.dart – a custom text widget so font size, color, and weight stay consistent.
constants.dart – stores shared values like colors and sizes in one place.

I used the flutter_screenutil package so that sizes, padding, and fonts scale properly on different screen sizes instead of using fixed pixel values.

Enhancements
Separated the UI into reusable widgets instead of putting everything in one file.
Added responsive sizing with flutter_screenutil.
Centralized colors and styles in constants.dart for easier updates.
Challenges
cain_mobprogAY2627

Mobile Programming (AY 2026–2027) — Flutter lab activities Akhemee Yujinn Cain · INF243 · National University Philippines

Lab Activity 1: Facebook UI Clone (Home & Newsfeed)
Discussion

In this activity, I built a Facebook-style mobile UI using Flutter. The app starts in main.dart, where the root widget sets up the app theme and opens the HomeScreen. The home screen holds the main layout, and the NewsfeedScreen shows a scrollable list of posts.

To keep the code clean and reusable, I split the UI into smaller widgets:

screens/home_screen.dart – a StatefulWidget that serves as the main screen of the app.
screens/newsfeed_screen.dart – displays the list of posts.
widgets/newsfeed_card.dart – a reusable card for each post (profile, name, time, caption, image, and action buttons).
widgets/custom_text.dart – a custom text widget so font size, color, and weight stay consistent.
constants.dart – stores shared values like colors and sizes in one place.

I used the flutter_screenutil package so that sizes, padding, and fonts scale properly on different screen sizes instead of using fixed pixel values.

Enhancements
Separated the UI into reusable widgets instead of putting everything in one file.
Added responsive sizing with flutter_screenutil.
Centralized colors and styles in constants.dart for easier updates.
Challenges

When I moved the project from the school PC to my laptop, it would not run because the .dart_tool folder still pointed to the school PC's package cache. I fixed it by running flutter clean and flutter pub get. I also learned that a Flutter app must be run with flutter run (or F5), not with the plain dart command, because Flutter needs dart:ui.

What I Learned
The difference between StatelessWidget and StatefulWidget.
How to break a screen into reusable widgets.
How to add and use packages from pub.dev.
How to make layouts responsive across devices.
When I moved the project from the school PC to my laptop, it would not run because the .dart_tool folder still pointed to the school PC's package cache. I fixed it by running flutter clean and flutter pub get. I also learned that a Flutter app must be run with flutter run (or F5), not with the plain dart command, because Flutter needs dart:ui.

What I Learned
The difference between StatelessWidget and StatefulWidget.
How to break a screen into reusable widgets.
How to add and use packages from pub.dev.
How to make layouts responsive across devices.

Lab Activity 3: Layout Widgets (Profile Screen)
Discussion

In this activity, I added a Profile Screen to the Facebook UI and made more of the code reusable. I added two new files, screens/profile_screen.dart and widgets/custom_button.dart. I renamed newsfeed_card.dart to post_card.dart (the NewsFeedCard class is now PostCard) and created widgets/custom_info.dart (CustomInformation) for the notification and info rows. The bottom navigation now has three tabs: Home (newsfeed), Notifications and Profile.

How I integrated the widgets into another screen:
The same PostCard widget is used in the newsfeed and again on the Posts tab of the profile (Enhancement 3). I only had to pass different values (userName, postContent, date, imageUrl, profileImageUrl), so the post layout is written only once. In the same way, CustomInformation is used both for the notification list and for the About tab (Enhancement 4), and CustomButton draws the Follow (elevated) and Message (outlined) buttons. The profile name, profile picture and follower/following counts are stored in constants.dart (Enhancements 1 and 2), so changing them in one place updates every screen. The Photos tab uses GridView.count (Enhancement 5).

Asset and network images with fallback:
I made a small AppImage widget (widgets/app_image.dart). If the value starts with http/https it uses Image.network, otherwise it uses Image.asset. If the value is empty, or the image fails to load (wrong path, no internet, broken link), it shows a grey placeholder icon instead of crashing. AppAvatar does the same for round profile pictures and falls back to a person icon. The newsfeed and notification screens include examples of asset, network, broken and empty images.

Challenges and how I addressed them:
- CircleAvatar with a NetworkImage throws an error when the image cannot load. I replaced it with ClipOval + AppImage, which has an errorBuilder fallback.
- Putting a TabBarView inside a scrolling page needs a fixed height, which cut off long content. Instead, I render the content of the selected tab directly under the TabBar (using a TabController), so the whole profile scrolls as one page. The GridView uses shrinkWrap and NeverScrollableScrollPhysics so it does not fight the outer scroll.
- Widget tests showed "RenderFlex overflowed" errors on small phones (the Like/Comment/Share row and the Follow/Message buttons) and on desktop (the contacts sidebar). I fixed them with Expanded, FittedBox(scaleDown), Wrap and text ellipsis, and I limited the profile to a max width of 700 on wide screens.
- The project uses the material_ui package instead of flutter/material, so I used the same import in every new file instead of copying the import from the code snippet.

Testing:
I added test/widget_test.dart. It opens the app on two phone sizes and on desktop, then taps through Home, Notifications, Profile, Follow, About and Photos, and checks that no layout errors happen. Run it with flutter test.
