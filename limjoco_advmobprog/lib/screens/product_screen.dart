import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// models
import '../models/product.dart';

// services
import '../services/product_service.dart';

// widgets
import '../widgets/custom_text.dart';

// I added this so I can open the details page when a product is clicked.
import 'product_details_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  late final Future<List<Product>> _productsFuture;

  // ENHANCEMENT 1:
  // I added this controller so I can get the text entered in the search bar.
  final TextEditingController _searchController = TextEditingController();

  // ENHANCEMENT 1:
  // I use this variable to keep track of what the user is searching for.
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    _productsFuture = ProductService().getAllProducts();

    // ENHANCEMENT 1:
    // I added a listener so the product list updates whenever
    // the user types something in the search bar.
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    // ENHANCEMENT 1:
    // I dispose the controller when the screen is removed
    // so it does not keep using resources.
    _searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 16.h,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ENHANCEMENT 1:
            // I replaced the old Search container with a real
            // search bar so the user can search for products.
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search articles...',
                prefixIcon: const Icon(Icons.search),

                // I added a clear button so the user can easily
                // remove the current search text.
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),

                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
            ),

            SizedBox(height: 16.h),

            FutureBuilder<List<Product>>(
              future: _productsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(32.r),
                      child: const CircularProgressIndicator(),
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: CustomText(
                      text: 'Error: ${snapshot.error}',
                      fontSize: 14.sp,
                    ),
                  );
                }

                final products = snapshot.data ?? [];

                if (products.isEmpty) {
                  return Center(
                    child: CustomText(
                      text: 'No products found.',
                      fontSize: 14.sp,
                    ),
                  );
                }

                // ENHANCEMENT 1:
                // I filter the products based on what the user types.
                // For now, I search using the product title.
                final filteredProducts = products.where((product) {
                  return product.title
                      .toLowerCase()
                      .contains(_searchQuery);
                }).toList();

                // ENHANCEMENT 1:
                // I added this message when the search does not
                // find any matching products.
                if (filteredProducts.isEmpty) {
                  return Padding(
                    padding: EdgeInsets.all(32.r),
                    child: Center(
                      child: CustomText(
                        text: 'No articles found.',
                        fontSize: 14.sp,
                      ),
                    ),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),

                  // I changed this from products.length to
                  // filteredProducts.length because the search
                  // result may contain fewer products.
                  itemCount: filteredProducts.length,

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                    childAspectRatio: 0.75,
                  ),

                  itemBuilder: (context, index) {

                    // ENHANCEMENT 1:
                    // I get the product from the filtered list
                    // so only the search results are displayed.
                    final product = filteredProducts[index];

                    return Card(
                      elevation: 2,
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),

                      // ENHANCEMENT 2:
                      // I added InkWell so the product card can
                      // be clicked by the user.
                      child: InkWell(
                        onTap: () {

                          // ENHANCEMENT 2:
                          // When the user clicks the card, I open
                          // the details page and pass the selected
                          // product to it.
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ProductDetailsScreen(
                                product: product,
                              ),
                            ),
                          );
                        },

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Image.network(
                                product.thumbnail,
                                fit: BoxFit.cover,
                                width: double.infinity,
                                errorBuilder: (_, _, _) => Icon(
                                  Icons.image,
                                  size: 24.sp,
                                ),
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.all(8.r),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    text: product.title,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.bold,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),

                                  SizedBox(height: 4.h),

                                  CustomText(
                                    text:
                                        '\$${product.price.toStringAsFixed(2)}',
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}