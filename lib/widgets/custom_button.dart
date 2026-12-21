import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_text.dart';

/// Reusable button. [buttonType] can be 'elevated' (default),
/// 'outlined' or 'text'.
class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
    this.backgroundColor,
    this.icon,
  });

  final String buttonType;
  final String buttonName;
  final Color fontColor, outlineColor;
  final Color? backgroundColor;
  final IconData? icon;
  final VoidCallback? onPressed;

  EdgeInsets get _padding => EdgeInsets.symmetric(
    horizontal: ScreenUtil().setWidth(30),
    vertical: ScreenUtil().setHeight(10),
  );

  RoundedRectangleBorder get _shape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));

  Widget get _label => FittedBox(fit: BoxFit.scaleDown, child: _labelRow);

  Widget get _labelRow => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (icon != null) ...[
        Icon(icon, size: ScreenUtil().setSp(16), color: fontColor),
        SizedBox(width: ScreenUtil().setWidth(6)),
      ],
      CustomText(
        text: buttonName,
        fontSize: ScreenUtil().setSp(12),
        color: fontColor,
        fontWeight: FontWeight.w600,
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final type = buttonType.toLowerCase();

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: _padding,
          shape: _shape,
          side: BorderSide(color: outlineColor),
          backgroundColor: backgroundColor,
        ),
        child: _label,
      );
    } else if (type == 'text') {
      return TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(padding: _padding, shape: _shape),
        child: _label,
      );
    }

    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        padding: _padding,
        shape: _shape,
        backgroundColor: backgroundColor,
      ),
      child: _label,
    );
  }
}
