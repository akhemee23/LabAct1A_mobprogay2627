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
