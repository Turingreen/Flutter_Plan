// 旅游目的地模型
class Destination {
  final int id;
  final String name;
  final String location;
  final String imageUrl;
  final double rating;
  final int reviews;
  final String price;
  final String description;
  final List<String> tags;
  final bool isFavorite;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.description,
    required this.tags,
    this.isFavorite = false,
  });

  // 从 JSON 创建对象
  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id'],
      name: json['name'],
      location: json['location'],
      imageUrl: json['imageUrl'],
      rating: json['rating'].toDouble(),
      reviews: json['reviews'],
      price: json['price'],
      description: json['description'],
      tags: List<String>.from(json['tags']),
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  // 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'imageUrl': imageUrl,
      'rating': rating,
      'reviews': reviews,
      'price': price,
      'description': description,
      'tags': tags,
      'isFavorite': isFavorite,
    };
  }

  // 复制并修改部分属性
  Destination copyWith({
    int? id,
    String? name,
    String? location,
    String? imageUrl,
    double? rating,
    int? reviews,
    String? price,
    String? description,
    List<String>? tags,
    bool? isFavorite,
  }) {
    return Destination(
      id: id ?? this.id,
      name: name ?? this.name,
      location: location ?? this.location,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      price: price ?? this.price,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

// 旅行分类模型
class TravelCategory {
  final int id;
  final String name;
  final String icon;
  final int count;

  TravelCategory({
    required this.id,
    required this.name,
    required this.icon,
    required this.count,
  });

  factory TravelCategory.fromJson(Map<String, dynamic> json) {
    return TravelCategory(
      id: json['id'],
      name: json['name'],
      icon: json['icon'],
      count: json['count'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'count': count,
    };
  }
}

// 用户模型
class User {
  final int id;
  final String name;
  final String email;
  final String? avatar;
  final String? phone;
  final List<String> savedDestinations;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatar,
    this.phone,
    this.savedDestinations = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      avatar: json['avatar'],
      phone: json['phone'],
      savedDestinations: json['savedDestinations'] != null
          ? List<String>.from(json['savedDestinations'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatar': avatar,
      'phone': phone,
      'savedDestinations': savedDestinations,
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? avatar,
    String? phone,
    List<String>? savedDestinations,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatar: avatar ?? this.avatar,
      phone: phone ?? this.phone,
      savedDestinations: savedDestinations ?? this.savedDestinations,
    );
  }
}

// 评论/评价模型
class Review {
  final int id;
  final int destinationId;
  final String userName;
  final String? userAvatar;
  final double rating;
  final String comment;
  final DateTime date;
  final List<String>? images;

  Review({
    required this.id,
    required this.destinationId,
    required this.userName,
    this.userAvatar,
    required this.rating,
    required this.comment,
    required this.date,
    this.images,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      id: json['id'],
      destinationId: json['destinationId'],
      userName: json['userName'],
      userAvatar: json['userAvatar'],
      rating: json['rating'].toDouble(),
      comment: json['comment'],
      date: DateTime.parse(json['date']),
      images: json['images'] != null ? List<String>.from(json['images']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'destinationId': destinationId,
      'userName': userName,
      'userAvatar': userAvatar,
      'rating': rating,
      'comment': comment,
      'date': date.toIso8601String(),
      'images': images,
    };
  }
}

// 示例数据 - 用于测试
class SampleData {
  static List<Destination> getSampleDestinations() {
    return [
      Destination(
        id: 1,
        name: "巴厘岛天堂",
        location: "印度尼西亚, 巴厘岛",
        imageUrl: "https://example.com/bali.jpg",
        rating: 4.8,
        reviews: 1234,
        price: "\$299/晚",
        description: "美丽的沙滩和日落景观",
        tags: ["海滩", "度假", "浪漫"],
      ),
      Destination(
        id: 2,
        name: "巴黎埃菲尔铁塔",
        location: "法国, 巴黎",
        imageUrl: "https://example.com/paris.jpg",
        rating: 4.9,
        reviews: 2345,
        price: "\$399/晚",
        description: "浪漫之都的标志性建筑",
        tags: ["城市", "浪漫", "地标"],
      ),
      Destination(
        id: 3,
        name: "东京塔",
        location: "日本, 东京",
        imageUrl: "https://example.com/tokyo.jpg",
        rating: 4.7,
        reviews: 1890,
        price: "\$259/晚",
        description: "现代与传统交融的城市",
        tags: ["城市", "美食", "购物"],
      ),
    ];
  }

  static List<TravelCategory> getSampleCategories() {
    return [
      TravelCategory(id: 1, name: "海滩", icon: "🏖️", count: 156),
      TravelCategory(id: 2, name: "山脉", icon: "⛰️", count: 89),
      TravelCategory(id: 3, name: "城市", icon: "🏙️", count: 234),
      TravelCategory(id: 4, name: "古迹", icon: "🏛️", count: 67),
      TravelCategory(id: 5, name: "美食", icon: "🍜", count: 178),
    ];
  }
}