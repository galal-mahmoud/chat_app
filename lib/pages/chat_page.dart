import 'package:chat_app/constants.dart';
import 'package:chat_app/models/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../widgets/chat_page_appBar.dart';
import '../widgets/chat_text_field.dart';
import '../widgets/custom_chat_bubble.dart';

class ChatPage extends StatelessWidget {
  ChatPage({super.key});

  static final String id = 'ChatPage';
  CollectionReference messages = FirebaseFirestore.instance.collection(
    kMessagesCollection,
  );

  final ScrollController _controller = ScrollController();

  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var email = ModalRoute.of(context)!.settings.arguments;
    return StreamBuilder<QuerySnapshot>(
      stream: messages.orderBy(kCreatedAt, descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          List<MessageModel> messagesList = [];
          for (int i = 0; i < snapshot.data!.docs.length; i++) {
            messagesList.add(MessageModel.fromJson(snapshot.data!.docs[i]));
          }
          return Scaffold(
            appBar: AppBar(
              backgroundColor: kPrimaryColor,
              automaticallyImplyLeading: false,
              title: ChatPageAppBar(),
            ),
            body: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    reverse: true,
                    controller: _controller,
                    shrinkWrap: false,
                    itemCount: messagesList.length,
                    itemBuilder: (context, index) {
                      return messagesList[index].id == email
                          ? CustomChatBubble(
                              alignment: Alignment.centerLeft,
                              radiusRight: 24,
                              color: kPrimaryColor,
                              messageModel: messagesList[index],
                            )
                          : CustomChatBubble(
                              alignment: Alignment.centerRight,
                              radiusLeft: 24,
                              color: Color(0xff51D25F),
                              messageModel: messagesList[index],
                            );
                    },
                  ),
                ),
                ChatTextField(
                  controller: controller,
                  onSubmitted: (String data) {
                    messages.add({
                      kMessage: data,
                      kCreatedAt: DateTime.now(),
                      'id': email,
                    });
                    controller.clear();
                    _controller.animateTo(
                      0,
                      duration: Duration(seconds: 1),
                      curve: Curves.linear,
                    );
                  },
                ),
              ],
            ),
          );
        } else {
          return Text('error');
        }
      },
    );
  }
}
