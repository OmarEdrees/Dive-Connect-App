// import 'package:flutter/material.dart';
// import 'package:shimmer/shimmer.dart';

// class HorizontalShimmerListView extends StatelessWidget {
//   final double? listHeight;
//   final double? cardWidth;
//   final double? cardHeight;
//   final int? itemCount;

//   const HorizontalShimmerListView({
//     super.key,
//     this.listHeight,
//     this.cardWidth,
//     this.cardHeight,
//     this.itemCount = 5,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: listHeight,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: itemCount,
//         itemBuilder: (context, index) => Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8.0),
//           child: Shimmer.fromColors(
//             baseColor: Colors.grey.shade300,
//             highlightColor: Colors.grey.shade100,
//             child: Container(
//               width: cardWidth,
//               height: cardHeight,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(16),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
