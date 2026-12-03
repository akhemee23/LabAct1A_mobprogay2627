import 'package:material_ui/material_ui.dart';

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.action,
    required this.description,
    this.avatarPath,
    this.isFriendRequest = false,
    this.onTap,
  });

  final String name;
  final String action;
  final String description;
  final String? avatarPath;
  final bool isFriendRequest;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: avatarPath == null
                  ? null
                  : AssetImage(avatarPath!),
              child: avatarPath == null
                  ? const Icon(Icons.person, color: Colors.black54)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: ' $action'),
                      ],
                    ),
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    isFriendRequest
                        ? 'Friend request · $description'
                        : description,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
