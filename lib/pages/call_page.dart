import 'dart:math';

import 'package:flutter/material.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

import '../constants.dart';

class CallPage extends StatelessWidget {
  const CallPage({super.key, required this.callID, });
  final String callID;

  @override
  Widget build(BuildContext context) {
    String userName = 'user_${Random().nextInt(100)}';
    String userId = 'user_${Random().nextInt(100)}';

    return ZegoUIKitPrebuiltCall(
      appID: Constants.appId,
      appSign: Constants.appSign,
      userID: userId,
      userName: userName,
      callID: callID, // Call session ID, this could include both users' IDs
      config: ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall(),
    );
  }
}


class RecieveCall extends StatelessWidget {
  const RecieveCall({super.key, });


  @override
  Widget build(BuildContext context) {
    String userName = 'user_${Random().nextInt(100)}';

    return const ZegoAcceptInvitationButton(
    inviterID: "abcdef",

    );
  }
}