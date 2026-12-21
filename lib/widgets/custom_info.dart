import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'app_image.dart';
import 'custom_text.dart';

/// Reusable info row (used for notifications and the About tab).
///
/// Shows [icon] if given, otherwise [imageUrl] (asset path or URL).
/// An empty or broken [imageUrl] falls back to a placeholder.
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    this.description = '',
    this.imageUrl = '',
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    final leadingSize = ScreenUtil().setSp(48);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
        vertical: ScreenUtil().setHeight(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: leadingSize,
            height: leadingSize,
            child:
                icon ??
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: AppImage(
                    source: imageUrl,
                    width: leadingSize,
                    height: leadingSize,
                  ),
                ),
          ),
          SizedBox(width: ScreenUtil().setWidth(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.grey[700]!,
                ),
                CustomText(
                  text: post,
                  fontSize: ScreenUtil().setSp(15),
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                if (description.isNotEmpty)
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
