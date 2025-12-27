class DiscussionPost {
  final String user;
  final String title;
  final String content;
  final String category;
  final int replies;
  final DateTime date;

  DiscussionPost({
    required this.user,
    required this.title,
    required this.content,
    required this.category,
    this.replies = 0,
    required this.date,
  });
}

class Reply {
  final String user;
  final String content;
  final DateTime date;
  final bool isAuthor;

  Reply({
    required this.user,
    required this.content,
    required this.date,
    this.isAuthor = false,
  });
}