import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/custom_text.dart';
import 'package:gap/gap.dart';

class UserHeader extends StatelessWidget {
  const UserHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(20),
            SvgPicture.asset('assets/logo.svg',
                // ignore: deprecated_member_use
                color: AppColors.primary,
                height: 35),
            Gap(20),
            CustomText(
                text: 'Good morning, Sara',
                size: 16,
                weight: FontWeight.w500,
                color: Colors.grey.shade500),
          ],
        ),
        Spacer(),
        CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primary,
            child: Icon(CupertinoIcons.person, color: Colors.white)),
      ],
    );
  }
}
