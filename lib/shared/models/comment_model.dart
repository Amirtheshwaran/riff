class CommentModel {
  final String id;
  final String authorName;
  final String authorHandle;
  final String? authorAvatarUrl;
  final bool isMasked;
  final String maskColorHex;
  final String text;
  final int likeCount;
  final bool isLiked;
  final DateTime createdAt;
  final List<CommentModel> replies;

  const CommentModel({
    required this.id,
    required this.authorName,
    required this.authorHandle,
    this.authorAvatarUrl,
    required this.isMasked,
    required this.maskColorHex,
    required this.text,
    required this.likeCount,
    this.isLiked = false,
    required this.createdAt,
    this.replies = const [],
  });

  CommentModel copyWith({
    int? likeCount,
    bool? isLiked,
    List<CommentModel>? replies,
  }) {
    return CommentModel(
      id: id,
      authorName: authorName,
      authorHandle: authorHandle,
      authorAvatarUrl: authorAvatarUrl,
      isMasked: isMasked,
      maskColorHex: maskColorHex,
      text: text,
      likeCount: likeCount ?? this.likeCount,
      isLiked: isLiked ?? this.isLiked,
      createdAt: createdAt,
      replies: replies ?? this.replies,
    );
  }
}
