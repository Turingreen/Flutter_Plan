// lib/utils/image_helper.dart
import 'package:flutter/material.dart';

class ImageHelper {
  // 高质量免费图片API (Unsplash 随机风景图)
  static String getRandomNatureImage(int seed) {
    return "https://picsum.photos/id/${100 + seed}/400/500";
  }
  
  // 根据地点名称获取图片
  static String getPlaceImage(String placeName) {
    Map<String, String> imageMap = {
      'bali': 'https://picsum.photos/id/1015/400/500',  // 巴厘岛风格
      'paris': 'https://picsum.photos/id/104/400/500',   // 巴黎风格
      'tokyo': 'https://picsum.photos/id/103/400/500',   // 东京风格
      'swiss': 'https://picsum.photos/id/104/400/500',   // 瑞士风格
      'phuket': 'https://picsum.photos/id/106/400/500',  // 普吉岛风格
      'rome': 'https://picsum.photos/id/107/400/500',    // 罗马风格
      'beach': 'https://picsum.photos/id/15/400/500',    // 海滩
      'camping': 'https://picsum.photos/id/29/400/500',  // 露营
      'travel': 'https://picsum.photos/id/13/400/500',   // 旅行
      'food': 'https://picsum.photos/id/108/400/500',    // 美食
    };
    
    return imageMap[placeName.toLowerCase()] ?? 'https://picsum.photos/id/20/400/500';
  }
  
  // 分类图标背景图
  static String getCategoryImage(String categoryName) {
    Map<String, String> categoryImages = {
      'beach': 'https://picsum.photos/id/15/200/200',
      'camping': 'https://picsum.photos/id/29/200/200',
      'travel': 'https://picsum.photos/id/13/200/200',
      'food': 'https://picsum.photos/id/108/200/200',
    };
    return categoryImages[categoryName] ?? 'https://picsum.photos/id/20/200/200';
  }
}

// 网络图片组件
class NetworkImageWidget extends StatelessWidget {
  final String imageUrl;
  final double? height;
  final double? width;
  final BoxFit fit;
  final double borderRadius;

  const NetworkImageWidget({
    super.key,
    required this.imageUrl,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.borderRadius = 0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.network(
        imageUrl,
        height: height,
        width: width,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: height,
            width: width,
            color: Colors.grey[200],
            child: Center(
              child: CircularProgressIndicator(
                color: const Color(0xFFA36C88),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height,
            width: width,
            color: Colors.grey[200],
            child: const Icon(Icons.broken_image, size: 40, color: Colors.grey),
          );
        },
      ),
    );
  }
}