import 'package:flutter/material.dart';
import 'models/discussion_model.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  String? _selectedCategory;
  final Color _primaryColor = const Color(0xFF385E38);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Diskusi', style: TextStyle(color: Colors.white)),
        backgroundColor: _primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(labelText: 'Judul', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.isEmpty ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                items: ['Irigasi & Air', 'Hama & Penyakit', 'Pupuk & Nutrisi'].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => _selectedCategory = v,
                decoration: InputDecoration(labelText: 'Kategori', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v == null ? 'Pilih kategori' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _contentController,
                maxLines: 5,
                decoration: InputDecoration(labelText: 'Isi Diskusi', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
                validator: (v) => v!.isEmpty ? 'Isi wajib diisi' : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: _primaryColor, foregroundColor: Colors.white),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      Navigator.pop(context, DiscussionPost(
                        user: 'Anda', title: _titleController.text, 
                        content: _contentController.text, category: _selectedCategory!, 
                        date: DateTime.now()
                      ));
                    }
                  },
                  child: const Text('Kirim Sekarang'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}