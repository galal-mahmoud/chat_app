import 'package:chat_app/models/message_model.dart';
import 'package:flutter/material.dart';

class CustomChatBubble extends StatelessWidget {
  const CustomChatBubble({
    super.key,
    required this.alignment,
    this.radiusRight,
    this.radiusLeft,
    required this.color,
    required this.messageModel,
  });

  final Alignment alignment;
  final double? radiusRight, radiusLeft;
  final Color color;
  final MessageModel messageModel;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        margin: EdgeInsets.only(top: 8, right: 8, left: 8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(radiusRight ?? 0),
            topRight: Radius.circular(24),
            topLeft: Radius.circular(24),
            bottomLeft: Radius.circular(radiusLeft ?? 0),
          ),
        ),
        child: Text(
            messageModel.message,
            style: TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
