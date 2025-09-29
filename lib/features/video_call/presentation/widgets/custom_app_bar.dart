
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/text_styles.dart';
import '../../controller/video_call_controller.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({Key? key, required this.agoraController})
      : super(key: key);
  final AgoraController agoraController;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Obx(
        () {
          final duration = agoraController.meetingDurationTxt.value;
          return Text(
            'Meeting Duration : ${duration}',
            style: AppTextStyles.regular.copyWith(color: Colors.black),
          );
        },
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
