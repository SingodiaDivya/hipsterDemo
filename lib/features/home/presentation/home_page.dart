
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/text_styles.dart';
import '../../organize_call/join_call.dart';
import '../../organize_call/organize_call.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 60, left: 30),
            padding: const EdgeInsets.only(right: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome",
                  style:
                      AppTextStyles.large.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                Text(
                  "Please Login to connect .....",
                  style:
                      AppTextStyles.large.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              margin: const EdgeInsets.only(top: 30),
              padding: const EdgeInsets.only(right: 24, top: 42, bottom: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreateRoomPage(),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: Image.asset(
                            "assets/images/create_room.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Organize A Meeting",
                                style: AppTextStyles.large.copyWith(
                                  color: AppColors.secondaryColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "Invite others to join ",
                                style: AppTextStyles.regular.copyWith(
                                  color: AppColors.secondaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 2,
                    margin:
                        const EdgeInsets.only(left: 24, right: 24, bottom: 32),
                    color: AppColors.secondaryColor,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => JoinRoomPage(),
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Expanded(
                          flex: 6,
                          child: Image.asset(
                            "assets/images/create_room.jpg",
                            fit: BoxFit.fill,
                          ),
                        ),
                        SizedBox(width: 10,),
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Join Room",
                                style: AppTextStyles.large
                                    .copyWith(color: AppColors.secondaryColor),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                "Join a Meeting",
                                style: AppTextStyles.regular.copyWith(
                                  color: AppColors.secondaryColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

    );
  }
}
