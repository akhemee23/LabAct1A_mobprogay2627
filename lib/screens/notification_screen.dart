import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListView(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              ScreenUtil().setWidth(16),
              ScreenUtil().setHeight(12),
              ScreenUtil().setWidth(16),
              ScreenUtil().setHeight(4),
            ),
            child: CustomText(
              text: 'Notifications',
              fontSize: ScreenUtil().setSp(22),
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          // Asset image
          const CustomInformation(
            name: 'DARLENG ANTONIO',
            post: 'reacted to your post.',
            description: '2 hours ago',
            imageUrl: 'assets/images/atan_icon.jpg',
          ),
          // Network image
          const CustomInformation(
            name: 'Flutter Dev',
            post: 'shared a new photo.',
            description: '5 hours ago',
            imageUrl: 'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
          ),
          // Broken URL -> fallback placeholder
          const CustomInformation(
            name: 'ARVY KARLSON',
            post: 'tagged you in a photo.',
            description: 'Yesterday',
            imageUrl: 'https://invalid.example/not-found.jpg',
          ),
          // Empty value -> fallback placeholder
          const CustomInformation(
            name: 'ICpEP-NCR',
            post: 'invited you to an event.',
            description: '3 days ago',
          ),
          CustomInformation(
            name: 'Facebook',
            post: 'You have new friend suggestions.',
            description: '1 week ago',
            icon: CircleAvatar(
              backgroundColor: FB_PRIMARY,
              child: Icon(Icons.people, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
