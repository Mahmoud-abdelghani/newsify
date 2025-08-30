import 'package:flutter/material.dart';
import 'package:newsify2/screen_size.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.txt,
    required this.onTap,
    required this.isSelected,
  });
  final String txt;
  final VoidCallback onTap;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return InkWell(
      onTap: onTap,

      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenSize.width * 0.05,
          vertical: ScreenSize.hight * 0.008,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Color(0xff1948f0) : Theme.of(context).cardColor,
          ),
          borderRadius: BorderRadius.circular(ScreenSize.hight * 0.025),
          color: isSelected ? Color(0xff1948f0) : Theme.of(context).focusColor,
        ),
        height: ScreenSize.hight * 0.03,

        child: Text(
          txt,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(fontSize: ScreenSize.hight * 0.02),
        ),
      ),
    );
  }
}
