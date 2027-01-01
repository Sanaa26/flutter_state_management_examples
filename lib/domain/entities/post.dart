import 'package:equatable/equatable.dart';

class Post extends Equatable {
  final String id;
  final String authorName;
  final String authorAvatar;
  final String text;
  final String? imageUrl;
  final DateTime createdAt;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;

  const Post({
    required this.id,
    required this.authorName,
    required this.authorAvatar,
    required this.text,
    this.imageUrl,
    required this.createdAt,
    required this.likesCount,
    required this.commentsCount,
    required this.isLiked,
  });

  Post copyWith({
    String? id,
    String? authorName,
    String? authorAvatar,
    String? text,
    String? imageUrl,
    DateTime? createdAt,
    int? likesCount,
    int? commentsCount,
    bool? isLiked,
  }) {
    return Post(
      id: id ?? this.id,
      authorName: authorName ?? this.authorName,
      authorAvatar: authorAvatar ?? this.authorAvatar,
      text: text ?? this.text,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  @override
  List<Object?> get props => [
        id,
        authorName,
        authorAvatar,
        text,
        imageUrl,
        createdAt,
        likesCount,
        commentsCount,
        isLiked,
      ];
}
