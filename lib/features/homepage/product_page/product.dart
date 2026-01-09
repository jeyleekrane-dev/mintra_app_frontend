// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import 'model/product_model.dart';
// class Product extends StatelessWidget {
//   const Product({super.key, required this.item});
//   final ProductDetailItem item ;
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       child: Column(
//         children: [
//           Container(
//             height: Get.height / 3,
//
//             child: Stack(
//               children: [
//                 Container(
//                   color: Colors.red,
//                 ),
//                 Positioned(
//                   bottom: 30.0,
//                   left: 10.0,
//                   child: Container(
//                     padding: EdgeInsets.all(14.0),
//                     // width: 50.0,
//                     // height: 40.0,
//                     decoration: BoxDecoration(
//                       color: Colors.white70,
//                       borderRadius: BorderRadius.circular(100.0),
//                     ),
//                     child: Row(
//                       children: [
//                         Text(item.rating , style: TextStyle(fontSize: 13.0, ),),
//                         SizedBox(width: 4.0,),
//                         Icon(Icons.star, size: 13.0,),
//                         SizedBox(width: 4.0,),
//                         Text("|"),
//                         SizedBox(width: 4.0,),
//                         Text(item.noOfReviews.toString() ,style: TextStyle(fontSize: 13.0, ),)
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
//
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(item.name ,style: TextStyle(fontSize: 14.0, fontWeight: FontWeight.bold, color: Colors.black),),
//                   SizedBox(height: 3.0,),
//                   Text(item.description,style: TextStyle(color: Colors.grey)),
//                   SizedBox(height: 3.0,),
//                   Row(
//                     children: [
//
//                       Text("\u20A62, ${item.actualPrice}" , style: TextStyle(color: Colors.black, decoration: TextDecoration.lineThrough)),
//                       SizedBox(width: 3.0,),
//                       Text("\u20A61, ${item.discount}"),
//                       SizedBox(width: 3.0,),
//                       Text("${item.discountedPrice} % OFF", style: TextStyle(color: Colors.orange,fontWeight: FontWeight.bold)),
//                     ],
//                   )
//                 ],
//               ) ,
//               IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border),),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }


//
// import 'package:flutter/material.dart';
//
// import 'model/product_model.dart';
//
// class Product extends StatelessWidget {
//   const Product({super.key, required this.item});
//   final ProductDetailItem item;
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//
//           /// IMAGE
//           AspectRatio(
//             aspectRatio: 1.1, // slightly shorter image
//             child: Stack(
//               children: [
//                 Container(
//                   decoration: const BoxDecoration(
//                     color: Colors.red,
//                     borderRadius: BorderRadius.vertical(
//                       top: Radius.circular(12),
//                     ),
//                   ),
//                 ),
//
//                 Positioned(
//                   bottom: 6,
//                   left: 6,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 6,
//                       vertical: 3,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white70,
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(item.rating, style: const TextStyle(fontSize: 10)),
//                         const SizedBox(width: 2),
//                         const Icon(Icons.star, size: 11),
//                         const SizedBox(width: 2),
//                         const Text("|", style: TextStyle(fontSize: 10)),
//                         const SizedBox(width: 2),
//                         Text(
//                           item.noOfReviews.toString(),
//                           style: const TextStyle(fontSize: 10),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           /// DETAILS (THIS PART WAS OVERFLOWING)
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(8),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     item.name,
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 13,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   Text(
//                     item.description,
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 11,
//                       color: Colors.grey,
//                     ),
//                   ),
//
//                   const Spacer(), // 🔥 KEY FIX
//
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           "\u20A62, ${item.actualPrice}",
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           style: const TextStyle(
//                             fontSize: 11,
//                             decoration: TextDecoration.lineThrough,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 4),
//
//                   Row(
//                     children: [
//                       Expanded(
//                         child: Text(
//                           "${item.discountedPrice}% OFF",
//                           style: const TextStyle(
//                             color: Colors.orange,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 11,
//                           ),
//                         ),
//                       ),
//                       IconButton(
//                         padding: EdgeInsets.zero,
//                         constraints: const BoxConstraints(),
//                         iconSize: 18,
//                         onPressed: () {},
//                         icon: const Icon(Icons.favorite_border),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'model/product_model.dart';

class Product extends StatelessWidget {
  const Product({super.key, required this.item});

  final ProductDetailItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          /// IMAGE (FIXED HEIGHT VIA ASPECT RATIO)
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(

                    image: DecorationImage(image: NetworkImage(item.picture)),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                  ),
                ),

                Positioned(
                  bottom: 6,
                  left: 6,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(item.rating,
                            style: const TextStyle(fontSize: 10)),
                        const SizedBox(width: 2),
                        const Icon(Icons.star,
                            size: 11, color: Colors.orange),
                        const SizedBox(width: 4),
                        const Text("|", style: TextStyle(fontSize: 10)),
                        const SizedBox(width: 4),
                        Text(item.noOfReviews.toString(),
                            style: const TextStyle(fontSize: 10)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// DETAILS — THIS MUST BE EXPANDED
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// NAME
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 2),

                  /// DESCRIPTION
                  Text(
                    item.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.grey,
                    ),
                  ),

                  const Spacer(), // 🔥 CRITICAL

                  /// PRICE + FAVORITE
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "\u20A62, ${item.actualPrice}",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                            Text(
                              "\u20A61, ${item.discount}",
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "${item.discountedPrice}% OFF",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        iconSize: 18,
                        onPressed: () {},
                        icon: const Icon(Icons.favorite_border),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}






















// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'model/product_model.dart';
//
// class Product extends StatelessWidget {
//   const Product({super.key, required this.item});
//
//   final ProductDetailItem item;
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// IMAGE SECTION
//           AspectRatio(
//             aspectRatio: 1,
//             child: Stack(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.red,
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(12),
//                     ),
//                   ),
//                 ),
//
//                 /// RATING BADGE
//                 Positioned(
//                   bottom: 8,
//                   left: 8,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Row(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Text(
//                           item.rating,
//                           style: const TextStyle(fontSize: 11),
//                         ),
//                         const SizedBox(width: 2),
//                         const Icon(Icons.star, size: 12, color: Colors.orange),
//                         const SizedBox(width: 4),
//                         const Text("|", style: TextStyle(fontSize: 11)),
//                         const SizedBox(width: 4),
//                         Text(
//                           item.noOfReviews.toString(),
//                           style: const TextStyle(fontSize: 11),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           /// DETAILS SECTION
//           Padding(
//             padding: const EdgeInsets.all(8),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 /// PRODUCT NAME
//                 Text(
//                   item.name,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//
//                 const SizedBox(height: 2),
//
//                 /// DESCRIPTION
//                 Text(
//                   item.description,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 11,
//                     color: Colors.grey,
//                   ),
//                 ),
//
//                 const SizedBox(height: 6),
//
//                 /// PRICE + FAVORITE
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             "\u20A62, ${item.actualPrice}",
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 11,
//                               decoration: TextDecoration.lineThrough,
//                             ),
//                           ),
//                           Text(
//                             "\u20A61, ${item.discount}",
//                             style: const TextStyle(
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           Text(
//                             "${item.discountedPrice} % OFF",
//                             style: const TextStyle(
//                               fontSize: 11,
//                               color: Colors.orange,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                     IconButton(
//                       padding: EdgeInsets.zero,
//                       constraints: const BoxConstraints(),
//                       iconSize: 18,
//                       onPressed: () {},
//                       icon: const Icon(Icons.favorite_border),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
