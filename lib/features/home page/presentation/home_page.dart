import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_implementation/features/home%20page/add_products/add_products_page.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_event.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_product_event.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_product_state.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_products_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/model/add_product_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  bool isAdmin = false;

  @override
  void initState() {
    super.initState();

    context.read<GetProductBloc>().add(GetProductsEvent());
    _checkUserRole();
  }

  Future<void> _checkUserRole() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return;

    final querySnapshot = await FirebaseFirestore.instance
        .collection("Signup")
        .where("uid", isEqualTo: user.uid)
        .get();

    if (querySnapshot.docs.isNotEmpty && mounted) {
      final role = querySnapshot.docs.first.data()['role'];
      setState(() {
        isAdmin = role == 'admin';
      });
    }
  }

  final _categories = [
    {'icon': Icons.female, 'title': 'Women'},
    {'icon': Icons.male, 'title': 'Men'},
    {'icon': Icons.remove_red_eye_outlined, 'title': 'Accessories'},
    {'icon': Icons.brush_outlined, 'title': 'Beauty'},
  ];

  // final _featureProducts = [
  //   {
  //     'img': 'assets/images/feature_product1.png',
  //     'name': 'Turtleneck Sweater',
  //     'price': '39.99',
  //   },
  //   {
  //     'img': 'assets/images/feature_product2.png',
  //     'name': 'Long Sleeve Dress',
  //     'price': '45.00',
  //   },
  //   {
  //     'img': 'assets/images/feature_product3.png',
  //     'name': 'Sportwear',
  //     'price': '80.00',
  //   },
  // ];

  final _recommended = [
    {
      'img': 'assets/images/recommend1.png',
      'name': 'White fashion hoodie',
      'price': '29.00',
    },
    {
      'img': 'assets/images/recommend2.png',
      'name': 'Cotton tee',
      'price': '30.00',
    },
    {
      'img': 'assets/images/recommend1.png',
      'name': 'White fashion hoodie',
      'price': '29.00',
    },
    {
      'img': 'assets/images/recommend2.png',
      'name': 'Cotton tee',
      'price': '30.00',
    },
    {
      'img': 'assets/images/recommend2.png',
      'name': 'Cotton tee',
      'price': '30.00',
    },
    {
      'img': 'assets/images/recommend1.png',
      'name': 'White fashion hoodie',
      'price': '29.00',
    },
    {
      'img': 'assets/images/recommend1.png',
      'name': 'White fashion hoodie',
      'price': '29.00',
    },
  ];

  void _confirmDelete(BuildContext context, String id, String name) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete Product'),
        content: Text('Are you sure you want to delete "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              context.read<AddProductBloc>().add(DeleteProductEvent(id));
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(BuildContext context, AddProductModel product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider.value(
          value: context.read<AddProductBloc>(),
          child: AddProductPage(product: product),
        ),
      ),
    ).then((_) {
      if (mounted) {
        context.read<GetProductBloc>().add(GetProductsEvent());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(icon: Icon(Icons.menu), onPressed: () {}),
                    Text(
                      gemStoreStr,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: Icon(Icons.notifications_none),
                          onPressed: () {},
                        ),
                        Positioned(
                          right: 10,
                          top: 10,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.pink,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(_categories.length, (index) {
                    final cat = _categories[index];
                    return TopCategoryButton(
                      icon: cat['icon'] as IconData,
                      title: cat['title'] as String,
                      isSelected: _selectedIndex == index,
                      onTap: () => setState(() => _selectedIndex = index),
                    );
                  }),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Image.asset(
                        'assets/images/autumn_board.png',
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: 30,
                        right: 24,
                        child: Text(
                          autumCollectionStr,
                          textAlign: TextAlign.right,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 14,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.circle, size: 8, color: Colors.white),
                            SizedBox(width: 6),
                            Icon(Icons.circle, size: 8, color: Colors.white38),
                            SizedBox(width: 6),
                            Icon(Icons.circle, size: 8, color: Colors.white38),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      featureProductsStr,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(showAllStr, style: TextStyle(color: Colors.black45)),
                  ],
                ),
              ),
              SizedBox(height: 16),
              BlocBuilder<GetProductBloc, GetProductState>(
                builder: (context, state) {
                  if (state.status == StatusUtil.loading) {
                    return const SizedBox(
                      height: 280,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (state.status == StatusUtil.failure) {
                    return SizedBox(
                      height: 280,
                      child: Center(
                        child: Text(state.message ?? 'Failed to load products'),
                      ),
                    );
                  }
                  if (state.products.isEmpty) {
                    return const SizedBox(
                      height: 280,
                      child: Center(child: Text('No products available')),
                    );
                  }
                  return SizedBox(
                    height: 280,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: state.products.length,

                      itemBuilder: (context, index) {
                        final product = state.products[index];

                        return Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: SizedBox(
                            width: 150,

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        "${product.imageUrl}",
                                        height: 190,
                                        width: 150,
                                        fit: BoxFit.cover,
                                      ),
                                    ),

                                    //Edit - Admin only
                                    if (isAdmin)
                                      Positioned(
                                        top: 4,
                                        left: 4,
                                        child: CircleAvatar(
                                          backgroundColor: Colors.white
                                              .withOpacity(0.8),
                                          radius: 16,
                                          child: IconButton(
                                            padding: EdgeInsets.zero,
                                            icon: const Icon(
                                              Icons.edit,
                                              size: 18,
                                              color: Colors.blue,
                                            ),
                                            onPressed: () => _showEditDialog(
                                              context,
                                              product,
                                            ),
                                          ),
                                        ),
                                      ),

                                    //Delete - Admin only
                                    if (isAdmin)
                                      Positioned(
                                        top: 4,
                                        right: 4,
                                        child: CircleAvatar(
                                          backgroundColor: Colors.white
                                              .withOpacity(0.8),
                                          radius: 16,
                                          child: IconButton(
                                            padding: EdgeInsets.zero,
                                            icon: const Icon(
                                              Icons.delete_outline,
                                              size: 18,
                                              color: Colors.red,
                                            ),
                                            onPressed: () => _confirmDelete(
                                              context,
                                              product.id!,
                                              product.name,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),

                                SizedBox(height: 8),
                                Text(
                                  product.name,
                                  style: const TextStyle(fontSize: 14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  '\$ ${product.price}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 15),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 110,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 20,
                        top: 22,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "|  NEW COLLECTION",
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              "HANG OUT\n& PARTY",
                              style: TextStyle(
                                fontSize: 19,
                                color: Colors.grey.shade700,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 20,
                        top: 5,
                        child: Container(
                          width: 105,
                          height: 105,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade200,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: Image.asset(
                          'assets/images/hangout.png',
                          width: 150,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 22),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recommended",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      "Show all",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12),

              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _recommended.length,
                  itemBuilder: (context, index) {
                    final p = _recommended[index];
                    return Container(
                      margin: EdgeInsets.only(right: 10),
                      width: 175,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(8),
                              bottomLeft: Radius.circular(8),
                            ),
                            child: Image.asset(
                              p['img']!,
                              width: 65,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),

                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  p['name']!,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 11),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  '\$ ${p['price']}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 22),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      topCollectionStr,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      showAllStr,
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 105,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 20,
                        top: 18,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "|  Sale up to 40%",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              "FOR SLIM\n& BEAUTY",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade700,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 30,
                        top: 5,
                        child: Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey.shade200,
                          ),
                        ),
                      ),
                      Positioned(
                        right: 5,
                        top: 0,
                        bottom: 0,
                        child: Image.asset(
                          'assets/images/slim_beauty.png',
                          width: 130,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  height: 170,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 20,
                        top: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "|  Summer Collection 2021",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),

                            SizedBox(height: 20),

                            Text(
                              "Most sexy\n& fabulous\ndesign",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 0,
                        top: 0,
                        bottom: 0,
                        child: Image.asset(
                          'assets/images/summer_collection.png',
                          width: 160,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 190,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            // T-SHIRT IMAGE ON LEFT
                            Positioned(
                              left: 0,
                              bottom: 0,
                              top: 0,
                              child: Image.asset(
                                "assets/images/tshirt.png",
                                width: 90,
                                fit: BoxFit.contain,
                              ),
                            ),

                            // TEXT ON RIGHT
                            Positioned(
                              right: 12,
                              top: 45,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "T-Shirts",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    "The\nOffice\n Life",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        height: 190,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Stack(
                          children: [
                            // TEXT ON LEFT
                            Positioned(
                              left: 12,
                              top: 45,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Dresses",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Elegant",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Text(
                                    "Design",
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // DRESS IMAGE ON RIGHT
                            Positioned(
                              right: 0,
                              top: 0,
                              bottom: 0,
                              child: Image.asset(
                                "assets/images/elegant_dress.png",
                                width: 95,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

class TopCategoryButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const TopCategoryButton({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            height: 50,
            width: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? Colors.black : Colors.grey.shade100,
            ),
            child: Icon(icon, color: isSelected ? Colors.white : Colors.grey),
          ),
          SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
