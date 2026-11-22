import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:flutter/material.dart';

class DiscoverPageSearch extends StatefulWidget {
  const DiscoverPageSearch({super.key});

  @override
  State<DiscoverPageSearch> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPageSearch> {
  bool showClothing = false;
  final List<Map<String, dynamic>> _categories = [
    {
      'bgColor': Color(0xFF9EA392),
      'imagePath': 'assets/images/discover_img1.png',
    },
    {
      'bgColor': Color(0xFF8E8885),
      'imagePath': 'assets/images/discover_img2.png',
    },
    {
      'bgColor': Color(0xFF435A60),
      'imagePath': 'assets/images/discover_img3.png',
    },
    {
      'bgColor': Color(0xFFC3B6B8),
      'imagePath': 'assets/images/discover_img4.png',
    },
  ];

  final List<Map<String, String>> _clothing = [
    {'name': 'Jacket', 'items': '128 Items'},
    {'name': 'Skirts', 'items': '40 Items'},
    {'name': 'Dresses', 'items': '36 Items'},
    {'name': 'Sweaters', 'items': '24 Items'},
    {'name': 'Jeans', 'items': '14 Items'},
    {'name': 'T-Shirts', 'items': '12 Items'},
    {'name': 'Pants', 'items': '9 Items'},
  ];

  Widget categoryBanner(
    Map<String, dynamic> category, {
    required String title,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 130,
        margin: const EdgeInsets.only(bottom: 16),
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: category['bgColor'] as Color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              top: -10,
              bottom: -10,
              child: Container(
                width: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha(30),
                ),
              ),
            ),

            // Banner title on the left
            Positioned(
              left: 20,
              top: 0,
              bottom: 0,
              child: Center(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),

            // Banner image on the right
            Positioned(
              right: 10,
              top: 0,
              bottom: 0,
              child: Image.asset(
                category['imagePath'] as String,
                width: 140,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const SizedBox(
                    width: 140,
                    child: Icon(Icons.image, color: Colors.white38, size: 50),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      child: InkWell(
        onTap: () {
          if (title == 'CLOTHING') {
            setState(() {
              showClothing = !showClothing;
            });
          }
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            if (title == 'CLOTHING')
              Icon(
                showClothing
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: Icon(Icons.notes, color: Colors.black87, size: 28),
                    onPressed: () {},
                  ),
                  Text(
                    'Discover',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Stack(
                    children: [
                      IconButton(
                        icon: Icon(Icons.notifications_none_outlined, size: 28),
                        onPressed: () {},
                      ),
                      Positioned(
                        right: 12,
                        top: 12,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // Search Bar & Filter Button
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, Routes.searchRoutes);
                      },
                      child: AbsorbPointer(
                        child: CustomTextfieldForm(
                          hintText: 'Search',
                          prefixIcon: const Icon(Icons.search),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Container(
                    height: 48,
                    width: 48,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.tune_outlined, color: Colors.black54),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),

              SizedBox(height: 16),

              // Discover Categories
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  children: [
                    // Clothing Section
                    // Clothing
                    categoryBanner(
                      _categories[0],
                      title: 'CLOTHING',
                      onTap: () {
                        setState(() {
                          showClothing = !showClothing;
                        });
                      },
                    ),

                    if (showClothing)
                      ..._clothing.map((item) {
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          title: Text(item['name']!),
                          trailing: Text(
                            item['items']!,
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          onTap: () {},
                        );
                      }),

                    // Accessories
                    categoryBanner(_categories[1], title: 'ACCESSORIES'),

                    // Shoes
                    categoryBanner(_categories[2], title: 'SHOES'),

                    // Collection
                    categoryBanner(_categories[3], title: 'COLLECTION'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
