// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../Provider/message_provider.dart';
// import '../../Widgets/message_bubble.dart';
//
// class ChatScreen extends StatefulWidget {
//   const ChatScreen({super.key});
//
//   @override
//   State<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends State<ChatScreen> {
//   final TextEditingController _controller = TextEditingController();
//
//   @override
//   void initState() {
//     super.initState();
//     // Load messages from API
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<ChatProvider>(context, listen: false).fetchMessages();
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("API Chat")),
//       body: Column(
//         children: [
//           Expanded(
//             child: Consumer<ChatProvider>(
//               builder: (context, chatVM, child) {
//                 return ListView.builder(
//                   reverse: true,
//                   itemCount: chatVM.messages.length,
//                   itemBuilder: (context, index) {
//                     final message = chatVM.messages[chatVM.messages.length - 1 - index];
//                     return MessageBubble(message: message);
//                   },
//                 );
//               },
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: InputDecoration(
//                       hintText: "Type a message...",
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 ),
//                 SizedBox(width: 8),
//                 IconButton(
//                   icon: Icon(Icons.send),
//                   onPressed: () {
//                     Provider.of<ChatProvider>(context, listen: false)
//                         .sendMessage(_controller.text);
//                     _controller.clear();
//                   },
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
