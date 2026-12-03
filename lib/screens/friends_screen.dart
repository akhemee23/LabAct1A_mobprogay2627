import 'package:material_ui/material_ui.dart';

import 'notification.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key, required this.onAddFriend});

  final ValueChanged<AppNotification> onAddFriend;

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final Set<String> _requestedFriends = {};

  @override
  Widget build(BuildContext context) {
    const friends = [
      ('ARVY KARLSON', 'assets/images/arvy_icon.jpg'),
      ('ICpEP-NCR', null),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'People you may know',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        for (final friend in friends)
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: friend.$2 == null
                        ? null
                        : AssetImage(friend.$2!),
                    child: friend.$2 == null
                        ? const Icon(Icons.person, color: Colors.black54)
                        : null,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      friend.$1,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  FilledButton(
                    onPressed: _requestedFriends.contains(friend.$1)
                        ? null
                        : () {
                            setState(() {
                              _requestedFriends.add(friend.$1);
                            });
                            widget.onAddFriend(
                              AppNotification(
                                name: 'DARLENG ANTONIO',
                                action: 'sent a friend request to',
                                description: friend.$1,
                                avatarPath: 'assets/images/darleng_icon.jpg',
                              ),
                            );
                          },
                    child: Text(
                      _requestedFriends.contains(friend.$1)
                          ? 'Request sent'
                          : 'Add friend',
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
