# cain_mobprogAY2627

Mobile Programming (AY 2026–2027) — Flutter lab activities
Akhemee Yujinn Cain · INF243 · National University Philippines

## Lab Activity 2: Notifications and Friend Requests

### Discussion

In this activity, I extended the Facebook-style app from Lab Activity 1 by adding a Friends screen and a Notifications screen, and by connecting user actions across screens. The `HomeScreen` now switches between the news feed, friends, and notifications using a bottom navigation bar on mobile and a top navigation bar with sidebars on wide (desktop/web) screens.

I managed the posts with a reusable feed-card widget and kept the sample posts together in the news feed. Notifications are handled in the home screen's local state, so liking a post updates its count and adds a notification, while sending a friend request adds a corresponding entry. The Notifications tab shows a badge with the number of unread notifications, which resets once the tab is opened. Selecting a like notification returns to the feed and scrolls to the post.

The files added or changed in this activity:

- `screens/home_screen.dart` – holds the notification list and unread count in state, and passes callbacks (`onLike`, `onAddFriend`, `onOpenNotification`) down to the other screens.
- `screens/newsfeed_screen.dart` – gives each post a `GlobalKey` and uses `Scrollable.ensureVisible` to scroll to the post a notification points to.
- `screens/friends_screen.dart` – lists people you may know; tapping "Add friend" sends a request and adds a notification.
- `screens/notification.dart` – the `AppNotification` model and the `NotificationScreen` list.
- `widgets/notification.dart` – a reusable tile for a single notification.
- `widgets/newsfeed_card.dart` – updated so the like button updates the count and reports the like to the home screen.
- `test/notifications_test.dart` – widget tests for the like, friend-request, and open-notification flows.

The notifications and friend requests are stored locally for this activity; they are not connected to a backend.

### Enhancements

- Unread notification badge on the Notifications tab.
- Tapping a like notification jumps back to the feed and scrolls to the liked post.
- Responsive layout: bottom navigation on mobile, top navigation with left and right sidebars on screens 900 px and wider.
- Unique image assets for each profile and post.
- Widget tests that check the main notification flows.

### Challenges

The main challenges were connecting actions across screens, finding the correct post from a notification, and making sure each post and profile displayed the right image. I addressed these by passing callbacks between screens, associating notifications with their post content, using unique image assets for the profiles and posts, and testing the like and friend-request flows.

I also had trouble running the app. The build failed because Flutter could not delete the `build` folder, since the project is stored in OneDrive and OneDrive was locking the files while syncing. I fixed it by deleting the `build` folder (or running `flutter clean`) and running the app again. I also replaced the deprecated `package:flutter/material.dart` import with `package:material_ui/material_ui.dart` to clear the analyzer warnings.

### What I Learned

- How to lift state up to a parent widget and share it with child screens through callbacks.
- How to use `GlobalKey` and `Scrollable.ensureVisible` to scroll to a specific widget.
- How to build a responsive layout with `MediaQuery`.
- How to write widget tests with `flutter_test`.
