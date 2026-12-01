import 'package:flutter/material.dart';
​void main() => runApp(const KamiChatApp());
​class KamiChatApp extends StatelessWidget {
const KamiChatApp({super.key});
​@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
theme: ThemeData.dark(),
home: const ChatRoomScreen(),
);
}
}
​class ChatRoomScreen extends StatefulWidget {
const ChatRoomScreen({super.key});
​@override
State<ChatRoomScreen> createState() => _ChatRoomScreenState();
}
​class _ChatRoomScreenState extends State<ChatRoomScreen> {
final TextEditingController _controller = TextEditingController();
final List<String> _messages = [
"Kami Voice Chat میں خوش آمدید!",
"یہاں آپ پیغامات بھیج سکتے ہیں۔"
];
​void _sendMessage() {
if (_controller.text.trim().isEmpty) return;
setState(() {
_messages.add(_controller.text.trim());
_controller.clear();
});
}
​@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("Kami Voice & Chat Room")),
body: Column(
children: [
Expanded(
child: ListView.builder(
padding: const EdgeInsets.all(12),
itemCount: _messages.length,
itemBuilder: (context, index) => Card(
child: Padding(
padding: const EdgeInsets.all(10),
child: Text(_messages[index]),
),
),
),
),
Padding(
padding: const EdgeInsets.all(8.0),
child: Row(
children: [
Expanded(
child: TextField(
controller: _controller,
decoration: const InputDecoration(
hintText: "پیغام لکھیں...",
border: OutlineInputBorder(),
),
),
),
IconButton(
icon: const Icon(Icons.send, color: Colors.blueAccent),
onPressed: _sendMessage,
),
],
),
),
],
),
);
}
}