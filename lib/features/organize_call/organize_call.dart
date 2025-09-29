
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/utils/utils.dart';
import '../video_call/presentation/screen/video_call_page.dart';
import 'join_call.dart';

class CreateRoomPage extends StatefulWidget {
  @override
  _CreateRoomPageState createState() => _CreateRoomPageState();
}

class _CreateRoomPageState extends State<CreateRoomPage> {
  String roomId = "";
  @override
  void initState() {
    roomId = generateRandomString(8);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: AppColors.primaryColor,
      appBar: AppBar(  iconTheme: IconThemeData(color: AppColors.secondaryColor),
        backgroundColor: Colors.transparent,
        title: Text(
          "Organize Meeting",
          style: AppTextStyles.medium.copyWith(
            fontWeight: FontWeight.w700,
            color: AppColors.secondaryColor,
          ),
        ),
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          Text(
            "Hurray!, We have created an personal space for you",
            style: AppTextStyles.regular.copyWith(
              color: AppColors.secondaryColor,
            ),
          ),
          const SizedBox(height: 16),
          Image.asset(
            'assets/images/join_call.png',
            height: MediaQuery.of(context).size.width * 0.85,
          ),
          Text(
            "Room id : " + roomId,
            style: AppTextStyles.medium.copyWith(
              color: AppColors.secondaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton.icon(
                label: Icon(
                  Icons.share,
                  color: Colors.white,
                  size: 14,
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                  backgroundColor: AppColors.secondaryColor,
                ),
                onPressed: () {
                  shareToApps(roomId);
                },
                icon: Text(
                  "  Share  ",
                  style: AppTextStyles.regular,
                ),
              ),
              const SizedBox(width: 32),
              ElevatedButton.icon(
                onPressed: () async {
                  bool isPermissionGranted =
                      await handlePermissionsForCall(context);
                  if (isPermissionGranted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VideoCallScreen(
                          channelName: roomId,
                        ),
                      ),
                    );
                  } else {
                    Get.snackbar(
                      "Failed",
                      "Microphone Permission Required for Video Call.",
                      backgroundColor: Colors.white,
                      colorText:AppColors.secondaryColor,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: Duration(milliseconds: 1000),
                      animationDuration: Duration(milliseconds: 750),
                    );
                  }
                },
                label: Icon(
                  Icons.login,
                  color: Colors.white,
                  size: 18,
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                  backgroundColor: AppColors.secondaryColor,
                ),
                icon: Text(
                  "Join Room",
                  style: AppTextStyles.regular,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Container(
            width: MediaQuery.of(context).size.width,
            height: 1,
            margin: const EdgeInsets.only(left: 24, right: 24),
            decoration: BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => JoinRoomPage(),
                ),
              );
            },
            label: Icon(
              Icons.open_in_new,
              color: Colors.white,
              size: 18,
            ),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6)),
              backgroundColor: AppColors.secondaryColor,
            ),
            icon: Text(
              "Join another room",
              style: AppTextStyles.regular,
            ),
          ),
        ],
      ),
    );
  }
}
