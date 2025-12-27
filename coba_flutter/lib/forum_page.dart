import 'package:flutter/material.dart';
import 'models/discussion_model.dart';
import 'create_post_page.dart';
import 'post_detail_page.dart';

class ForumPage extends StatefulWidget {
  const ForumPage({super.key});

  @override
  State<ForumPage> createState() => _ForumPageState();
}

class _ForumPageState extends State<ForumPage> {
  String _selectedCategory = 'Semua Diskusi';
  final Color _primaryColor = const Color(0xFF385E38);

  final List<String> _categories = [
    'Semua Diskusi', 'Irigasi & Air', 'Hama & Penyakit', 
    'Pupuk & Nutrisi', 'Teknologi Pertanian', 'Pengalaman Panen',
  ];

  final List<DiscussionPost> _posts = [
    DiscussionPost(
      user: 'Bapak Tani',
      title: 'Tips Cepat Mengatasi Hama Wereng pada Padi',
      content: 'Tolong share pengalaman teman-teman, sudah coba pestisida X tapi kurang ampuh...',
      category: 'Hama & Penyakit',
      replies: 5,
      date: DateTime.now().subtract(const Duration(hours: 3)),
    ),
  ];

  void _navigateToCreatePost() async {
    final result = await Navigator.push(
      context, MaterialPageRoute(builder: (context) => const CreatePostPage())
    );
    if (result != null && result is DiscussionPost) {
      setState(() {
        _posts.insert(0, result);
        _selectedCategory = 'Semua Diskusi';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredPosts = _selectedCategory == 'Semua Diskusi' 
        ? _posts 
        : _posts.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Forum Diskusi', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: _primaryColor,
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildCategoryFilter(),
          Expanded(
            child: filteredPosts.isEmpty 
              ? _buildEmptyState() 
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: filteredPosts.length,
                  itemBuilder: (context, index) => _PostCard(post: filteredPosts[index], primaryColor: _primaryColor),
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToCreatePost,
        label: const Text('Buat Diskusi'),
        icon: const Icon(Icons.edit),
        backgroundColor: _primaryColor,
      ),
    );
  }

  Widget _buildCategoryFilter() {
    return Container(
      height: 60,
      color: Colors.white,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedCategory == _categories[index];
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(_categories[index]),
              selected: isSelected,
              onSelected: (_) => setState(() => _selectedCategory = _categories[index]),
              selectedColor: _primaryColor.withOpacity(0.2),
              checkmarkColor: _primaryColor,
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(child: Text("Belum ada diskusi di kategori ini"));
  }
}

class _PostCard extends StatelessWidget {
  final DiscussionPost post;
  final Color primaryColor;
  const _PostCard({required this.post, required this.primaryColor});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PostDetailPage(post: post))),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(post.category, style: TextStyle(color: primaryColor, fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(post.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.person_outline, size: 16),
                  const SizedBox(width: 4),
                  Text(post.user, style: const TextStyle(fontSize: 12)),
                  const Spacer(),
                  const Icon(Icons.chat_bubble_outline, size: 16),
                  const SizedBox(width: 4),
                  Text('${post.replies} Balasan', style: const TextStyle(fontSize: 12)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}