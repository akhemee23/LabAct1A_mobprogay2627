# cain_mobprogay2627

## Lab Activity 2: Discussion

I managed the posts with a reusable feed-card widget and kept the ten sample posts together in the news feed. Notifications are handled in the home screen's local state, so liking a post updates its count and adds a notification, while sending a friend request adds a corresponding entry. Selecting a like notification returns to the feed and scrolls to the post.

The main challenges were connecting actions across screens, finding the correct post from a notification, and making sure each post and profile displayed the right image. I addressed these by passing callbacks between screens, associating notifications with their post content, using unique image assets for the profiles and posts, and testing the like and friend-request flows.

The notifications and friend requests are stored locally for this activity; they are not connected to a backend.
