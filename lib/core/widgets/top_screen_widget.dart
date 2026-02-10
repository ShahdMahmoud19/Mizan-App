import 'package:flutter/material.dart';
import 'package:mizan_app/core/theme/app_colors.dart';
import 'package:mizan_app/core/theme/text_styles.dart';

class TopScreenWidget extends StatelessWidget {
  const TopScreenWidget({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.transparent,
            backgroundImage: AssetImage('assets/images/logo (2).png'),
          ),
          SizedBox(width: 17),
          Padding(
            padding: const EdgeInsets.only(
              left: 40.0,
              top: 12,
            ),
            child: Container(
              alignment: Alignment.topRight,
              margin: const EdgeInsets.only(top: 60, right: 75),
              padding: EdgeInsets.all(12),
              height: 90,
              decoration: BoxDecoration(
                color: AppColors.kPrimaryColor2,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Text(title, style: TextStyles.menuItemTitle),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
