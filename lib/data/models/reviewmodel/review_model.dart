
class Review {
  final int id;
  final String userName;
  final String? userAvatar;
  final int rating;
  final String comment;
  final DateTime createdAt;
  int likesCount;
  bool isLiked;

  Review({
    required this.id,
    required this.userName,
    this.userAvatar,
    required this.rating,
    required this.comment,
    required this.createdAt,
    required this.likesCount,
    required this.isLiked
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
    id: json['id'],
     userName: json['user_name'] ?? 'Anonim', 
     rating: json['rating'] ?? 0, 
     comment: json['comment'] ?? '',
      createdAt: DateTime.parse(json['created_at']), 
      likesCount: json['likes_count'] ?? 0, 
      isLiked: json['is_liked'] ?? false,
      userAvatar: json['user_avatar']
      );


    
  }


  String get relativeTime {
    final diff = DateTime.now().difference(createdAt);
    if(diff.inDays >= 1) return '${diff.inDays} hari lalu';
    if(diff.inHours >= 1) return '${diff.inHours} jam lalu';
    if(diff.inMinutes >= 1) return '${diff.inMinutes} menit lalu';
    return 'Baru saja';
  }
}
