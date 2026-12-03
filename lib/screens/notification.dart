import 'package:material_ui/material_ui.dart';

import '../widgets/notification.dart' as notif;

class AppNotification {
  const AppNotification({
    required this.name,
    required this.action,
    required this.description,
    this.avatarPath,
    this.isFriendRequest = false,
    this.postContent,
  });

  final String name;
  final String action;
  final String description;
  final String? avatarPath;
  final bool isFriendRequest;
  final String? postContent;
}

const initialNotifications = <AppNotification>[
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'liked your post',
    description: 'Kamusta BAY!',
    avatarPath: 'assets/images/arvy_icon.jpg',
    postContent: 'Kamusta BAY!',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'sent you a friend request',
    description: 'You may know each other.',
    avatarPath: 'assets/images/arvy_icon.jpg',
    isFriendRequest: true,
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'commented on your post',
    description: 'That looks great!',
    avatarPath: 'assets/images/arvy_icon.jpg',
  ),
  AppNotification(
    name: 'ICpEP-NCR',
    action: 'shared a post',
    description: 'Kicking off the holiday season.',
  ),
  AppNotification(
    name: 'DARLENG ANTONIO',
    action: 'mentioned you',
    description: 'Thanks for joining us!',
    avatarPath: 'assets/images/darleng_icon.jpg',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'liked your photo',
    description: 'A great memory from December.',
    avatarPath: 'assets/images/arvy_icon.jpg',
    postContent: 'A great day to learn something new!',
  ),
  AppNotification(
    name: 'ICpEP-NCR',
    action: 'posted an update',
    description: 'See what is happening this week.',
  ),
  AppNotification(
    name: 'DARLENG ANTONIO',
    action: 'commented on your post',
    description: 'Have a wonderful day!',
    avatarPath: 'assets/images/darleng_icon.jpg',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'shared a post',
    description: 'Keep learning and keep growing.',
    avatarPath: 'assets/images/arvy_icon.jpg',
  ),
  AppNotification(
    name: 'ICpEP-NCR',
    action: 'mentioned you',
    description: 'You are invited to the next event.',
  ),
  AppNotification(
    name: 'DARLENG ANTONIO',
    action: 'liked your photo',
    description: 'Wonderful work!',
    avatarPath: 'assets/images/darleng_icon.jpg',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'commented on your post',
    description: 'This made my day.',
    avatarPath: 'assets/images/arvy_icon.jpg',
  ),
  AppNotification(
    name: 'ICpEP-NCR',
    action: 'posted a new photo',
    description: 'Check out the latest activity.',
  ),
  AppNotification(
    name: 'DARLENG ANTONIO',
    action: 'shared a post',
    description: 'A little inspiration for your week.',
    avatarPath: 'assets/images/darleng_icon.jpg',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'mentioned you',
    description: 'We should do this again soon.',
    avatarPath: 'assets/images/arvy_icon.jpg',
  ),
  AppNotification(
    name: 'ICpEP-NCR',
    action: 'liked your post',
    description: 'Kicking off the holiday season.',
    postContent: 'Kicking off the holiday season with ICpEP-NCR!',
  ),
  AppNotification(
    name: 'DARLENG ANTONIO',
    action: 'commented on your photo',
    description: 'Looking good!',
    avatarPath: 'assets/images/darleng_icon.jpg',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'posted an update',
    description: 'Enjoying the little moments.',
    avatarPath: 'assets/images/arvy_icon.jpg',
  ),
  AppNotification(
    name: 'ICpEP-NCR',
    action: 'shared a post',
    description: 'Join us for our upcoming activities.',
  ),
  AppNotification(
    name: 'ARVY KARLSON',
    action: 'liked your post',
    description: 'Keep going, you are doing great.',
    avatarPath: 'assets/images/arvy_icon.jpg',
    postContent: 'Keep going. Progress is progress, no matter how small.',
  ),
];

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({
    super.key,
    required this.notifications,
    required this.onOpenNotification,
  });

  final List<AppNotification> notifications;
  final ValueChanged<AppNotification> onOpenNotification;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return notif.Notification(
            name: notification.name,
            action: notification.action,
            description: notification.description,
            avatarPath: notification.avatarPath,
            isFriendRequest: notification.isFriendRequest,
            onTap: () => onOpenNotification(notification),
          );
        },
      ),
    );
  }
}
