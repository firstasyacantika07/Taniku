import 'package:flutter/material.dart';
import 'models/discussion_model.dart';

class PostDetailPage extends StatefulWidget {
  final DiscussionPost post;
  const PostDetailPage({super.key, required this.post});

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  final _replyController = TextEditingController();
  final List<Reply> _replies = [];

  void _submitReply() {
    if (_replyController.text.trim().isNotEmpty) {
      setState(() {
        _replies.add(Reply(user: 'Anda', content: _replyController.text, date: DateTime.now(), isAuthor: true));
        _replyController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Diskusi'), backgroundColor: const Color(0xFF385E38), foregroundColor: Colors.white),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(widget.post.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text(widget.post.content, style: const TextStyle(fontSize: 16, height: 1.5)),
                const Divider(height: 40),
                const Text('Balasan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 15),
                ..._replies.map((r) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.user, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      const SizedBox(height: 5),
                      Text(r.content),
                    ],
                  ),
                )),
              ],
            ),
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)]),
      child: Row(
        children: [
          Expanded(child: TextField(controller: _replyController, decoration: const InputDecoration(hintText: 'Balas diskusi...', border: InputBorder.none))),
          IconButton(onPressed: _submitReply, icon: const Icon(Icons.send, color: Color(0xFF385E38)))
        ],
      ),
    );
  }
}