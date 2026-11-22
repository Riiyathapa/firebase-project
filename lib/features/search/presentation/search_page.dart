import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_bloc.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_event.dart';
import 'package:firebase_implementation/features/search/bloc/search_bloc.dart';
import 'package:firebase_implementation/features/search/bloc/search_event.dart';
import 'package:firebase_implementation/features/search/bloc/search_state.dart';
import 'package:firebase_implementation/shared_widget/custom_textfieldform.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:firebase_implementation/utils/string_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  void initState() {
    super.initState();
    context.read<SearchBloc>().add(LoadSearchProductsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextfieldForm(
                hintText: searchProductsStr,
                prefixIcon: Icon(Icons.search),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                onChanged: (value) {
                  context.read<SearchBloc>().add(
                    SearchQueryChangedEvent(value),
                  );
                },
              ),
              SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<SearchBloc, SearchState>(
                  builder: (context, state) {
                    if (state.status == StatusUtil.loading) {
                      return Center(child: CircularProgressIndicator());
                    }

                    if (state.query.trim().isEmpty) {
                      return Center(
                        child: Text(
                          searchProductForStr,
                          style: TextStyle(color: Colors.black38),
                        ),
                      );
                    }

                    if (state.filteredProducts.isEmpty) {
                      return Center(
                        child: Text(
                          'No products found for "${state.query}"',
                          style: TextStyle(color: Colors.black38),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: state.filteredProducts.length,
                      itemBuilder: (context, index) {
                        final p = state.filteredProducts[index];

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.black12),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  p.imageUrl,
                                  width: 85,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        width: 85,
                                        height: 100,
                                        color: Colors.grey[200],
                                        child: const Icon(
                                          Icons.image_not_supported,
                                        ),
                                      ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      p.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),

                                    const SizedBox(height: 6),

                                    Text(
                                      '\$ ${p.price}',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    SizedBox(
                                      height: 36,
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          context.read<CartBloc>().add(
                                            AddToCartEvent(p),
                                          );

                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                '${p.name} added to cart',
                                              ),
                                              duration: const Duration(
                                                seconds: 1,
                                              ),
                                            ),
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.black,
                                          foregroundColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                        icon: const Icon(
                                          Icons.add_shopping_cart,
                                          size: 16,
                                        ),
                                        label: const Text(
                                          'Add to Cart',
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
