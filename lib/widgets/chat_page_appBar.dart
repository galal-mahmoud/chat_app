import 'package:flutter/material.dart';

import '../generated/assets.dart';

class ChatPageAppBar extends StatelessWidget {
  const ChatPageAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(Assets.imagesScholar, height: 60,),
        const Text(
          'Chat',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
          ),
        ),
      ],
    );
  }
}
