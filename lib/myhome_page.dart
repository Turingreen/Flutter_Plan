// lib/myhome_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_plan/more_detail.dart';
import 'package:flutter_plan/button_Bloow.dart';
import 'package:flutter_plan/send_email.dart';
import 'package:flutter_plan/theme/app_theme.dart';
import 'package:flutter_plan/widgets/premium_widgets.dart';
import 'package:share_plus/share_plus.dart';

class LocationDetail {
  final String id;
  final String name;
  final String address;
  final String imageKey;
  final String price;
  final double rating;
  final int reviews;
  final List<String> tags;
  bool isFavorite;

  LocationDetail({
    required this.id,
    required this.name,
    required this.address,
    required this.imageKey,
    this.price = "\/晚",
    this.rating = 4.5,
    this.reviews = 128,
    this.tags = const [],
    this.isFavorite = false,
  });
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 状态管理
  int selectedCategoryIndex = 0;
  List<String> categories = ["All", "Beach", "Mountain", "City", "Food"];

  List<LocationDetail> allLocations = [];
  List<LocationDetail> displayedLocations = [];
  
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadLocations();
    _setupSearchListener();
  }

  void _setupSearchListener() {
    _searchController.addListener(() {
      final q = _searchController.text.trim().toLowerCase();
      if (q == _searchQuery) return;
      _searchQuery = q;
      _filterLocations();
    });
  }

  void _loadLocations() {
    allLocations = [
      LocationDetail(
        id: '1',
        name: "Bali Island",
        address: "Indonesia",
        imageKey: "bali",
        price: "\/晚",
        rating: 4.8,
        reviews: 1234,
        tags: ["Beach", "Romantic"],
      ),
      LocationDetail(
        id: '2',
        name: "Paris",
        address: "France",
        imageKey: "paris",
        price: "\/晚",
        rating: 4.9,
        reviews: 2345,
        tags: ["City", "Romantic"],
      ),
      LocationDetail(
        id: '3',
        name: "Tokyo",
        address: "Japan",
        imageKey: "tokyo",
        price: "\/晚",
        rating: 4.7,
        reviews: 1890,
        tags: ["City", "Food"],
      ),
      LocationDetail(
        id: '4',
        name: "Swiss Alps",
        address: "Switzerland",
        imageKey: "swiss",
        price: "\/晚",
        rating: 4.9,
        reviews: 876,
        tags: ["Mountain", "Nature"],
      ),
      LocationDetail(
        id: '5',
        name: "Phuket",
        address: "Thailand",
        imageKey: "phuket",
        price: "\/晚",
        rating: 4.6,
        reviews: 2100,
        tags: ["Beach", "Family"],
      ),
      LocationDetail(
        id: '6',
        name: "Rome",
        address: "Italy",
        imageKey: "rome",
        price: "\/晚",
        rating: 4.8,
        reviews: 1567,
        tags: ["History", "Culture"],
      ),
    ];
    displayedLocations = allLocations;
  }

  void _filterLocations() {
    setState(() {
      if (_searchQuery.isEmpty) {
        displayedLocations = allLocations;
      } else {
        displayedLocations = allLocations
            .where((loc) =>
                loc.name.toLowerCase().contains(_searchQuery) ||
                loc.address.toLowerCase().contains(_searchQuery) ||
                loc.tags.any((t) => t.toLowerCase().contains(_searchQuery)))
            .toList();
      }
    });
  }

  void _onCategorySelected(int index) {
    setState(() {
      selectedCategoryIndex = index;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 0,
            floating: true,
            pinned: true,
            backgroundColor: AppTheme.surfaceColor,
            elevation: 0,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Travel",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.textPrimary,
                  ),
                ),
                Row(
                  children: [
                    _buildHeaderIconButton(
                      icon: Icons.chat_bubble_outline,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Bloow()),
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    _buildHeaderIconButton(
                      icon: Icons.share,
                      onTap: () async {
                        try {
                          await Share.share(
                            '🌍 快来体验这个超棒的旅行应用！发现美丽的目的地，规划你的梦想之旅。 ✈️',
                            subject: '推荐一个旅行应用',
                          );
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('分享失败: $e')),
                            );
                          }
                        }
                      },
                    ),
                    const SizedBox(width: 8),
                    _buildHeaderIconButton(
                      icon: Icons.email_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const SendEmailFromFlutterApp(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTheme.spacingL,
                AppTheme.spacingM,
                AppTheme.spacingL,
                AppTheme.spacingL,
              ),
              child: ModernSearchBar(
                controller: _searchController,
                hintText: "搜索目的地...",
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Discover",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Beautiful places to explore",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: AppTheme.spacingL)),
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
              child: Row(
                children: List.generate(categories.length, (index) {
                  final isSelected = selectedCategoryIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () => _onCategorySelected(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          gradient: isSelected
                              ? const LinearGradient(
                                  colors: [
                                    Color(0xFFD4A5BA),
                                    Color(0xFFA36C88),
                                  ],
                                )
                              : null,
                          color: isSelected ? null : Colors.white,
                          borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
                          boxShadow: [
                            if (isSelected) AppTheme.shadowSmall,
                          ],
                        ),
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppTheme.textPrimary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: AppTheme.spacingXL)),
          if (displayedLocations.isEmpty)
            SliverFillRemaining(
              child: EmptyStateView(
                title: "未找到目的地",
                subtitle: "尝试调整搜索条件",
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingL),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 1,
                  childAspectRatio: 1.0,
                  mainAxisSpacing: 20,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final location = displayedLocations[index];
                    return PremiumDestinationCard(
                      title: location.name,
                      location: location.address,
                      imageUrl: "https://picsum.photos/id/${100 + index}/400/500",
                      rating: location.rating,
                      reviews: location.reviews,
                      price: location.price,
                      tags: location.tags,
                      isFavorite: location.isFavorite,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MoreDetailPage(
                              title: location.name,
                              categoryName: location.imageKey,
                            ),
                          ),
                        );
                      },
                      onFavoriteTap: () {
                        setState(() {
                          location.isFavorite = !location.isFavorite;
                        });
                      },
                      onShareTap: () async {
                        try {
                          await Share.share(
                            '🌍 推荐你去 ${location.name}！\n'
                            '📍 ${location.address}\n'
                            '⭐ 评分: ${location.rating}/5 (${location.reviews} 条评论)\n'
                            '💰 ${location.price}\n\n'
                            '快来体验这个超棒的旅行应用！✈️',
                            subject: '推荐旅行目的地: ${location.name}',
                          );
                        } catch (e) {
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('分享失败: $e')),
                            );
                          }
                        }
                      },
                    );
                  },
                  childCount: displayedLocations.length,
                ),
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: AppTheme.spacingXL)),
        ],
      ),
    );
  }

  Widget _buildHeaderIconButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.backgroundColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        ),
        child: Icon(
          icon,
          size: 20,
          color: AppTheme.primaryColor,
        ),
      ),
    );
  }
}
