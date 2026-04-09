import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Provider/Chat Provider/chat_provider.dart';
import '../../untils/Recevier Bubble/recevier_bubble.dart';
import '../../untils/Sender Bubble/sender_bubble.dart';


class ChatScreen extends StatefulWidget {
  final String myId;
  final String otherId;

  const ChatScreen({
    super.key,
    required this.myId,
    required this.otherId,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    final vm = context.read<ChatViewModel>();
    vm.loadMessages(widget.myId, widget.otherId);
    vm.listenMessages(widget.myId);
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ChatViewModel>();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Realtime Chat"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: vm.messages.length,
              itemBuilder: (_, index) {
                final msg = vm.messages[index];

                return msg.senderId == widget.myId
                    ? SenderBubble(text: msg.text, time: msg.time)
                    : ReceiverBubble(text: msg.text, time: msg.time);
              },
            ),
          ),
          TextField(
            controller: controller,
            onTap: () {
              vm.sendMessage(
                widget.myId,
                widget.otherId,
                controller.text,
              );
              controller.clear();
            },
          )
        ],
      ),
    );
  }
}