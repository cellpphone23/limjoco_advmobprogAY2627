import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../models/product.dart';
import '../widgets/custom_text.dart';

class ProductDetailsScreen extends StatelessWidget {
  // ENHANCEMENT 2:
  // I receive the product that the user clicked from the
  // ProductScreen so I can show its complete information.
  final Product product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomText(
          text: 'Article Details',
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
        ),
      ),

      // ENHANCEMENT 2:
      // I created this page to show more information about
      // the product selected by the user.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // I display the product thumbnail at the top
            // so the user can see the selected product.
            SizedBox(
              height: 280.h,
              width: double.infinity,
              child: Image.network(
                product.thumbnail,
                fit: BoxFit.cover,

                // I added this in case the product image
                // cannot be loaded from the API.
                errorBuilder: (_, _, _) {
                  return Center(
                    child: Icon(
                      Icons.image,
                      size: 60.sp,
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: EdgeInsets.all(20.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // I display the title of the selected product.
                  CustomText(
                    text: product.title,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 8.h),

                  // I display the category of the product.
                  CustomText(
                    text: product.category.toUpperCase(),
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),

                  SizedBox(height: 16.h),

                  // I display the price from the API.
                  CustomText(
                    text: '\$${product.price.toStringAsFixed(2)}',
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 20.h),

                  // ENHANCEMENT 2:
                  // I added the description so the user can
                  // read more about the selected product.
                  CustomText(
                    text: 'Description',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 8.h),

                  CustomText(
                    text: product.description,
                    fontSize: 15.sp,
                  ),

                  SizedBox(height: 20.h),

                  // I added additional information about
                  // the selected product.
                  CustomText(
                    text: 'Product Information',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 12.h),

                  _buildInfoRow(
                    'Brand',
                    product.brand,
                  ),

                  _buildInfoRow(
                    'Rating',
                    '${product.rating}/5',
                  ),

                  _buildInfoRow(
                    'Stock',
                    '${product.stock}',
                  ),

                  _buildInfoRow(
                    'Availability',
                    product.availabilityStatus,
                  ),

                  _buildInfoRow(
                    'Warranty',
                    product.warrantyInformation,
                  ),

                  _buildInfoRow(
                    'Shipping',
                    product.shippingInformation,
                  ),

                  _buildInfoRow(
                    'Return Policy',
                    product.returnPolicy,
                  ),

                  SizedBox(height: 20.h),

                  // ENHANCEMENT 2:
                  // I also display the reviews from the API
                  // on the product details page.
                  CustomText(
                    text: 'Reviews',
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),

                  SizedBox(height: 10.h),

                  if (product.reviews.isEmpty)
                    CustomText(
                      text: 'No reviews available.',
                      fontSize: 14.sp,
                    )
                  else
                    Column(
                      children: product.reviews.map((review) {
                        return Card(
                          margin: EdgeInsets.only(bottom: 10.h),
                          child: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [

                                // I display the reviewer's name.
                                CustomText(
                                  text: review.reviewerName,
                                  fontSize: 15.sp,
                                  fontWeight: FontWeight.bold,
                                ),

                                SizedBox(height: 4.h),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 18,
                                    ),

                                    SizedBox(width: 4.w),

                                    CustomText(
                                      text: '${review.rating}/5',
                                      fontSize: 14.sp,
                                    ),
                                  ],
                                ),

                                SizedBox(height: 6.h),

                                // I display the actual review comment.
                                CustomText(
                                  text: review.comment,
                                  fontSize: 14.sp,
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // I created this helper to make the product information
  // easier to display and avoid repeating the same code.
  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110.w,
            child: CustomText(
              text: label,
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          Expanded(
            child: CustomText(
              text: value,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }
}