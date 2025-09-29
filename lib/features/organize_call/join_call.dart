
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/colors.dart';
import '../../core/constants/text_styles.dart';
import '../../core/utils/utils.dart';
import '../video_call/presentation/screen/video_call_page.dart';
import 'organize_call.dart';

class JoinRoomPage extends StatelessWidget {
  final TextEditingController roomTxtController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      appBar: AppBar(  iconTheme: IconThemeData(color: AppColors.secondaryColor),
        backgroundColor: Colors.transparent,
        title: Text(
          "Join Meeting",
          style: AppTextStyles.medium.copyWith(
            color: AppColors.secondaryColor,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.only(left: 24.0),
              child: Text(
                "Please enter Meeting Id",
                style: AppTextStyles.regular.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Image.asset(
              "assets/images/join_call.png",
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.only(left: 24, right: 24),
              child: TextFormField(cursorColor: AppColors.secondaryColor,
                controller: roomTxtController,
                decoration: InputDecoration(
                  hintText: "Room Id :",
                  hintStyle:  AppTextStyles.regular.copyWith(
                color: AppColors.secondaryColor,
                  fontWeight: FontWeight.w600,
                ),
                  focusedBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.secondaryColor, width: 2),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide:
                        BorderSide(color: AppColors.secondaryColor,width: 2),
                  ),
                ),
                style: AppTextStyles.regular.copyWith(
                  color: AppColors.secondaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton.icon(
                onPressed: () async {
                  if (roomTxtController.text.isNotEmpty) {
                    bool isPermissionGranted =
                        await handlePermissionsForCall(context);
                    if (isPermissionGranted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => VideoCallScreen(
                            channelName: roomTxtController.text,
                          ),
                        ),
                      );
                    } else {
                      Get.snackbar(
                        "Failed",
                        "Microphone Permission Required for Video Call.",
                        backgroundColor: Colors.white,
                        colorText: AppColors.secondaryColor,
                        snackPosition: SnackPosition.BOTTOM,
                        duration: Duration(milliseconds: 1000),
                        animationDuration: Duration(milliseconds: 750),
                      );
                    }
                  } else {
                    Get.snackbar(
                      "Failed",
                      "Enter Meeting Id to Join.",
                      backgroundColor: Colors.white,
                      colorText: AppColors.secondaryColor,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: Duration(milliseconds: 1000),
                      animationDuration: Duration(milliseconds: 750),
                    );
                  }
                },
                label: Icon(
                  Icons.login_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  backgroundColor:AppColors.secondaryColor,
                ),
                icon: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    "Join Meeting",
                    style: AppTextStyles.regular,
                  ),
                ),
              ),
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
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.only(left: 24.0),
              child: Text(
                "Dont have meeting  id ? \nCreate your own ",
                style: AppTextStyles.regular.copyWith(
                  color: AppColors.secondaryColor,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Align(
              alignment: Alignment.center,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CreateRoomPage(),
                    ),
                  );
                },
                label: Icon(
                  Icons.create_new_folder,
                  color: Colors.white,
                  size: 18,
                ),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6)),
                  backgroundColor: AppColors.secondaryColor,
                ),
                icon: Text(
                  "Setup A Personal Space",
                  style: AppTextStyles.regular,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
