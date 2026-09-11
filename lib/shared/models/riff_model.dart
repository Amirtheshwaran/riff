enum RiffType { video, text, photo }

class RiffQuote {
  final String id;
  final String authorHandle;
  final bool isMasked;
  final RiffType type;
  final String snippet;
  final String? mediaThumbnail;

  const RiffQuote({
    required this.id,
    required this.authorHandle,
    required this.isMasked,
    required this.type,
    required this.snippet,
    this.mediaThumbnail,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'authorHandle': authorHandle,
        'isMasked': isMasked,
        'type': type.name,
        'snippet': snippet,
        'mediaThumbnail': mediaThumbnail,
      };

  factory RiffQuote.fromMap(Map<String, dynamic> map) => RiffQuote(
        id: map['id'] ?? '',
        authorHandle: map['authorHandle'] ?? '',
        isMasked: map['isMasked'] ?? false,
        type: RiffType.values.firstWhere(
          (e) => e.name == map['type'],
          orElse: () => RiffType.text,
        ),
        snippet: map['snippet'] ?? '',
        mediaThumbnail: map['mediaThumbnail'],
      );
}

class RiffModel {
  final String id;
  final String authorId;
  final String authorName;
  final String authorHandle;
  final String? authorAvatarUrl;
  final bool isMasked;
  final String maskColorHex;
  final RiffType type;
  final String caption;
  final String? textTake;
  final int textGradientIndex;
  final String? videoUrl;
  final List<String> photoUrls;
  final String soundTitle;
  final int likeCount;
  final int commentCount;
  final int quoteCount;
  final bool isLiked;
  final DateTime createdAt;
  final RiffQuote? quote;

  const RiffModel({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorHandle,
    this.authorAvatarUrl,
    required this.isMasked,
    required this.maskColorHex,
    required this.type,
    required this.caption,
    this.textTake,
    this.textGradientIndex = 0,
    this.videoUrl,
    this.photoUrls = const [],
    required this.soundTitle,
    required this.likeCount,
    required this.commentCount,
    required this.quoteCount,
    this.isLiked = false,
    required this.createdAt,
    this.quote,
  });

  RiffModel copyWith({
    int? likeCount,
    bool? isLiked,
    int? commentCount,
    int? quoteCount,
  }) {
    return RiffModel(
      id: id,
      authorId: authorId,
      authorName: authorName,
      authorHandle: authorHandle,
      authorAvatarUrl: authorAvatarUrl,
      isMasked: isMasked,
      maskColorHex: maskColorHex,
      type: type,
      caption: caption,
      textTake: textTake,
      textGradientIndex: textGradientIndex,
      videoUrl: videoUrl,
      photoUrls: photoUrls,
      soundTitle: soundTitle,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      quoteCount: quoteCount ?? this.quoteCount,
      isLiked: isLiked ?? this.isLiked,
      createdAt: createdAt,
      quote: quote,
    );
  }
}
