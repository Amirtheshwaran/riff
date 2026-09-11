import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riff/shared/models/riff_model.dart';
import 'package:riff/shared/models/comment_model.dart';

final riffServiceProvider = NotifierProvider<RiffNotifier, List<RiffModel>>(
  RiffNotifier.new,
);

class RiffNotifier extends Notifier<List<RiffModel>> {
  @override
  List<RiffModel> build() => [];

  void toggleLike(String riffId) {
    state = [
      for (final riff in state)
        if (riff.id == riffId)
          riff.copyWith(
            isLiked: !riff.isLiked,
            likeCount: riff.isLiked ? riff.likeCount - 1 : riff.likeCount + 1,
          )
        else
          riff,
    ];
  }

  void addRiff(RiffModel newRiff) {
    state = [newRiff, ...state];
  }

  void incrementComments(String riffId) {
    state = [
      for (final riff in state)
        if (riff.id == riffId)
          riff.copyWith(commentCount: riff.commentCount + 1)
        else
          riff,
    ];
  }
}

// ── Comments State ─────────────────────────────────────────────────────────
final commentsProvider = NotifierProvider<CommentsNotifier, Map<String, List<CommentModel>>>(
  CommentsNotifier.new,
);

class CommentsNotifier extends Notifier<Map<String, List<CommentModel>>> {
  @override
  Map<String, List<CommentModel>> build() => {};

  void addComment({
    required String riffId,
    required String authorName,
    required String authorHandle,
    required bool isMasked,
    required String maskColorHex,
    required String text,
  }) {
    final newComment = CommentModel(
      id: 'c-${DateTime.now().millisecondsSinceEpoch}',
      authorName: authorName,
      authorHandle: authorHandle,
      isMasked: isMasked,
      maskColorHex: maskColorHex,
      text: text,
      likeCount: 0,
      createdAt: DateTime.now(),
    );
    final currentList = state[riffId] ?? [];
    state = {
      ...state,
      riffId: [newComment, ...currentList],
    };
  }
}
